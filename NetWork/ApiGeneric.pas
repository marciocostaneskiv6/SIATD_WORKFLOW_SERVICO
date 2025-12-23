unit ApiGeneric;

interface

uses
    System.JSON,
    REST.Client,
    REST.Types,
    Api.Entity.Request,
    System.Generics.Collections,
    System.SysUtils,
    REST.Authenticator.Basic,
    REST.JSON;

type
    // iApiNodeGeneric<T: class> = interface
    iApiNodeGeneric = interface
        ['{0FDF287E-6B03-4299-AF69-F4FFB59393BE}']
        function PullRequest: iApiRequest;
        function ConsumirApi(pRequestMethod: TRESTRequestMethod; var pResponse: String; pFilialLogada, pNomeAplicacao: String; pRespostaFull: Boolean = False; pOmniChat: Boolean = False): Boolean;

        function GetStatusCode: Integer;
        function GetStatusCodeString: String;
        function GetStatusText: String;

        function GetStatusResposta: String;
        function GetMensagemResposta: String;
    end;

type
    // TApiNodeGeneric<T: class, constructor> = class(TInterfacedObject, iApiNodeGeneric<T>)
    TApiNodeGeneric = class(TInterfacedObject, iApiNodeGeneric)
        private
            FStatusCode: Integer;
            FStatusText: String;
            FStatusPadrao: String;
            FMensagem: String;
            iPullRequest: iApiRequest;
        public
            constructor Create;
            destructor Destroy; override;
            class function New: iApiNodeGeneric;

            function PullRequest: iApiRequest;

            function ConsumirApi(pRequestMethod: TRESTRequestMethod; var pResponse: String; pFilialLogada, pNomeAplicacao: String; pRespostaFull: Boolean = False; pOmniChat: Boolean = False): Boolean;

            function GetStatusCode: Integer;
            function GetStatusCodeString: String;
            function GetStatusText: String;
            function GetStatusResposta: String;
            function GetMensagemResposta: String;
    end;

implementation

uses
    clsFuncoes, dmSistema, uCore;

{ TApiNodeGeneric }

function TApiNodeGeneric.ConsumirApi(pRequestMethod: TRESTRequestMethod; var pResponse: string; pFilialLogada: string; pNomeAplicacao: string; pRespostaFull: Boolean = False;
    pOmniChat: Boolean = False): Boolean;
var
    HTTPBasicAuthenticator: THTTPBasicAuthenticator;
    RESTClient: TRESTClient;
    RESTResponse: TRESTResponse;
    RESTRequest: TRESTRequest;

    cUsuarioAutenticacao, cSenhaAutenticacao: String;
    cUrl: string;
    i: Integer;
    vcCampo: string;
    vcValor: string;
    cRespostaTratada: string;
    cCabMen: string;
begin
    pResponse := '';
    Result := False;
    try
        try
            cCabMen := Self.QualifiedClassName + '.ConsumirApi - ERRO ';

            HTTPBasicAuthenticator := nil;
            RESTRequest := nil;
            RESTResponse := nil;
            RESTClient := nil;

            cUsuarioAutenticacao := '';
            cSenhaAutenticacao := '';

            if iPullRequest.GetUrl.Trim.IsEmpty then
            begin
                LogWrite(cCabMen);
                LogWrite('Url em branco!');
                Exit;
            end;

            if pFilialLogada.Trim.IsEmpty then
            begin
                LogWrite(cCabMen);
                LogWrite('TApiNodeGeneric.ConsumirApi: Filial logada é obrigatório ser informada');
                Exit;
            end;

            cUrl := iPullRequest.GetUrl;

            if iPullRequest.GetUserAuthenticator.Trim.IsEmpty = False then
            begin
                cUsuarioAutenticacao := iPullRequest.GetUserAuthenticator;
                cSenhaAutenticacao := iPullRequest.GetUserPasswordAuthenticator;

                HTTPBasicAuthenticator := THTTPBasicAuthenticator.Create(cUsuarioAutenticacao, cSenhaAutenticacao);
                HTTPBasicAuthenticator.Username := cUsuarioAutenticacao;
                HTTPBasicAuthenticator.Password := cSenhaAutenticacao;
                HTTPBasicAuthenticator.Name := 'HTTPBasicAuthenticator';
            end;

            // Client
            RESTClient := TRESTClient.Create(cUrl);
            RESTClient.Authenticator := HTTPBasicAuthenticator;
            RESTClient.BaseURL := cUrl;
            RESTClient.Name := 'RESTClient';
            // Params = <>
            RESTClient.HandleRedirects := True;
            RESTClient.RaiseExceptionOn500 := True;

            if pOmniChat = False then
            begin
                RESTClient.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8,';
                RESTClient.AcceptCharset := 'utf-8;q=0.8';
                RESTClient.AcceptEncoding := 'utf-8';
                RESTClient.FallbackCharsetEncoding := 'utf-8';
                RESTClient.ContentType := 'application/json';
                RESTClient.SynchronizedEvents := True;
            end;

            // Response
            RESTResponse := TRESTResponse.Create(RESTClient);
            RESTResponse.Name := 'RESTResponse';

            if pOmniChat = False then
            begin
                RESTResponse.ContentType := 'charset=UTF-8';
                RESTResponse.ContentEncoding := '';
            end;

            RESTRequest := TRESTRequest.Create(RESTClient);
            RESTRequest.Client := RESTClient;

            if pOmniChat = False then
            begin
                RESTRequest.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8,';
                RESTRequest.AcceptCharset := 'utf-8;q=0.8';
            end;

            if iPullRequest.GetBody.Trim.IsEmpty = False then
            begin
                // RESTRequest.AddBody(iPullRequest.GetBody, 'charset=UTF-8');
                RESTRequest.Params.AddItem('body', iPullRequest.GetBody, pkREQUESTBODY, [poDoNotEncode], 'application/json');
            end;

            if pOmniChat = False then
            begin
                // Adiciona os Parametros
                RESTRequest.Params.AddItem('Accept-Charset', 'Content-Type', pkHTTPHEADER, [poDoNotEncode]);
            end;

            // if pParametroURL.IsEmpty = False then
            // RESTRequest.Resource := pParametroURL;

            if iPullRequest.GetHeaders <> nil then
            begin
                if iPullRequest.GetHeaders.Count > 0 then
                begin
                    for i := 0 to iPullRequest.GetHeaders.Count - 1 do
                    begin
                        vcCampo := TAPiHeader(iPullRequest.GetHeaders.Items[i]).header;
                        vcValor := TAPiHeader(iPullRequest.GetHeaders.Items[i]).Value;
                        RESTRequest.Params.AddHeader(vcCampo, vcValor);
                    end;
                end;
            end;

            if pOmniChat = False then
            begin
                RESTRequest.Params.AddHeader('filialLogada', pFilialLogada);

                RESTRequest.Params.AddHeader('empresaLogada', dmSistemas.EmpresaCodigo);

                RESTRequest.Params.AddHeader('nomeAplicacao', pNomeAplicacao);

                RESTRequest.Params.AddHeader('usuarioLogado', dmSistemas.UsuarioLogado);

            end;

            if iPullRequest.GetParams <> nil then
            begin
                if iPullRequest.GetParams.Count > 0 then
                begin
                    for i := 0 to iPullRequest.GetParams.Count - 1 do
                    begin
                        vcCampo := TAPiParams(iPullRequest.GetParams.Items[i]).param;
                        vcValor := TAPiParams(iPullRequest.GetParams.Items[i]).Value;

                        // if Pos('%', vcValor) > 0 then
                        // begin
                        // vcValor := vcValor.Replace('%', '#11');
                        // RESTRequest.Params.AddItem(vcCampo, vcValor, TAPiParams(iPullRequest.GetParams.Items[i]).paramKind);
                        // end
                        // else
                        RESTRequest.Params.AddItem(vcCampo, vcValor, TAPiParams(iPullRequest.GetParams.Items[i]).paramKind, [poDoNotEncode]);
                    end;
                end;
            end;

            if iPullRequest.GetResource <> '' then
                RESTRequest.Resource := iPullRequest.GetResource;

            RESTRequest.Response := RESTResponse;
            RESTRequest.SynchronizedEvents := False;
            RESTRequest.Name := 'RESTRequest';
            RESTRequest.Method := pRequestMethod;
            RESTRequest.Timeout := 60000;

            RESTRequest.Execute;

            FStatusCode := RESTResponse.StatusCode;
            FStatusText := RESTResponse.StatusText;
            pResponse := RESTResponse.Content;

            // pResponse := pResponse.Replace(#$D, EmptyStr).Replace(#$A, EmptyStr).Replace(#9, EmptyStr);

            if RESTResponse.StatusCode = 401 then
            begin
                // if (Pos('TDToken/Auth', cUrl) <= 0) and (Pos('grant_type=refresh_token', RESTRequest.Resource) <= 0) then
                // fLogin.FazerLogin(fLogin.edLoginUsuario.Text, fLogin.edLoginUsuarioSenha.Text, dmSistema.FilialLogada);//TAuthNode.New.RefreshToken;
            end;

            if pRespostaFull = False then
            begin
                FStatusPadrao := TFuncoes.GetForFieldValue(pResponse, 'STATUS');
                FMensagem := TFuncoes.GetForFieldValue(pResponse, 'MENSAGEM');
                cRespostaTratada := TFuncoes.GetForFieldValue(pResponse, 'RESPOSTA');

                if FStatusPadrao <> 'OK' then
                begin
                    if (FStatusCode <> 400) or (FMensagem.IsEmpty) then
                    begin
                        LogWrite(cCabMen);
                        LogWrite('Erro na resposta do servidor!');
                        LogWrite('API: ' + cUrl);
                    end;

                    if FMensagem.IsEmpty = False then
                    begin
                        LogWrite(cCabMen);
                        LogWrite(FMensagem);
                    end;
                    Exit;
                end;

                if FMensagem.IsEmpty = False then
                begin
                    LogWrite(cCabMen);
                    LogWrite(FMensagem);
                end;

                pResponse := cRespostaTratada;
            end;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabMen);
                LogWrite('Erro ao consumir API ' + cUrl);
                LogWrite(E.Message);
                try
                    pResponse := RESTResponse.Content;
                    FStatusCode := RESTResponse.StatusCode;
                    FStatusText := RESTResponse.StatusText;
                except
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if HTTPBasicAuthenticator <> nil then
                FreeAndNil(HTTPBasicAuthenticator);

            if RESTRequest <> nil then
                FreeAndNil(RESTRequest);

            if RESTResponse <> nil then
                FreeAndNil(RESTResponse);

            if RESTClient <> nil then
                FreeAndNil(RESTClient);
        except
            on E: Exception do
        end;
    end;
end;

constructor TApiNodeGeneric.Create;
begin
    iPullRequest := TApiRequest.New;
    Self.FStatusPadrao := '';
    Self.FMensagem := '';
end;

destructor TApiNodeGeneric.Destroy;
begin
    inherited;
end;

function TApiNodeGeneric.GetMensagemResposta: String;
begin
    Result := Self.FMensagem;
end;

function TApiNodeGeneric.GetStatusCodeString: String;
begin
    Result := 'Status Code: ' + Self.GetStatusCode.ToString + ' -> ' + Self.GetStatusText;
end;

function TApiNodeGeneric.GetStatusResposta: string;
begin
    Result := Self.FStatusPadrao;
end;

function TApiNodeGeneric.GetStatusCode: Integer;
begin
    Result := Self.FStatusCode;
end;

function TApiNodeGeneric.GetStatusText: String;
begin
    Result := Self.FStatusText;
end;

class function TApiNodeGeneric.New: iApiNodeGeneric;
begin
    Result := Self.Create;
end;

function TApiNodeGeneric.PullRequest: iApiRequest;
begin
    Result := iPullRequest;
end;

end.
