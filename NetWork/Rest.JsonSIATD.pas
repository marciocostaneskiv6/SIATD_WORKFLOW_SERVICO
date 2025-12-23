unit Rest.JsonSIATD;

interface

uses
    System.JSON,
    Rest.Client,
    Rest.Types,
    Entity.Rest.JSON;

type
    iAPIGeneric = interface
        ['{97654AA0-D12E-4E4E-8A53-9ED7A1F67377}']
        function Get(var pOk: Boolean): String;
        function Post(var pOk: Boolean): String;
        function Put(var pOk: Boolean): String;
        function Delete(var pOk: Boolean): String;
        function Patch(var pOk: Boolean): String;

        function StatusCode: Integer;
        function StatusText: String;

        function PullRequest: iApiRequest;
    end;

    TAPIGeneric = class(TInterfacedObject, iAPIGeneric)
        private
            function ConsumirApi(pRequestMethod: TRESTRequestMethod; var pOk: Boolean): String;
        public
        var
            iStatusCode: Integer;
            cStatusText: String;
            iPullRequest: iApiRequest;

            constructor Create;
            destructor Destroy; override;

            class function New: iAPIGeneric;

            function Get(var pOk: Boolean): String;
            function Post(var pOk: Boolean): String;
            function Put(var pOk: Boolean): String;
            function Delete(var pOk: Boolean): String;
            function Patch(var pOk: Boolean): String;

            function StatusCode: Integer;
            function StatusText: String;

            function PullRequest: iApiRequest;
    end;

implementation

uses System.SysUtils,
    Rest.Authenticator.Basic,
    dmSistema, uCore;

{ TAPIGeneric }

function TAPIGeneric.ConsumirApi(pRequestMethod: TRESTRequestMethod; var pOk: Boolean): string;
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
begin
    pOk := False;
    Result := '';
    try
        try
            HTTPBasicAuthenticator := nil;
            RESTRequest := nil;
            RESTResponse := nil;
            RESTClient := nil;

            cUsuarioAutenticacao := '';
            cSenhaAutenticacao := '';

            if iPullRequest.GetUrl.Trim.IsEmpty then
            begin
                LogWrite(Self.QualifiedClassName + '.ConsumirApi');
                LogWrite('Url em branco!');
                Exit;
            end;

            cUrl := iPullRequest.GetUrl;
            // dmSistema.LogSalvar('Url: ' + cUrl);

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

            // RESTClient.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8,, application/xml';
            // RESTClient.AcceptCharset := 'utf-8;q=0.8';
            // RESTClient.AcceptEncoding := 'utf-8';
            // RESTClient.FallbackCharsetEncoding := 'utf-8';
            // RESTClient.ContentType := 'application/json';
            // RESTClient.SynchronizedEvents := True;

            // Response
            RESTResponse := TRESTResponse.Create(RESTClient);
            // RESTResponse.ContentType := 'charset=UTF-8';
            RESTResponse.Name := 'RESTResponse';
            // RESTResponse.ContentEncoding := '';

            RESTRequest := TRESTRequest.Create(RESTClient);
            RESTRequest.Client := RESTClient;

            // RESTRequest.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8,';
            // RESTRequest.AcceptCharset := 'utf-8;q=0.8';

            if iPullRequest.GetBody.Trim.IsEmpty = False then
            begin
                RESTRequest.AddBody(iPullRequest.GetBody, 'charset=UTF-8');
                // dmSistema.LogSalvar('Body:');
                // dmSistema.LogSalvar(iPullRequest.GetBody);
            end
            else
            begin
                RESTRequest.AddBody('{}', 'charset=UTF-8');
            end;

            // Adiciona os Parametros
            RESTRequest.Params.AddItem('Accept-Charset', 'Content-Type', pkHTTPHEADER, [poDoNotEncode]);

            // if pParametroURL.IsEmpty = False then
            // RESTRequest.Resource := pParametroURL;

            if iPullRequest.GetHeaders <> nil then
            begin
                if iPullRequest.GetHeaders.Count > 0 then
                begin
                    // dmSistema.LogSalvar('Header:');
                    for i := 0 to iPullRequest.GetHeaders.Count - 1 do
                    begin
                        vcCampo := TAPiHeader(iPullRequest.GetHeaders.Items[i]).header;
                        vcValor := TAPiHeader(iPullRequest.GetHeaders.Items[i]).Value;
                        RESTRequest.Params.AddHeader(vcCampo, vcValor);
                        // dmSistema.LogSalvar('  ' + vcCampo + ': ' + vcValor);
                    end;
                end;
            end;

            if iPullRequest.GetParams <> nil then
            begin
                if iPullRequest.GetParams.Count > 0 then
                begin
                    // dmSistema.LogSalvar('Params: ');
                    for i := 0 to iPullRequest.GetParams.Count - 1 do
                    begin
                        vcCampo := TAPiParams(iPullRequest.GetParams.Items[i]).param;
                        vcValor := TAPiParams(iPullRequest.GetParams.Items[i]).Value;

                        // if Pos('%D', vcValor) > 0 then
                        if Pos('%', vcValor) > 0 then
                            RESTRequest.Params.AddItem(vcCampo, vcValor, pkGETorPOST)
                        else
                            RESTRequest.Params.AddItem(vcCampo, vcValor, pkGETorPOST, [poDoNotEncode]);

                        // dmSistema.LogSalvar('  ' + vcCampo + ': ' + vcValor);
                    end;
                end;
            end;

            RESTRequest.Response := RESTResponse;
            RESTRequest.SynchronizedEvents := False;
            RESTRequest.Name := 'RESTRequest';
            RESTRequest.Method := pRequestMethod;
            RESTRequest.Timeout := 60000;

            RESTRequest.Execute;

            iStatusCode := RESTResponse.StatusCode;
            cStatusText := RESTResponse.StatusText;
            Result := RESTResponse.Content;

            // dmSistema.LogSalvar('Status Code: ' + IntToStr(iStatusCode));
            // dmSistema.LogSalvar('Status Text: ' + cStatusText);
            // dmSistema.LogSalvar('. ');
            // dmSistema.LogSalvar('Response.Content: ');
            // dmSistema.LogSalvar(Result);

            pOk := True;

        except
            on E: Exception do
            begin
                // dmSistema.LogSalvar(E.Message);
            end;
        end;
    finally
        if HTTPBasicAuthenticator <> nil then
            FreeAndNil(HTTPBasicAuthenticator);

        if RESTRequest <> nil then
            FreeAndNil(RESTRequest);

        if RESTResponse <> nil then
            FreeAndNil(RESTResponse);

        if RESTClient <> nil then
            FreeAndNil(RESTClient);
    end;
end;

constructor TAPIGeneric.Create;
begin
    iPullRequest := TApiRequest.New;
end;

function TAPIGeneric.Delete(var pOk: Boolean): string;
begin
    try
        Result := ConsumirApi(rmDELETE, pOk);
    except
    end;
end;

destructor TAPIGeneric.Destroy;
begin
    inherited;
end;

function TAPIGeneric.Get(var pOk: Boolean): String;
begin
    try
        Result := ConsumirApi(rmGET, pOk);
    except
    end;
end;

class function TAPIGeneric.New: iAPIGeneric;
begin
    Result := Self.Create;
end;

function TAPIGeneric.Patch(var pOk: Boolean): String;
begin
    try
        Result := ConsumirApi(rmPATCH, pOk);
    except
    end;
end;

function TAPIGeneric.Post(var pOk: Boolean): String;
begin
    try
        Result := ConsumirApi(rmPOST, pOk);
    except
    end;
end;

function TAPIGeneric.PullRequest: iApiRequest;
begin
    Result := iPullRequest;
end;

function TAPIGeneric.Put(var pOk: Boolean): String;
begin
    try
        Result := ConsumirApi(rmPUT, pOk);
    except
    end;
end;

function TAPIGeneric.StatusCode: Integer;
begin
    Result := Self.iStatusCode;
end;

function TAPIGeneric.StatusText: String;
begin
    Result := Self.cStatusText;
end;

end.
