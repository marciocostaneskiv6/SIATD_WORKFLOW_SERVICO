unit Dao.Orcamento_ControleIntegracao_TOTVS_Z80;

interface

uses
    System.JSON,
    System.Classes,
    Winapi.ActiveX,
    System.Generics.Collections,
    clsEnumeradores,
    Lib.Rest.Json_TOTVS,
    Entity.OrcamentoControleIntegracao_TOTVS_Z80;

type
    iDaoControleIntegracaoZ80TOTVS = interface
        ['{FBE0439C-2E00-4020-958C-69C8377D0EDF}']
        function Get(var pLista: TObjectList<TOrcamentoControleIntegracao_Z80_TOTVS>; pFilial, pOrcamentoSIATD: String): Boolean;

        // function PutSIATD_Json(pFilial, pOrcamentoSIATD: String; pStatusSIATDAlterar: TEnum_Z80_SIATD): Boolean;
        function PutSIATD_Json_Sem_Regra(pFilial, pOrcamentoSIATD: String; pStatusSIATDAlterar: TEnum_Z80_SIATD): Boolean;
        // function PutSIATD_XML(pFilial, pOrcamentoSIATD, pStatusSIATDAlterar, pUsuarioLogado: String; var pStatusResposta: TEnumStatusResposta): Boolean;
        // function PutSIATD_Xml_TESTE(pFilial, pOrcamentoSIATD, pStatusSIATDAlterar: String; var pStatusResposta: TEnumStatusResposta; var pMensagemErro: String): Boolean;

        function PutTOTVS_Json(pFilial, pOrcamentoSIATD: String; pStatusTOTVSlterar: TEnum_Z80_TOTVS): Boolean;
        // function PutTOTVS_Xml_TESTE(pFilial, pOrcamentoSIATD, pStatusTOTVSlterar: String; var pStatusResposta: TEnumStatusResposta; var pMensagemErro: String): Boolean;
        // function PutTOTVS_Xml(pFilial, pOrcamentoSIATD, pStatusTOTVSlterar, pUsuarioLogado: String; var pStatusResposta: TEnumStatusResposta): Boolean;

        // function Patch_Json(pFilial, pOrcamentoSIATD: String; pZ80_TOTVSlterar: TEnum_Z80_TOTVS = ztNulo; pZ80_SIATDAlterar: TEnum_Z80_SIATD = zsNulo): Boolean;

        function PegaStatusTOTVS(pFilial, pNumeroOrcamentoSIATD: String; var pStatusTOTVS: TEnum_Z80_TOTVS): Boolean;
        function PegaStatusSIATD(pFilial, pNumeroOrcamentoSIATD: String; var pStatusSIATD: TEnum_Z80_SIATD): Boolean;

        // function LiberaOrcamentoParaFaturar(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, pBody: String): Boolean;
    end;

    TDaoControleIntegracaoZ80TOTVS = class(TInterfacedObject, iDaoControleIntegracaoZ80TOTVS)
        private
            FJArray: TJSONArray;
            // FControleIntegracao: TControleIntegracaoZ80TOTVS;
            function ValidaRetornoTotvs(pRetorno: UTF8String): Boolean;
        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoControleIntegracaoZ80TOTVS;
            function Get(var pLista: TObjectList<TOrcamentoControleIntegracao_Z80_TOTVS>; pFilial, pOrcamentoSIATD: String): Boolean;

            // function PutSIATD_Json(pFilial, pOrcamentoSIATD: String; pStatusSIATDAlterar: TEnum_Z80_SIATD): Boolean;
            function PutSIATD_Json_Sem_Regra(pFilial, pOrcamentoSIATD: String; pStatusSIATDAlterar: TEnum_Z80_SIATD): Boolean;

            // function PutSIATD_XML(pFilial, pOrcamentoSIATD, pStatusSIATDAlterar, pUsuarioLogado: String): Boolean;
            // function PutSIATD_Xml_TESTE(pFilial, pOrcamentoSIATD, pStatusSIATDAlterar: String; var pMensagemErro: String): Boolean;

            function PutTOTVS_Json(pFilial, pOrcamentoSIATD: String; pStatusTOTVSlterar: TEnum_Z80_TOTVS): Boolean;
            // function PutTOTVS_Xml_TESTE(pFilial, pOrcamentoSIATD, pStatusTOTVSlterar: String; var pMensagemErro: String): Boolean;
            // function PutTOTVS_Xml(pFilial, pOrcamentoSIATD, pStatusTOTVSlterar, pUsuarioLogado: String): Boolean;

            // function Patch_Json(pFilial, pOrcamentoSIATD: String; pZ80_TOTVSlterar: TEnum_Z80_TOTVS = ztNulo; pZ80_SIATDAlterar: TEnum_Z80_SIATD = zsNulo): Boolean;

            function PegaStatusTOTVS(pFilial, pNumeroOrcamentoSIATD: String; var pStatusTOTVS: TEnum_Z80_TOTVS): Boolean;
            function PegaStatusSIATD(pFilial, pNumeroOrcamentoSIATD: String; var pStatusSIATD: TEnum_Z80_SIATD): Boolean;

            // function LiberaOrcamentoParaFaturar(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, pBody: String): Boolean;
    end;

implementation

uses
    SimpleRTTI,
    Data.DB,
    Rest.JSON,
    Rest.Types,
    System.SysUtils,
    Rest.Client,
    Rest.Authenticator.Basic,
    Xml.XMLDoc,
    Xml.XMLIntf,
    clsFuncoes,
    Entity.Rest.JSON,
    dmSistema,
    Rest.JsonSIATD,
    // Dao.LinkPagamentoHistoricoZMG,
    SimpleQueryFiredac,
    Lib.XmlToJson,
    uCore;

{ TDaoControleIntegracaoZ80TOTVS }

constructor TDaoControleIntegracaoZ80TOTVS.Create;
begin
    FJArray := nil;
end;

destructor TDaoControleIntegracaoZ80TOTVS.Destroy;
begin
    if FJArray <> nil then
        FreeAndNil(FJArray);
    inherited;
end;

function TDaoControleIntegracaoZ80TOTVS.Get(var pLista: TObjectList<TOrcamentoControleIntegracao_Z80_TOTVS>; pFilial, pOrcamentoSIATD: String): Boolean;
var
    iTotvsApi: iServicesApiTotvs<TOrcamentoControleIntegracao_Z80_TOTVS>;
    ParamsApi: TList;
    i: Integer;
begin
    FJArray := nil;
    Result := False;
    try
        try
            // Add os paramentros
            ParamsApi := TList.Create;
            ParamsApi.Add(TAPiParams.Create('tenantid', pFilial));
            ParamsApi.Add(TAPiParams.Create('filial', pFilial));
            ParamsApi.Add(TAPiParams.Create('orcamentoSIATD', pOrcamentoSIATD));

            iTotvsApi := TServicesApiTotvs<TOrcamentoControleIntegracao_Z80_TOTVS>.New;

            iTotvsApi.Find(ParamsApi, Result, pLista);
            if not Result then
            begin
                Exit;
            end;
            // iTotvsApi.ToJsonArray(FJArray);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Get');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        if ParamsApi <> nil then
        begin
            for i := 0 to ParamsApi.Count - 1 do
                TAPiParams(ParamsApi.Items[i]).Destroy;
            FreeAndNil(ParamsApi);
            ParamsApi := nil;
        end;
    end;
end;

// function TDaoControleIntegracaoZ80TOTVS.LiberaOrcamentoParaFaturar(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, pBody: String): Boolean;
// var
// JSON: TJson;
// OJobj: TJSONObject;
// iApi: iAPIGeneric;
// cResposta: String;
// cApi_URL: string;
// cRequisicao: string;
// cUserAutenticacao: string;
// cSenhaAutenticacao: string;
// oRetornoTOTVS: TRetornoTOTVS;
// cQuery: string;
// lErro: Boolean;
// begin
// Result := False;
// JSON := nil;
// OJobj := nil;
// oRetornoTOTVS := nil;
// try
// try
// if pOrcamentoFilial.Trim.IsEmpty then
// begin
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite('Filial do orçamento branco!');
// Exit;
// end;
//
// if pOrcamentoNumero.Trim.IsEmpty then
// begin
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite('Número do orçamento branco!');
// Exit;
// end;
//
// cApi_URL := TFuncoes.ParametroValor(pOrcamentoFilial, 'ATJATULINK');
//
// if cApi_URL.Trim.IsEmpty then
// begin
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite(' URl não encontrada.');
// Exit;
// end;
//
// cUserAutenticacao := TFuncoes.ParametroValor(pOrcamentoFilial, 'WSUSERAUT');
// cSenhaAutenticacao := TFuncoes.Criptografa(TFuncoes.ParametroValor(pOrcamentoFilial, 'WSSENHAAUT'), crDescriptografar);
//
// if (Trim(cUserAutenticacao) = '') or (Trim(cSenhaAutenticacao) = '') then
// begin
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite('Erro Usuario autenticação WebService Consulta TOTVS está em branco');
// Exit;
// end;
//
// iApi := TAPIGeneric.New;
// iApi.PullRequest.SetBaseAuthenticator(cUserAutenticacao, cSenhaAutenticacao);
// iApi.PullRequest.Seturl(cApi_URL);
// iApi.PullRequest.Setbody(pBody);
//
// try
// TDaoLinkPagamentoHistoricoZMG.New.GravarHistoricoZMG(pOrcamentoFilial, pOrcamentoNumero, cApi_URL, pBody, '');
// except
// end;
//
// cResposta := iApi.Post(lErro);
//
// try
// TDaoLinkPagamentoHistoricoZMG.New.GravarHistoricoZMG(pOrcamentoFilial, pOrcamentoNumero, cApi_URL, '', cResposta);
// except
// end;
//
// if not lErro then
// begin
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite('Erro ao autenticar o usuário');
// LogWrite('Responsta API: ' + cResposta);
//
// if iApi.StatusCode <> 0 then
// LogWrite('Status Code: ' + iApi.StatusCode.ToString);
//
// if iApi.StatusText <> '' then
// LogWrite('Status Text: ' + iApi.StatusText);
// Exit;
// end;
//
// if iApi.StatusCode >= 400 then
// begin
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite('Erro ao gerar link de pagamento');
// LogWrite(cResposta);
// Exit;
// end;
//
// cResposta := cResposta.Replace(#$D, EmptyStr).Replace(#$A, EmptyStr).Replace(#9, EmptyStr);
//
// if (cResposta.Trim.IsEmpty = False) and (not cResposta.Equals('[]')) then
// begin
// try
// if JSON <> nil then
// FreeAndNil(JSON);
// except
// end;
// JSON := TJson.Create;
// try
// oRetornoTOTVS := JSON.JsonToObject<TRetornoTOTVS>(cResposta, []);
// except
// begin
// LogWriteLinhaInicio;
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite('Erro ao converter resposta api ' + cApi_URL + ' em objeto!');
// LogWrite(' ');
// LogWrite(cResposta);
// LogWriteLinhaFinal;
// Exit;
// end;
// end;
// end;
//
// if oRetornoTOTVS = nil then
// begin
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite('Erro ao converter resposta api ' + cApi_URL + ' em objeto!');
// LogWrite(cResposta);
// Exit;
// end;
//
// if oRetornoTOTVS.STATUS.Trim.ToUpper <> 'SUCESSO' then
// begin
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite(oRetornoTOTVS.MENSAGEM.Trim);
// Exit;
// end;
//
// cQuery := 'UPDATE ZMF' + TFuncoes.EmpresaCodigo + '0 SET ZMF_SITUA = ' + QuotedStr('RY');
// cQuery := cQuery + ', ZMF_USERID = ' + QuotedStr(pUusarioLogado);
// cQuery := cQuery + ' WHERE ZMF_FILIAL = ' + QuotedStr(pOrcamentoFilial);
// cQuery := cQuery + ' AND ZMF_ORCSIA = ' + QuotedStr(pOrcamentoNumero);
// cQuery := cQuery + ' AND D_E_L_E_T_= ' + QuotedStr('');
//
// TSimpleQueryFiredac.New(nil).ExecSQL(cQuery);
//
// Result := True;
// except
// on E: Exception do
// begin
// LogWriteLinhaInicio;
// LogWrite(Self.QualifiedClassName + '.LiberaOrcamentoParaFaturar');
// LogWrite('Erro ao criar link de pagamento!');
// LogWrite(E.Message);
// LogWriteLinhaFinal;
// end;
// end;
// finally
// try
// if JSON <> nil then
// FreeAndNil(JSON);
// except
// end;
//
// try
// if OJobj <> nil then
// FreeAndNil(OJobj);
// except
// end;
//
// try
// if oRetornoTOTVS <> nil then
// FreeAndNil(oRetornoTOTVS);
// except
// end;
// end;
// end;

class function TDaoControleIntegracaoZ80TOTVS.New: iDaoControleIntegracaoZ80TOTVS;
begin
    Result := Self.Create;
end;

// function TDaoControleIntegracaoZ80TOTVS.Patch_Json(pFilial: string; pOrcamentoSIATD: string; pZ80_TOTVSlterar: TEnum_Z80_TOTVS; pZ80_SIATDAlterar: TEnum_Z80_SIATD): Boolean;
// var
// cUrl, UserAutenticacao, SenhaAutenticacao: String;
// vApi: iAPIGeneric;
// cRetorno: UTF8String;
// cAutorizacao: String;
// begin
// Result := False;
// try
// try
// cUrl := TFuncoes.ParametroValor(pFilial, 'WSZ80TOTVS');
//
// UserAutenticacao := TFuncoes.ParametroValor(pFilial, 'WSUSERAUT');
// SenhaAutenticacao := TFuncoes.Criptografa(TFuncoes.ParametroValor(pFilial, 'WSSENHAAUT'), crDescriptografar);
//
// if pFilial.IsEmpty then
// begin
// LogWrite(Self.QualifiedClassName + '.Patch_Json');
// LogWrite('Filial não pode estar em branco!');
// Exit;
// end;
//
// if cUrl.IsEmpty then
// begin
// LogWrite(Self.QualifiedClassName + '.Patch_Json');
// LogWrite('Erro URL WebService Consulta TOTVS está em branco ' + 'WSZ80TOTVS' + '   Filial:' + pFilial);
// Exit;
// end;
//
// if (Trim(UserAutenticacao) = '') or (Trim(SenhaAutenticacao) = '') then
// begin
// LogWrite(Self.QualifiedClassName + '.Patch_Json');
// LogWrite('Erro Usuario autenticação WebService Consulta TOTVS está em branco');
// Exit;
// end;
//
// cAutorizacao := '';
//
// vApi := TAPIGeneric.New;
// vApi.PullRequest.Seturl(cUrl);
// vApi.PullRequest.setContentType('application/json;text/xml;charset=UTF-8');
//
// vApi.PullRequest.Setparams('filial', pFilial);
// vApi.PullRequest.Setparams('orcamentoSIATD', pOrcamentoSIATD);
//
// if pZ80_SIATDAlterar <> zsNulo then
// vApi.PullRequest.Setparams('statusSIATD', pZ80_SIATDAlterar.ToString);
//
// if pZ80_TOTVSlterar <> ztNulo then
// vApi.PullRequest.Setparams('statusTOTVS', pZ80_TOTVSlterar.ToString);
//
// vApi.PullRequest.SetBaseAuthenticator(UserAutenticacao, SenhaAutenticacao);
//
// cRetorno := vApi.Patch(Result);
//
// if vApi.StatusCode > 299 then
// begin
// LogWriteLinhaInicio;
// LogWrite(Self.QualifiedClassName + '.Patch_Json');
// LogWrite('Erro ao alterar no TOTVS: ' + vApi.StatusCode.ToString + ' - ' + vApi.StatusText);
// LogWriteLinhaFinal;
// Exit;
// end;
//
// if not Self.ValidaRetornoTotvs(cRetorno) then
// begin
// LogWriteLinhaInicio;
// LogWrite(Self.QualifiedClassName + '.Patch_Json');
// LogWrite('Erro ao alterar no TOTVS: ' + vApi.StatusCode.ToString + ' - ' + vApi.StatusText);
// LogWriteLinhaFinal;
// Exit;
// end;
//
// Result := True;
// except
// on E: Exception do
// begin
// LogWriteLinhaInicio;
// LogWrite(Self.QualifiedClassName + '.Patch_Json');
// LogWrite(E.Message);
// LogWriteLinhaFinal;
// end;
// end;
// finally
// end;
// end;

function TDaoControleIntegracaoZ80TOTVS.PegaStatusSIATD(pFilial, pNumeroOrcamentoSIATD: String; var pStatusSIATD: TEnum_Z80_SIATD): Boolean;
var
    oList: TObjectList<TOrcamentoControleIntegracao_Z80_TOTVS>;
    iDaoZ80: iDaoControleIntegracaoZ80TOTVS;
begin
    Result := False;
    oList := nil;
    pStatusSIATD := zsNulo;
    try
        try
            // Pega status do orçamento no Protheus
            iDaoZ80 := TDaoControleIntegracaoZ80TOTVS.New;
            if iDaoZ80.Get(oList, pFilial, pNumeroOrcamentoSIATD) = False then
                Exit;

            if oList <> nil then
                if oList.Items[0] <> nil then
                    pStatusSIATD := pStatusSIATD.ToEnum(oList.Items[0].statusSIATD.Trim);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.PegaStatusSIATD');
                LogWrite('Erro ao consultar status Z80_SIATD');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oList <> nil then
            begin
                FreeAndNil(oList);
            end;
        except
        end;
    end;
end;

function TDaoControleIntegracaoZ80TOTVS.PegaStatusTOTVS(pFilial: string; pNumeroOrcamentoSIATD: string; var pStatusTOTVS: TEnum_Z80_TOTVS): Boolean;
var
    oList: TObjectList<TOrcamentoControleIntegracao_Z80_TOTVS>;
    iDaoZ80: iDaoControleIntegracaoZ80TOTVS;
begin
    Result := False;
    oList := nil;
    pStatusTOTVS := ztNulo;
    try
        try
            // Pega status do orçamento no Protheus
            iDaoZ80 := TDaoControleIntegracaoZ80TOTVS.New;
            if iDaoZ80.Get(oList, pFilial, pNumeroOrcamentoSIATD) = False then
                Exit;

            if oList <> nil then
                if oList.Items[0] <> nil then
                    pStatusTOTVS := pStatusTOTVS.ToEnum(oList.Items[0].statusProtheus.Trim);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.PegaStatusTOTVS');
                LogWrite('Erro ao consultar status Z80_TOTVS');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oList <> nil then
            begin
                FreeAndNil(oList);
            end;
        except
        end;
    end;
end;

// function TDaoControleIntegracaoZ80TOTVS.PutSIATD_Json(pFilial: string; pOrcamentoSIATD: string; pStatusSIATDAlterar: TEnum_Z80_SIATD): Boolean;
// var
// iTotvsApi: iServicesApiTotvs<TOrcamentoControleIntegracao_Z80_TOTVS>;
// ParamsApi: TList;
// daoZ80: TDaoControleIntegracaoZ80TOTVS;
// oList: TObjectList<TOrcamentoControleIntegracao_Z80_TOTVS>;
// begin
// FJArray := nil;
// Result := False;
// daoZ80 := nil;
// oList := nil;
// try
// try
// // Pega status do orçamento no Protheus
// daoZ80 := TDaoControleIntegracaoZ80TOTVS.Create;
//
// if daoZ80.Get(oList, pFilial, pOrcamentoSIATD) = False then
// Exit;
//
// if oList = nil then
// begin
// Result := True;
// Exit;
// end;
//
// if oList.Items[0].temReserva.Trim = 'S' then
// begin
// LogWrite(Self.QualifiedClassName + '.PutSIATD_Json');
// LogWrite('Orçamento com reserva de estoque pelo TOTVS!');
// Exit;
// end;
//
// if (oList.Items[0].statusProtheus.Trim = 'RX') // RX - Enviado pelo siatd
// or (oList.Items[0].statusProtheus.Trim = 'RY') // RY - orcamento enviado para o totvs mas não finalizado
// or (oList.Items[0].statusProtheus.Trim = 'CO') // CO - Foi aberto no caixa mas por algum motivo a usuaria saiu
// or (oList.Items[0].statusProtheus.Trim = 'ER') // ER - Totvs não conseguiu importar.
// or (oList.Items[0].statusProtheus.Trim = 'DE') // DE - Deletado no Totvs, Enviado para o TOTVS e alterado no SIATD.
// or (oList.Items[0].statusProtheus.Trim = 'RE') // RE - Erro ao reservar estoque.
// then
// begin
// // GravaLogUsuario(pUsuarioDigitouSenha, pRotina, '', 'Consultar Status Z80 - Z80_TOTVS = ''' + oList.Items[0].statusProtheus.Trim + ''' ', '', pFilial, pNumeroOrcamento, 'ORC', '', 'A');
// ParamsApi := TList.Create;
// ParamsApi.Add(TAPiParams.Create('filial', pFilial));
// ParamsApi.Add(TAPiParams.Create('orcSZ3SIATD', pOrcamentoSIATD));
// ParamsApi.Add(TAPiParams.Create('statusSIATD', pStatusSIATDAlterar.ToString));
// // ParamsApi.Add(TAPiParams.Create('url', FCliente.GetUrl));
//
// iTotvsApi := TServicesApiTotvs<TOrcamentoControleIntegracao_Z80_TOTVS>.New;
//
// iTotvsApi.Put(ParamsApi, '', Result);
// if not Result then
// begin
// Exit;
// end;
// // iTotvsApi.ToJsonArray(FJArray);
//
// Result := True;
// end
// else
// begin
// // GravaLogUsuario(pUsuarioDigitouSenha, pRotina, '', 'Não Perimitido Alterar Status Z80 - Z80_TOTVS = ''' + oList.Items[0].statusProtheus.Trim + ''' ', '', pFilial, pNumeroOrcamento, 'ORC', '', 'A');
// LogWrite(Self.QualifiedClassName + '.PutSIATD_Json');
// LogWrite('Não Perimitido Alterar Status Z80 - Z80_TOTVS = ' + oList.Items[0].statusProtheus.Trim);
// end;
//
// except
// on E: Exception do
// begin
// LogWriteLinhaInicio;
// LogWrite(Self.QualifiedClassName + '.PutSIATD_Json');
// LogWrite(E.Message);
// LogWriteLinhaFinal;
// end;
// end;
// finally
// // if Result then
// // pStatusResposta := trOK;
//
// if ParamsApi <> nil then
// begin
// for var i := 0 to ParamsApi.Count - 1 do
// TAPiParams(ParamsApi.Items[i]).Destroy;
// FreeAndNil(ParamsApi);
// ParamsApi := nil;
// end;
//
// try
// if daoZ80 <> nil then
// FreeAndNil(daoZ80);
// except
// end;
//
// try
// if oList <> nil then
// begin
// FreeAndNil(oList);
// end;
// except
// end;
// end;
// end;

function TDaoControleIntegracaoZ80TOTVS.PutSIATD_Json_Sem_Regra(pFilial, pOrcamentoSIATD: String; pStatusSIATDAlterar: TEnum_Z80_SIATD): Boolean;
var
    iTotvsApi: iServicesApiTotvs<TOrcamentoControleIntegracao_Z80_TOTVS>;
    ParamsApi: TList;
    i: Integer;
begin
    FJArray := nil;
    Result := False;
    // pStatusResposta := trErroDeSolicitacao;
    try
        try
            ParamsApi := TList.Create;
            ParamsApi.Add(TAPiParams.Create('filial', pFilial));
            ParamsApi.Add(TAPiParams.Create('orcamentoSIATD', pOrcamentoSIATD));
            ParamsApi.Add(TAPiParams.Create('statusSIATD', pStatusSIATDAlterar.ToString));
            // ParamsApi.Add(TAPiParams.Create('url', FCliente.GetUrl));

            iTotvsApi := TServicesApiTotvs<TOrcamentoControleIntegracao_Z80_TOTVS>.New;

            iTotvsApi.Patch(ParamsApi, '', Result);
            if not Result then
            begin
                Exit;
            end;
            // iTotvsApi.ToEntity(FControleIntegracao);
            // iTotvsApi.ToJsonArray(FJArray);

            Result := True;

            TFuncoes.GravaLogUsuario(Self.QualifiedClassName + '.PutSIATD_Json_Sem_Regra' //
                , 'Alterar Status Z80 - Z80_SIATD = ''' + pStatusSIATDAlterar.ToString + ''' ' //
                , '' //
                , pFilial, pOrcamentoSIATD, 'ORC', '');
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.PutSIATD_Json_Sem_Regra');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        if ParamsApi <> nil then
        begin
            for i := 0 to ParamsApi.Count - 1 do
                TAPiParams(ParamsApi.Items[i]).Destroy;
            FreeAndNil(ParamsApi);
            ParamsApi := nil;
        end;
    end;
end;

// function TDaoControleIntegracaoZ80TOTVS.PutSIATD_XML(pFilial, pOrcamentoSIATD, pStatusSIATDAlterar, pUsuarioLogado: String): Boolean;
// begin
// Result := False;
// FJArray := nil;
// try
// try
// if TManutencoes.Z80Alterar_Z80_SIATD(nil, pStatusSIATDAlterar, pFilial, pOrcamentoSIATD, pUsuarioLogado, 'TDaoControleIntegracaoZ80TOTVS.PutSIATD_XML') = False then
// Exit;
//
// Result := True;
// except
// on E: Exception do
// begin
// pRespPadrao.AddMenErro('Erro ao alterar status Z80_SIATD - ' + Self.ClassName);
// pRespPadrao.AddMenErro(E.Message)
// end;
// end;
// finally
// end;
// end;

// function TDaoControleIntegracaoZ80TOTVS.PutSIATD_Xml_TESTE(pFilial, pOrcamentoSIATD, pStatusSIATDAlterar: String; var pMensagemErro: String): Boolean;
// var
// RESTClient: TRESTClient;
// RESTRequest: TRESTRequest;
// RESTResponse: TRESTResponse;
// HTTPBasicAuthenticator: THTTPBasicAuthenticator;
// cRet, cErro: WideString;
// cURL, cUsuarioAutenticacao, cSenhaAutenticacao, cServico: String;
// i, iLoop, iCopy: Integer;
// cResult: string;
// cValor: String;
// begin
// try
// try
// CoInitialize(nil);
// Result := False;
/// /            cParametros := '';
// cServico := FUtil.PegaParametro(pFilial, 'WS_Z80');
// // URL consulta generica WebService TOTVS
// cURL := FUtil.PegaParametro(pFilial, 'WSURLBASE') + //
// cServico;
// cUsuarioAutenticacao := FUtil.PegaParametro(pFilial, 'WSUSERAUT');
// cSenhaAutenticacao := FUtil.Criptografa(FUtil.PegaParametro(pFilial, 'WSSENHAAUT'), 'D');
//
// if Trim(cURL) = '' then
// raise Exception.Create('Erro URL WebService está em branco');
//
// if (Trim(cUsuarioAutenticacao) = '') or (Trim(cSenhaAutenticacao) = '') then
// raise Exception.Create('Erro Usuario autenticação WebService TOTVS está em branco');
//
// HTTPBasicAuthenticator := THTTPBasicAuthenticator.Create(cUsuarioAutenticacao, cSenhaAutenticacao);
// HTTPBasicAuthenticator.Username := cUsuarioAutenticacao;
// HTTPBasicAuthenticator.Password := cSenhaAutenticacao;
// HTTPBasicAuthenticator.Name := 'HTTPBasicAuthenticator';
//
// // Client
// RESTClient := TRESTClient.Create(cURL);
// RESTClient.Authenticator := HTTPBasicAuthenticator;
// RESTClient.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8, application/xml,';
// RESTClient.AcceptCharset := 'UTF-8, *;q=0.8';
// RESTClient.BaseURL := cURL; // 'http://192.168.240.48:8084/rest/INTTD_CONSULTAGENERICA';
// RESTClient.Name := 'RESTClient';
// // Params = <>
// RESTClient.HandleRedirects := True;
// RESTClient.RaiseExceptionOn500 := false;
//
// // Response
// RESTResponse := TRESTResponse.Create(RESTClient);
// RESTResponse.ContentType := 'application/xml';
// RESTResponse.Name := 'RESTResponse';
//
// RESTRequest := TRESTRequest.Create(RESTClient);
// RESTRequest.Client := RESTClient;
// RESTRequest.Response := RESTResponse;
// RESTRequest.HandleRedirects := True;
// RESTRequest.AutoCreateParams := True;
// RESTRequest.SynchronizedEvents := false;
// RESTRequest.Name := 'RESTRequest';
// RESTRequest.Method := rmPUT;
// RESTRequest.Timeout := 60000;
//
// RESTRequest.Params.Clear;
//
/// /            if Trim(pXmlAlterar) <> '' then
/// /            begin
/// /                RESTRequest.Params.Add;
/// /                RESTRequest.Params[0].Kind := pkREQUESTBODY;
/// /                RESTRequest.Params[0].Name := 'body';
/// /                RESTRequest.Params[0].Options := [poDoNotEncode];
/// /                RESTRequest.Params[0].ContentType := ctAPPLICATION_XML;
/// /
/// /                RESTRequest.AddBody(pXmlAlterar);
/// /            end;
//
// RESTRequest.Params.AddItem('Tenantid', TFuncoes.EmpresaCodigo + ',' + pFilial, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
//
// RESTRequest.Params.AddItem('pFilial', pFilial, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
// RESTRequest.Params.AddItem('pNumeroOrcamentoSIATD', pOrcamentoSIATD, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
// RESTRequest.Params.AddItem('pStatusSIATD', pStatusSIATDAlterar, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
//
// // Adiciona os Parametros
/// /            if pParamatro <> nil then
/// /            begin
/// /                for Paran in pParamatro.ParametroLista do
/// /                begin
/// /                    // if pXmlAlterar <> '' then
/// /                    // RESTRequest.Params.AddItem(Paran.Parametro, Paran.Valor, pkGETorPOST)
/// /                    // else
/// /                    RESTRequest.Params.AddItem(Paran.Parametro, Paran.Valor, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
/// /
/// /                    cParametros := cParametros + 'Parametro: ' + Paran.Parametro + ' - Valor: ' + Paran.Valor + TFuncoes.EnterSimples;
/// /                end;
/// /            end;
// // RESTRequest.Params.AddItem('cLIN', '100');
//
// RESTRequest.Execute;
//
// cResult := RESTResponse.Content;
//
// cRet := cResult;
//
// cErro := 'errorCode';
//
// if Pos(cErro, cRet) > 0 then
// begin
// if pMensagemErro.Trim <> '' then
// pMensagemErro := pMensagemErro + FUtil.Enter();
//
// pMensagemErro := pMensagemErro + cRet;
// Exit;
// end;
//
// cErro := '<Alterar>';
// if Pos(cErro, cRet) > 0 then
// begin
// if TUtilsBackEnd.New.XMLPegaValor(cResult, 'Alterar', 'Status', cValor) = False then
// Exit;
//
// if UpperCase(cValor) <> 'OK' then
// begin
// if pMensagemErro.Trim <> '' then
// pMensagemErro := pMensagemErro + FUtil.Enter();
//
// pMensagemErro := pMensagemErro + cRet;
// Exit;
// end;
// end
// else
// begin
// if TUtilsBackEnd.New.XMLPegaValor(cResult, 'Consulta', 'Status', cValor) = False then
// Exit;
//
// if UpperCase(cValor) <> 'OK' then
// begin
// if pMensagemErro.Trim <> '' then
// pMensagemErro := pMensagemErro + FUtil.Enter();
//
// pMensagemErro := pMensagemErro + cRet;
// Exit;
// end;
// end;
//
// Result := True;
//
// except
// on E: Exception do
// begin
// if pMensagemErro.Trim <> '' then
// pMensagemErro := pMensagemErro + FUtil.Enter();
//
// pMensagemErro := pMensagemErro + E.Message;
// end;
// end;
// finally
// try
// CoUninitialize;
// except on E: Exception do
// end;
//
// if HTTPBasicAuthenticator <> nil then
// HTTPBasicAuthenticator.Destroy;
//
// if RESTRequest <> nil then
// RESTRequest.Destroy;
//
// if RESTResponse <> nil then
// RESTResponse.Destroy;
//
// if RESTClient <> nil then
// RESTClient.Destroy;
// end;
// end;

function TDaoControleIntegracaoZ80TOTVS.PutTOTVS_Json(pFilial: string; pOrcamentoSIATD: string; pStatusTOTVSlterar: TEnum_Z80_TOTVS): Boolean;
var
    cUrl, UserAutenticacao, SenhaAutenticacao: String;
    vApi: iAPIGeneric;
    cRetorno: UTF8String;
    cAutorizacao: String;
begin
    Result := False;
    try
        try
            cUrl := TFuncoes.ParametroValor(pFilial, 'WSZ80TOTVS');

            UserAutenticacao := TFuncoes.ParametroValor(pFilial, 'WSUSERAUT');
            SenhaAutenticacao := TFuncoes.Criptografa(TFuncoes.ParametroValor(pFilial, 'WSSENHAAUT'), crDescriptografar);

            if pFilial.IsEmpty then
                raise Exception.Create('Filial não pode estar em branco!');

            if cUrl.IsEmpty then
                raise Exception.Create('Erro URL WebService Consulta TOTVS está em branco ' + 'WSZ80TOTVS' + '   Filial:' + pFilial);

            if (Trim(UserAutenticacao) = '') or (Trim(SenhaAutenticacao) = '') then
                raise Exception.Create('Erro Usuario autenticação WebService Consulta TOTVS está em branco');

            cAutorizacao := '';

            // if pAutorizacao <> nil then
            // cAutorizacao := pAutorizacao.Format();

            // cAutorizacao := '{';
            //
            // cAutorizacao := cAutorizacao + '"Crediario":{';
            // cAutorizacao := cAutorizacao + '"Autorizacao": "'+cAutorizacaoCrediario+'",';
            // cAutorizacao := cAutorizacao + '"CodigoLoja": "'+cCodigoLojaCetelem+'",';
            // cAutorizacao := cAutorizacao + '"CodigoCadeia": "'+cCodigoCadeia+'"';
            // cAutorizacao := cAutorizacao + '},';
            //
            // cAutorizacao := cAutorizacao + '"Rotativo":{';
            // cAutorizacao := cAutorizacao + '"Autorizacao": "'+cAutorizacaoRotativo+'",';
            // cAutorizacao := cAutorizacao + '"CodigoLoja": "'+cCodigoLojaCetelem+'",';
            // cAutorizacao := cAutorizacao + '"CodigoCadeia": "'+cCodigoCadeia+'"';
            // cAutorizacao := cAutorizacao + '}';
            //
            // cAutorizacao := cAutorizacao + '}';

            // SZ9->Z9_AUTORIZ := cCodAutoriz
            // SZ9->Z9_INSTITU := cCodLoja
            // SZ9->Z9_NSUTD := cCodCadeia

            vApi := TAPIGeneric.New;
            vApi.PullRequest.Seturl(cUrl);
            vApi.PullRequest.setContentType('application/json;text/xml;charset=UTF-8');
            vApi.PullRequest.Setparams('Tenantid', TFuncoes.EmpresaCodigo + ',' + pFilial);
            vApi.PullRequest.Setparams('pFilial', pFilial);
            vApi.PullRequest.Setparams('pNumeroOrcamentoSIATD', pOrcamentoSIATD);
            vApi.PullRequest.Setparams('pStatusTOTVS', pStatusTOTVSlterar.ToString);
            vApi.PullRequest.Setparams('pStatusSL1', 'CTFAT');
            vApi.PullRequest.Setparams('pCetelem', cAutorizacao);
            vApi.PullRequest.SetBaseAuthenticator(UserAutenticacao, SenhaAutenticacao);

            cRetorno := vApi.Put(Result);

            if vApi.StatusCode > 299 then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.PutTOTVS_Json');
                LogWrite('Erro ao alterar no TOTVS: ' + vApi.StatusCode.ToString + ' - ' + vApi.StatusText);
                LogWriteLinhaFinal;
                Exit;
            end;

            if not Self.ValidaRetornoTotvs(cRetorno) then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.PutTOTVS_Json');
                LogWrite('Erro ao alterar no TOTVS: ' + vApi.StatusCode.ToString + ' - ' + vApi.StatusText);
                LogWriteLinhaFinal;
                Exit;
            end;

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.PutTOTVS_Json');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

// function TDaoControleIntegracaoZ80TOTVS.PutTOTVS_Xml_TESTE(pFilial, pOrcamentoSIATD, pStatusTOTVSlterar: String; var pMensagemErro: String): Boolean;
// var
// RESTClient: TRESTClient;
// RESTRequest: TRESTRequest;
// RESTResponse: TRESTResponse;
// HTTPBasicAuthenticator: THTTPBasicAuthenticator;
// cRet, cErro: WideString;
// cURL, cUsuarioAutenticacao, cSenhaAutenticacao, cServico: String;
// i, iLoop, iCopy: Integer;
// cResult: string;
// cValor: String;
/// /    Paran: TWSParametro;
/// /    cParametros: WideString;
// begin
// try
// try
// CoInitialize(nil);
// Result := False;
/// /            cParametros := '';
// cServico := FUtil.ParametroValor(pFilial, 'WSZ80TOTVS');
// // URL consulta generica WebService TOTVS
// cURL := FUtil.ParametroValor(pFilial, 'WSURLBASE') + //
// cServico;
// cUsuarioAutenticacao := FUtil.ParametroValor(pFilial, 'WSUSERAUT');
// cSenhaAutenticacao := FUtil.Criptografa(FUtil.ParametroValor(pFilial, 'WSSENHAAUT'), 'D');
//
// if Trim(cURL) = '' then
// raise Exception.Create('Erro URL WebService está em branco');
//
// if (Trim(cUsuarioAutenticacao) = '') or (Trim(cSenhaAutenticacao) = '') then
// raise Exception.Create('Erro Usuario autenticação WebService TOTVS está em branco');
//
// HTTPBasicAuthenticator := THTTPBasicAuthenticator.Create(cUsuarioAutenticacao, cSenhaAutenticacao);
// HTTPBasicAuthenticator.Username := cUsuarioAutenticacao;
// HTTPBasicAuthenticator.Password := cSenhaAutenticacao;
// HTTPBasicAuthenticator.Name := 'HTTPBasicAuthenticator';
//
// // Client
// RESTClient := TRESTClient.Create(cURL);
// RESTClient.Authenticator := HTTPBasicAuthenticator;
// RESTClient.Accept := 'application/json, text/plain; q=0.9, text/html;q=0.8, application/xml,';
// RESTClient.AcceptCharset := 'UTF-8, *;q=0.8';
// RESTClient.BaseURL := cURL; // 'http://192.168.240.48:8084/rest/INTTD_CONSULTAGENERICA';
// RESTClient.Name := 'RESTClient';
// // Params = <>
// RESTClient.HandleRedirects := True;
// RESTClient.RaiseExceptionOn500 := false;
//
// // Response
// RESTResponse := TRESTResponse.Create(RESTClient);
// RESTResponse.ContentType := 'application/xml';
// RESTResponse.Name := 'RESTResponse';
//
// RESTRequest := TRESTRequest.Create(RESTClient);
// RESTRequest.Client := RESTClient;
// RESTRequest.Response := RESTResponse;
// RESTRequest.HandleRedirects := True;
// RESTRequest.AutoCreateParams := True;
// RESTRequest.SynchronizedEvents := false;
// RESTRequest.Name := 'RESTRequest';
// RESTRequest.Method := rmPUT;
// RESTRequest.Timeout := 60000;
//
// RESTRequest.Params.Clear;
//
/// /            if Trim(pXmlAlterar) <> '' then
/// /            begin
/// /                RESTRequest.Params.Add;
/// /                RESTRequest.Params[0].Kind := pkREQUESTBODY;
/// /                RESTRequest.Params[0].Name := 'body';
/// /                RESTRequest.Params[0].Options := [poDoNotEncode];
/// /                RESTRequest.Params[0].ContentType := ctAPPLICATION_XML;
/// /
/// /                RESTRequest.AddBody(pXmlAlterar);
/// /            end;
//
// RESTRequest.Params.AddItem('Tenantid', TFuncoes.EmpresaCodigo + ',' + pFilial, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
//
// RESTRequest.Params.AddItem('pFilial', pFilial, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
// RESTRequest.Params.AddItem('pNumeroOrcamentoSIATD', pOrcamentoSIATD, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
// RESTRequest.Params.AddItem('pStatusTOTVS', pStatusTOTVSlterar, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
// RESTRequest.Params.AddItem('pStatusSL1', 'CTFAT', pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
// RESTRequest.Params.AddItem('pCetelem', '', pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
/// /            cParametros := cParametros + 'Parametro: ' + Paran.Parametro + ' - Valor: ' + Paran.Valor + TFuncoes.EnterSimples;
//
// // Adiciona os Parametros
/// /            if pParamatro <> nil then
/// /            begin
/// /                for Paran in pParamatro.ParametroLista do
/// /                begin
/// /                    // if pXmlAlterar <> '' then
/// /                    // RESTRequest.Params.AddItem(Paran.Parametro, Paran.Valor, pkGETorPOST)
/// /                    // else
/// /                    RESTRequest.Params.AddItem(Paran.Parametro, Paran.Valor, pkHTTPHEADER, [poDoNotEncode], ctAPPLICATION_XML);
/// /
/// /                    cParametros := cParametros + 'Parametro: ' + Paran.Parametro + ' - Valor: ' + Paran.Valor + TFuncoes.EnterSimples;
/// /                end;
/// /            end;
// // RESTRequest.Params.AddItem('cLIN', '100');
//
// RESTRequest.Execute;
//
// cResult := RESTResponse.Content;
//
// cRet := cResult;
//
// cErro := 'errorCode';
//
// if Pos(cErro, cRet) > 0 then
// begin
// if pMensagemErro.Trim <> '' then
// pMensagemErro := pMensagemErro + FUtil.Enter();
//
// pMensagemErro := pMensagemErro + cRet;
// Exit;
// end;
//
// cErro := '<Alterar>';
// if Pos(cErro, cRet) > 0 then
// begin
// if TUtilsBackEnd.New.XMLPegaValor(cResult, 'Alterar', 'Status', cValor) = False then
// Exit;
//
// if UpperCase(cValor) <> 'OK' then
// begin
// if pMensagemErro.Trim <> '' then
// pMensagemErro := pMensagemErro + FUtil.Enter();
//
// pMensagemErro := pMensagemErro + cRet;
// Exit;
// end;
// end
// else
// begin
// if TUtilsBackEnd.New.XMLPegaValor(cResult, 'Alterar', 'Status', cValor) = False then
// Exit;
//
// if UpperCase(cValor) <> 'OK' then
// begin
// if pMensagemErro.Trim <> '' then
// pMensagemErro := pMensagemErro + FUtil.Enter();
//
// pMensagemErro := pMensagemErro + cRet;
// Exit;
// end;
// end;
//
// Result := True;
//
// except
// on E: Exception do
// begin
// if pMensagemErro.Trim <> '' then
// pMensagemErro := pMensagemErro + FUtil.Enter();
//
// pMensagemErro := pMensagemErro + E.Message;
// end;
// end;
// finally
// try
// CoUninitialize;
// except on E: Exception do
// end;
//
// if HTTPBasicAuthenticator <> nil then
// HTTPBasicAuthenticator.Destroy;
//
// if RESTRequest <> nil then
// RESTRequest.Destroy;
//
// if RESTResponse <> nil then
// RESTResponse.Destroy;
//
// if RESTClient <> nil then
// RESTClient.Destroy;
// end;
// end;

// function TDaoControleIntegracaoZ80TOTVS.PutTOTVS_Xml(pFilial, pOrcamentoSIATD, pStatusTOTVSlterar, pUsuarioLogado: String): Boolean;
// var
// cMenErro: String;
// begin
// Result := False;
// FJArray := nil;
// try
// try
// if TManutencoes.Z80Alterar_Z80_TOTVS(nil, pStatusTOTVSlterar, pFilial, pOrcamentoSIATD, pUsuarioLogado, 'TDaoControleIntegracaoZ80TOTVS.PutTOTVS_Xml', False, cMenErro) = False then
// begin
// pRespPadrao.AddMenErro(cMenErro);
// Exit;
// end;
//
// Result := True;
// except
// on E: Exception do
// begin
// pRespPadrao.AddMenErro('Erro ao alterar status Z80_SIATD - ' + Self.ClassName);
// pRespPadrao.AddMenErro(E.Message)
// end;
// end;
// finally
// end;
// end;

function TDaoControleIntegracaoZ80TOTVS.ValidaRetornoTotvs(pRetorno: UTF8String): Boolean;
var
    cErro: String;
    cErro2: String;
begin
    Result := False;
    try
        try
            cErro := 'errorCode';
            cErro2 := 'HTTPREST- Error report';

            if (Pos(cErro, UTF8ToString(pRetorno)) > 0) or (Pos(cErro2, UTF8ToString(pRetorno)) > 0) then
                Exit;

            cErro := '<Alterar>';
            if Trim(UTF8ToString(pRetorno)) <> '' then
            begin
                if Pos(cErro, UTF8ToString(pRetorno)) > 0 then
                    Lib.XmlToJson.XMLPegaValor(UTF8ToString(pRetorno), 'Alterar', 'Status', cErro)
                else
                    Lib.XmlToJson.XMLPegaValor(UTF8ToString(pRetorno), 'Consulta', 'Status', cErro);
            end;

            if UpperCase(cErro) <> 'OK' then
                Exit;

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.ValidaRetornoTotvs');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

end.
