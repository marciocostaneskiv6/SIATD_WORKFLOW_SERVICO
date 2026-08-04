unit Rest.XML;

interface

Uses SimpleInterface,
    System.RTTI,
    System.Generics.Collections,
    System.Classes,
    System.Threading,
    System.SysUtils,
    System.Variants,
    System.Contnrs,
    System.JSON,
    Rest.Client,
    Rest.Authenticator.Basic,
    Rest.JSON,
    XML.XMLDoc,
    XML.XMLIntf,
    Winapi.ActiveX,
    Rest.Types,
    Vcl.Forms,
    SimpleRTTI;

Type
    iRestXml<T: class> = interface
        ['{AF227A8D-7B64-422C-8061-E9F004E25D0E}']
        function Consultar(pQueryConsulta: string; var pRetorno: TObjectList<T>): Boolean;
        function Alterar(pEntity: T; const alistFieldsForUpdate: TList<String>): Boolean;
    end;

    TRestXml<T: class, constructor> = class(TInterfacedObject, iRestXml<T>)
        private
            // Persistencias
            function ConsultaGenerica(pXmlConsulta: WideString; var pRetorno: WideString): Boolean;
            function PutGenerica(pXmlAlterar: WideString): WideString;

            // Convercoes
            function MontaXmlConsultaWS(pQuery: string): WideString;
            function MontaXmlAlterar_PUT_WS(pEntity: T; const alistFieldsForUpdate: TList<String>): WideString;
        public
            constructor Create;
            destructor Destroy; override;
            class function New: iRestXml<T>; overload;

            function Consultar(pQueryConsulta: string; var pRetorno: TObjectList<T>): Boolean;
            function Alterar(pEntity: T; const alistFieldsForUpdate: TList<String>): Boolean;
    end;

implementation

{ TRestXml<T> }

uses dmSistema, clsFuncoes, clsEnumeradores, Lib.XmlToJson, uCore, XML.xmldom;

function TRestXml<T>.Alterar(pEntity: T; const alistFieldsForUpdate: TList<String>): Boolean;
var
    cCabecalhoMensagemErro: String;
    cXmlAlterar, cXMLResposta: WideString;
    XMLDoc: TXMLDocument;
    NodeConsulta: IXMLNode;
begin
    Result := False;
    XMLDoc := nil;
    try
        try
            cCabecalhoMensagemErro := Self.QualifiedClassName + '.Alterar: - ERRO';

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
            end;

            cXmlAlterar := MontaXmlAlterar_PUT_WS(pEntity, alistFieldsForUpdate);

            if Trim(cXmlAlterar) = '' then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite('Xml em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            cXMLResposta := Self.PutGenerica(cXmlAlterar);
            // Inicializa a biblioteca COM, necessária para o TXMLDocument usar o MSXML DOM Vendor
            CoInitialize(nil);

            XMLDoc := TXMLDocument.Create(Application);
            XMLDoc.XML.Add(cXMLResposta);
            XMLDoc.Active := True;
            NodeConsulta := XMLDoc.ChildNodes.FindNode('Alterar');
            if NodeConsulta <> nil then
            begin
                if NodeConsulta.ChildNodes['Status'].Text <> 'OK' then
                begin
                    LogWriteLinhaInicio;
                    LogWrite(cCabecalhoMensagemErro);
                    LogWrite('Status: ' + NodeConsulta.ChildNodes['Status'].Text);
                    LogWrite('Mensagem: ' + NodeConsulta.ChildNodes['Msg'].Text);
                    LogWrite('Tag Query Resposta: ' + NodeConsulta.ChildNodes['Query'].Text);
                    LogWriteLinhaFinal;
                    Exit;
                end;
            end
            else
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite('Erro ao alterar o registro');
                LogWrite(' ');
                LogWrite(cXmlAlterar);
                LogWrite(' ');
                LogWrite(cXMLResposta);
                LogWriteLinhaFinal;
                Exit;
            end;

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite(cCabecalhoMensagemErro);
                LogWriteLinhaFinal;
            end;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite(E.Message);
                LogWrite(cXmlAlterar);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if XMLDoc <> nil then
                XMLDoc.Destroy;
        except
        end;

        // Desinicializa a biblioteca COM
        CoUninitialize;
    end;
end;

function TRestXml<T>.ConsultaGenerica(pXmlConsulta: WideString; var pRetorno: WideString): Boolean;
var
    RESTClient: TRESTClient;
    RESTResponse: TRESTResponse;
    HTTPBasicAuthenticator: THTTPBasicAuthenticator;
    RESTRequest: TRESTRequest;
    cErro: WideString;
    cURL, cUsuarioAutenticacao, cSenhaAutenticacao, cServico: String;

    XMLDoc: TXMLDocument;
    NodeConsulta, NodeDadosRet: IXMLNode;

    cFilial: String;
    cCabecalhoMensagemErro: String;
    cErro2: WideString;
begin
    Result := False;
    pRetorno := '';
    XMLDoc := nil;
    try
        try
            cCabecalhoMensagemErro := Self.ClassName + '.ConsultaGenerica: ';

            cFilial := dmSistemas.FilialCodigo;

            if cFilial = '' then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro + 'Filial não pode estar em branco!');
                LogWriteLinhaFinal;
                Exit;
            end;

            cServico := TFuncoes.ParametroValor(cFilial, 'WSCONSULTA');
            // URL consulta generica WebService TOTVS
            cURL := TFuncoes.ParametroValor(cFilial, 'WSURLBASE') + cServico;
            if Trim(cURL) = '' then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro + 'Erro URL WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            // Usuario autenticacao
//            cUsuarioAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRTOTVS');
            // Senha autenticacao
            //cSenhaAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRSENHATOTVS');
            if TFuncoes.UsuarioSenhaRest(cUsuarioAutenticacao, cSenhaAutenticacao) = False then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro + 'Erro Usuario autenticação WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            if (Trim(cUsuarioAutenticacao) = '') or (Trim(cSenhaAutenticacao) = '') then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro + 'Erro Usuario autenticação WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            HTTPBasicAuthenticator := THTTPBasicAuthenticator.Create(cUsuarioAutenticacao, cSenhaAutenticacao);
            HTTPBasicAuthenticator.Username := cUsuarioAutenticacao;
            HTTPBasicAuthenticator.Password := cSenhaAutenticacao;
            HTTPBasicAuthenticator.Name := 'HTTPBasicAuthenticator';

            // Client
            RESTClient := TRESTClient.Create(cURL);
            RESTClient.Authenticator := HTTPBasicAuthenticator;
            RESTClient.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8, application/xml,';
            RESTClient.AcceptCharset := 'UTF-8, *;q=0.8';
            RESTClient.BaseURL := cURL; // 'http://192.168.240.48:8084/rest/INTTD_CONSULTAGENERICA';
            RESTClient.Name := 'RESTClient';
            // Params = <>
            RESTClient.HandleRedirects := True;
            RESTClient.RaiseExceptionOn500 := False;

            // Response
            RESTResponse := TRESTResponse.Create(RESTClient);
            RESTResponse.ContentType := 'application/xml';
            RESTResponse.Name := 'RESTResponse';

            RESTRequest := TRESTRequest.Create(RESTClient);
            RESTRequest.Client := RESTClient;

            RESTRequest.Params.AddItem('cXML', pXmlConsulta);
            RESTRequest.Params.AddItem('Tenantid', dmSistemas.EmpresaCodigo + ',' + cFilial, pkHTTPHEADER, [poDoNotEncode]);
            RESTRequest.Params.AddItem('cLIN', '1000');

            RESTRequest.Response := RESTResponse;
            RESTRequest.SynchronizedEvents := False;
            RESTRequest.Name := 'RESTRequest';
            RESTRequest.Method := rmGET;
            RESTRequest.Timeout := 60000;

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite(' ');
                LogWrite('URL: ' + cURL);
                LogWrite('Parametros:');

                for var i := 0 to RESTRequest.Params.Count - 1 do
                    LogWrite(RESTRequest.Params.Items[i].Name + ': ' + RESTRequest.Params.Items[i].Value);

                // LogWrite('XML:');
                // LogWrite(pXmlConsulta);
            end;

            RESTRequest.Execute;

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite('Status Code: ' + RESTResponse.StatusCode.ToString);
                LogWrite('Status Text: ' + RESTResponse.StatusText);
            end;

            // if RESTResponse.StatusCode <> 200 then
            // begin
            // TFuncoes.MensagemErro(IntToStr(RESTResponse.StatusCode) + ' - ' + RESTResponse.StatusText);
            // end;

            pRetorno := RESTResponse.Content;

            cErro := 'errorCode';
            cErro2 := 'HTTPREST- Error report';

            if (Pos(cErro, pRetorno) > 0) or (Pos(cErro2, pRetorno) > 0) then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite(pRetorno);
                LogWriteLinhaFinal;
                Exit;
            end;

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite(' ');
                LogWrite('Retorno: ');
                LogWrite(pRetorno);
            end;

            // Inicializa a biblioteca COM, necessária para o TXMLDocument usar o MSXML DOM Vendor
            CoInitialize(nil);

            XMLDoc := TXMLDocument.Create(Application);
            XMLDoc.XML.Add(pRetorno);
            XMLDoc.Active := True;
            NodeConsulta := XMLDoc.ChildNodes.FindNode('Consulta');

            // XMLDoc := NewXMLDocument;
            // XMLDoc.LoadFromXML(pRetorno);
            //
            // NodeConsulta := XMLDoc.DocumentElement.ChildNodes.FindNode('Consulta');

            if NodeConsulta <> nil then
            begin
                for var i := 0 to NodeConsulta.ChildNodes.Count - 1 do
                begin
                    NodeDadosRet := NodeConsulta.ChildNodes[i];
                    cErro := NodeDadosRet.ChildNodes['Status'].Text;
                    if UpperCase(cErro) <> 'OK' then
                    begin
                        LogWriteLinhaInicio;
                        LogWrite(cCabecalhoMensagemErro);
                        LogWrite('ERRO:');
                        LogWrite(pRetorno);
                        LogWriteLinhaFinal;
                        Exit;
                    end;
                    Break;
                end;
            end;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite('Consultar - ' + cServico);
                LogWrite(E.Message);
                LogWrite('url: ' + cURL);
                LogWrite(pXmlConsulta);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if HTTPBasicAuthenticator <> nil then
                FreeAndNil(HTTPBasicAuthenticator);
        except
        end;

        try
            if RESTRequest <> nil then
                FreeAndNil(RESTRequest);
        except
        end;

        try
            if RESTResponse <> nil then
                FreeAndNil(RESTResponse);
        except
        end;

        try
            if RESTClient <> nil then
                FreeAndNil(RESTClient);
        except
        end;

        try
            if XMLDoc <> nil then
                XMLDoc.Destroy;
        except
        end;

        // Desinicializa a biblioteca COM
        CoUninitialize;
    end;
end;

function TRestXml<T>.Consultar(pQueryConsulta: string; var pRetorno: TObjectList<T>): Boolean;
var
    cXmlConsulta: WideString;
    cXmlRetorno: WideString;
    XMLDoc: TXMLDocument;
    NodeConsulta: IXMLNode;
    cTeste: WideString;
    cJson: String;
    aEntity: T;
    aJson: TJSONArray;
begin
    Result := False;
    cXmlRetorno := '';
    aEntity := nil;
    XMLDoc := nil;
    aJson := nil;
    try
        try

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWriteLinhaInicio;
                LogWrite('Query para consulta generica XML: ');
                LogWrite(pQueryConsulta);
            end;

            cXmlConsulta := MontaXmlConsultaWS(pQueryConsulta);

            if Self.ConsultaGenerica(cXmlConsulta, cXmlRetorno) = False then
                Exit;

            // Inicializa a biblioteca COM, necessária para o TXMLDocument usar o MSXML DOM Vendor
            CoInitialize(nil);

            XMLDoc := TXMLDocument.Create(Application);
            XMLDoc.XML.Add(cXmlRetorno);
            XMLDoc.Active := True;

            cTeste := '<Alterar>';
            if Pos(cTeste, cXmlRetorno) > 0 then
            begin
                NodeConsulta := XMLDoc.ChildNodes.FindNode('Alterar');
                cTeste := 'A';
            end
            else
            begin
                NodeConsulta := XMLDoc.ChildNodes.FindNode('Consulta');
                cTeste := 'C';
            end;

            cJson := xml_to_json(NodeConsulta);
            if Copy(cJson, 1, 1) = '{' then
                cJson := Copy(cJson, 2, Length(cJson) - 2);

            cJson := '[' + cJson.Replace('"DadosRet":', '') + ']';

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite('Converter retorno XML para JSON');
                LogWrite(cJson);
                LogWriteLinhaFinal;
            end;

            aEntity := T.Create;

            if TSimpleRTTI<T>.New(aEntity).JsonStringPToJsonArray(cJson, aJson) = False then
                Exit;

            TSimpleRTTI<T>.New(aEntity).JsonArrayToObjectList(aJson, pRetorno);

            // pRetorno := XmlParaDataSet(cXmlRetorno, pCamposRetorno);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro consulta generica XML');
                LogWrite(pQueryConsulta);
                LogWrite(E.Message);
                LogWriteLinhaInicio;
            end;
        end;
    finally
        try
            if aEntity <> nil then
                FreeAndNil(aEntity);
        except
        end;

        try
            if XMLDoc <> nil then
                XMLDoc.Destroy;
        except
        end;

        try
            if aJson <> nil then
                FreeAndNil(aJson);
        except
        end;

        // Desinicializa a biblioteca COM
        CoUninitialize;
    end;
end;

constructor TRestXml<T>.Create;
begin

end;

destructor TRestXml<T>.Destroy;
begin

    inherited;
end;

function TRestXml<T>.MontaXmlAlterar_PUT_WS(pEntity: T; const alistFieldsForUpdate: TList<String>): WideString;
var
    lTemCampoPK, lTemCampoAlteracao, lTemIndice: Boolean;
    lAlterarAvancado: Boolean;
    cIndiceUnico: String;
    cTabelaName: String;
    cPrimaryKey: String;
    cFiltros: String;
    cCampoUpdate: String;
begin
    try
        try
            lTemCampoPK := False;
            lTemCampoAlteracao := False;
            lTemIndice := False;
            cIndiceUnico := '';
            cTabelaName := '';
            cPrimaryKey := '';
            cFiltros := '';
            cCampoUpdate := '';

            // Com reckloc direto
            if (TSimpleRTTI<T>.New(pEntity).TabelaXmlAlteracaoPorRecLock) then
                lAlterarAvancado := True
            else
                lAlterarAvancado := False;

            TSimpleRTTI<T>.New(pEntity).TabelaXmlIndiceUnico(cIndiceUnico);
            // if (pTabela.IndiceUnico <> '') or (pTabela.IndiceUnicoNickName <> '') then
            if cIndiceUnico.Trim.IsEmpty = False then
                lTemIndice := True;

            if lTemIndice = False then
                raise Exception.Create('Favor informar a ordem do indice para alteração');

            // Tratamento de dados para o TOTVS
            if TSimpleRTTI<T>.New(pEntity).XmlTratamento(pEntity) = False then
                Exit;

            TSimpleRTTI<T>.New(pEntity).TableName(cTabelaName);

            Result := '<?xml version="1.0" encoding="utf-8"?>';
            Result := Result + '<Alterar>';

            if lAlterarAvancado then
            begin
                // Ordem do indice a ser usado pelo TOTVS
                Result := Result + '<IdTabela>';
                Result := Result + '<ALIASTAB>' + Copy(cTabelaName, 1, 3) + '</ALIASTAB>';
                if cIndiceUnico.Trim.Length > 0 then
                begin
                    if cIndiceUnico.Trim.Length <= 2 then
                    begin
                        Result := Result + '<NUNIDX>' + cIndiceUnico + '</NUNIDX>';
                        Result := Result + '<NICKNAME></NICKNAME>';
                    end
                    else
                    begin
                        Result := Result + '<NUNIDX></NUNIDX>';
                        Result := Result + '<NICKNAME>' + cIndiceUnico + '</NICKNAME>';
                    end;
                end
                else
                begin
                    Result := Result + '<NUNIDX></NUNIDX>';
                    Result := Result + '<NICKNAME></NICKNAME>';
                end;
                Result := Result + '</IdTabela>';

                Result := Result + '<Indices>';
            end;

            // Pega campo PrimaryKey
            TSimpleRTTI<T>.New(pEntity).PrimaryKey(cPrimaryKey, True, True);
            if cPrimaryKey.Trim.IsEmpty = False then
            begin
                Result := Result + cPrimaryKey;
                lTemCampoPK := True;
            end;

            if lAlterarAvancado then
            begin
                Result := Result + '</Indices>';

                // Campos fora do indice usado para filtrar os registros que devem ser alterados
                Result := Result + '<Filtros>';
                TSimpleRTTI<T>.New(pEntity).FieldFiltro(cFiltros);
                if cFiltros.Trim.IsEmpty = False then
                begin
                    Result := Result + cFiltros;
                    lTemCampoAlteracao := True;
                end;
                Result := Result + '</Filtros>';
            end;

            // Campos que sofrerão a alteração/update
            Result := Result + '<Campos>';
            TSimpleRTTI<T>.New(pEntity).FieldsForXml_PUT_POST(cCampoUpdate, alistFieldsForUpdate);
            if cCampoUpdate.Trim.IsEmpty = False then
            begin
                Result := Result + cCampoUpdate;
                lTemCampoAlteracao := True;
            end;
            Result := Result + '</Campos>';
            Result := Result + '</Alterar>';

            if (not lTemCampoPK) and (not lAlterarAvancado) then
            begin
                Result := '';
                raise Exception.Create('Favor informar campo(s) Primary Key para Alteração de registro(s)!');
            end;

            if not lTemCampoAlteracao then
            begin
                Result := '';
                raise Exception.Create('Favor informar campo(s) para Alteração de registro(s)!');
            end;
        except
            on E: Exception do
            begin
                Result := '';
                raise Exception.Create('Erro ao alterar o registro'#13#10 + #13#10 + E.Message);
            end;
        end;
    finally

    end;
end;

function TRestXml<T>.MontaXmlConsultaWS(pQuery: string): WideString;
var
    lTemCampoRetorno: Boolean;
    cCamposRetorno: String;
    oEntity: T;
begin
    Result := '';
    oEntity := nil;
    try
        try
            lTemCampoRetorno := False;

            { Tratamento para condições do sql, exemplo "<" e ">" são tags do xml não pode ser usada }
            pQuery := StringReplace(pQuery, '<', '{', [rfReplaceAll, rfIgnoreCase]);
            pQuery := StringReplace(pQuery, '>', '}', [rfReplaceAll, rfIgnoreCase]);

            Result := '<?xml version="1.0" encoding="UTF-8"?>';
            Result := Result + '<Consulta>';
            Result := Result + '<Query>' + pQuery + '</Query>';
            Result := Result + '<CamposRet>';

            oEntity := T.Create;
            TSimpleRTTI<T>.New(oEntity).Fields(cCamposRetorno, True, 'Campo');
            if cCamposRetorno.Trim.IsEmpty = False then
            begin
                Result := Result + cCamposRetorno;
                lTemCampoRetorno := True;
            end;

            Result := Result + '</CamposRet>';
            Result := Result + '</Consulta>';

            if not lTemCampoRetorno then
            begin
                Result := '';
                LogWriteLinhaInicio;
                LogWrite('Favor informar campos de retorno!');
                LogWriteLinhaFinal;
            end;
        except
            on E: Exception do
            begin
                Result := '';
                LogWriteLinhaInicio;
                LogWrite(Self.ClassName + '.MontaXmlConsultaWS: Erro ao montar XML consulta');
                LogWrite(E.Message);
                LogWrite(pQuery);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

class function TRestXml<T>.New: iRestXml<T>;
begin
    Result := Self.Create;
end;

function TRestXml<T>.PutGenerica(pXmlAlterar: WideString): WideString;
var
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    HTTPBasicAuthenticator: THTTPBasicAuthenticator;
    cRet, cErro, cErro2: WideString;
    cURL, cUsuarioAutenticacao, cSenhaAutenticacao: String;
    cServico: String;
    cFilial: String;
    cCabecalhoMensagemErro: String;
begin
    Result := '';
    try
        try
            cCabecalhoMensagemErro := Self.ClassName + '.PutGenerica: - ERRO';
            cFilial := dmSistemas.FilialCodigo;
            // Alterarcao generica
            cServico := TFuncoes.ParametroValor(cFilial, 'WSALTERAGE', 'ERRO');

            // URL serviço Alteração
            cURL := TFuncoes.ParametroValor(cFilial, 'WSURLBASE') + cServico;

            if Trim(cURL) = '' then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite('Erro URL Alteração WebService TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            // Usuario e senha para autenticacao com o TOTVS
//            cUsuarioAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRTOTVS');
//            cSenhaAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRSENHATOTVS');
            if TFuncoes.UsuarioSenhaRest(cUsuarioAutenticacao, cSenhaAutenticacao) = False then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro + 'Erro Usuario autenticação WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            if (Trim(cUsuarioAutenticacao) = '') or (Trim(cSenhaAutenticacao) = '') then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite('Erro Usuario autenticação WebService TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            // Componente de autenticacao
            HTTPBasicAuthenticator := THTTPBasicAuthenticator.Create(cUsuarioAutenticacao, cSenhaAutenticacao);
            HTTPBasicAuthenticator.Username := cUsuarioAutenticacao;
            HTTPBasicAuthenticator.Password := cSenhaAutenticacao;
            HTTPBasicAuthenticator.Name := 'HTTPBasicAuthenticator';

            // Client
            RESTClient := TRESTClient.Create(cURL);
            RESTClient.Authenticator := HTTPBasicAuthenticator;
            // RESTClient.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8, application/xml,';
            // RESTClient.AcceptCharset := 'UTF-8, *;q=0.8';
            RESTClient.BaseURL := cURL;
            RESTClient.Name := 'RESTClient';
            // RESTClient.ContentType := 'application/xml';
            // RESTClient.HandleRedirects := True;
            // RESTClient.RaiseExceptionOn500 := False;
            // RESTClient.AutoCreateParams := True;
            RESTClient.SynchronizedEvents := False;

            // Response
            RESTResponse := TRESTResponse.Create(RESTClient);
            // RESTResponse.ContentType := 'application/xml';
            RESTResponse.Name := 'RESTResponse';

            RESTRequest := TRESTRequest.Create(RESTClient);
            RESTRequest.Client := RESTClient;
            RESTRequest.Method := rmPUT;
            RESTRequest.Response := RESTResponse;
            RESTRequest.SynchronizedEvents := False;
            RESTRequest.Name := 'RESTRequest';
            RESTRequest.Timeout := 60000;
            // RESTRequest.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8,';
            // RESTRequest.AcceptCharset := 'utf-8, *;q=0.8';
            // RESTRequest.AutoCreateParams := True;
            // RESTRequest.HandleRedirects := True;

            RESTRequest.Params.Clear;

            // RESTRequest.Params.AddItem('Tenantid', TFuncoes.EmpresaCodigo + ',' + cFilial, pkHTTPHEADER, [poDoNotEncode]); // , ctAPPLICATION_XML);

            RESTRequest.Params.Add;
            RESTRequest.Params[0].Kind := pkREQUESTBODY;
            RESTRequest.Params[0].Name := 'body';
            RESTRequest.Params[0].Options := [poDoNotEncode];
            RESTRequest.Params[0].ContentType := ctAPPLICATION_XML;

            RESTRequest.AddBody(pXmlAlterar);

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite(' ');
                LogWrite(Self.QualifiedClassName + '.PutGenerica');
                LogWrite('URL: ' + cURL);
                LogWrite('Metodo: PUT');
                LogWrite('Parametros:');

                for var i := 0 to RESTRequest.Params.Count - 1 do
                    LogWrite(RESTRequest.Params.Items[i].Name + ': ' + RESTRequest.Params.Items[i].Value);

                // LogWrite('XML:');
                // LogWrite(pXmlAlterar);
            end;

            RESTRequest.Execute;

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite(' ');
                LogWrite('Status Code: ' + RESTResponse.StatusCode.ToString);
                LogWrite('Status Text: ' + RESTResponse.StatusText);
            end;

            Result := RESTResponse.Content;

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite(' ');
                LogWrite('Retorno');
                LogWrite(Result);
            end;

            cRet := Result;

            cErro := 'errorCode';
            cErro2 := 'HTTPREST- Error report';

            if (Pos(cErro, cRet) > 0) or (Pos(cErro2, cRet) > 0) then
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite(cRet);
                LogWriteLinhaFinal;
                Exit;
            end;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabecalhoMensagemErro);
                LogWrite('Serviço: ' + cServico);
                LogWrite('Url: ' + cURL);
                LogWrite(E.Message);
                LogWrite(pXmlAlterar);

                if Result <> '' then
                    LogWrite(Result);

                LogWriteLinhaFinal;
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

end.
