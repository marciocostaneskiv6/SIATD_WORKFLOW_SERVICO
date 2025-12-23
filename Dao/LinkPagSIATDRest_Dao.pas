unit LinkPagSIATDRest_Dao;

interface

uses
    System.Generics.Collections,
    REST.Types,
    System.JSON,
    REST.JSON,
    System.SysUtils;

type
    iLinkPagSIATDRest_Dao = interface
        ['{712DD4B9-E91E-4FF1-8BF8-0D6213381538}']
        function consultar(pFilialOrcamento, pNumeroOrcamento: String): Boolean;
        function cancelar(pFilialOrcamento, pNumeroOrcamento: String): Boolean;
    end;

    TLinkPagSIATDRest_Dao = class(TInterfacedObject, iLinkPagSIATDRest_Dao)
        private
        public
            constructor Create;
            destructor Destroy; override;

            class function New: iLinkPagSIATDRest_Dao;

            function consultar(pFilialOrcamento, pNumeroOrcamento: String): Boolean;
            function cancelar(pFilialOrcamento, pNumeroOrcamento: String): Boolean;
    end;

implementation

uses
    clsFuncoes,
    Util_Json,
    Datasnap.DBClient,
    System.StrUtils,
    ApiGeneric, dmSistema, Entity.LinkPagDados_SIATD_ZMF, uCore;

{ TLinkPagSIATDRest_Dao }

function TLinkPagSIATDRest_Dao.cancelar(pFilialOrcamento,
  pNumeroOrcamento: String): Boolean;
var
    cResposta: String;
    FJsonArray: TJSONArray;
    cCabMen: string;
    oResposta: TArray<TLinkPag_DadosZMF>;
    iApi: iApiNodeGeneric;
    cApi_URL: string;
begin
    Result := False;
    FJsonArray := nil;
    cCabMen := 'Erro ao cancelar Link de pagamento: Filial: ' + pFilialOrcamento + ' - Orçamento: ' + pNumeroOrcamento + ': ';

    oResposta := nil;
    try
        try
            iApi := TApiNodeGeneric.New;

            cApi_URL := TFuncoes.ParametroValor(pFilialOrcamento, 'APISIATDLINKPAG', '');

            if cApi_URL.Trim.IsEmpty then
            begin
                LogWrite(cCabMen + ' URl não encontrada.');
                Exit;
            end;

            cApi_URL := cApi_URL + '/Cancelar';

            iApi.PullRequest.Seturl(cApi_URL);

            iApi.PullRequest.Setparams('filialOrcamento', pFilialOrcamento, pkGETorPOST);
            iApi.PullRequest.Setparams('orcamentoNumero', pNumeroOrcamento, pkGETorPOST);

            if not iApi.ConsumirApi(rmGET, cResposta, pFilialOrcamento, dmSistemas.NomeSistema, False, False) then
            begin
                Exit;
            end;

            if iApi.GetStatusCode >= 400 then
            begin
                LogWrite(cCabMen);

                if iApi.GetMensagemResposta.Trim.IsEmpty = False then
                    LogWrite(iApi.GetMensagemResposta);

                if iApi.GetMensagemResposta.Trim.IsEmpty = False then
                    LogWrite(iApi.GetMensagemResposta);

                LogWrite(iApi.GetStatusCodeString);
                LogWrite(cResposta);
                Exit;
            end;

            cResposta := cResposta.Replace(#$D, EmptyStr).Replace(#$A, EmptyStr).Replace(#9, EmptyStr);

            if iApi.GetStatusText.Trim.IsEmpty = False then
                LogWrite(iApi.GetStatusText);

            if iApi.GetMensagemResposta.Trim.IsEmpty = False then
                LogWrite(iApi.GetMensagemResposta);

            if iApi.GetMensagemResposta.Trim.IsEmpty = False then
                LogWrite(iApi.GetMensagemResposta);

            if cResposta = EmptyStr then
            begin
                Result := False;
                LogWrite(cCabMen);
                LogWrite('Status: ERRO_VALIDACAO');
                LogWrite('Mensagem: ' + 'Não foi possível obter RESPOSTA');
                LogWrite(cResposta);
                Exit;
            end;

            FJsonArray := TJSONObject.ParseJSONValue(cResposta) as TJSONArray;
            oResposta := TJsonHelper.JsonArrayStringToArray<TLinkPag_DadosZMF>(cResposta);

            Result := True;
        except
            on E: Exception do
            begin
                LogWrite(cCabMen);
                LogWrite(E.Message);
            end;
        end;
    finally
        try
            if FJsonArray <> nil then
                FreeAndNil(FJsonArray);
        except
        end;

        try
            if oResposta <> nil then
            begin
                for var i := 0 to High(oResposta) do
                    FreeAndNil(oResposta[i]);

                oResposta := nil;
            end;
        except
        end;
    end;
end;

function TLinkPagSIATDRest_Dao.consultar(pFilialOrcamento, pNumeroOrcamento: String): Boolean;
var
    cResposta: String;
    FJsonArray: TJSONArray;
    cCabMen: string;
    oResposta: TArray<TLinkPag_DadosZMF>;
    iApi: iApiNodeGeneric;
    cApi_URL: string;
begin
    Result := False;
    FJsonArray := nil;
    cCabMen := 'Erro ao consultar Link de pagamento: Filial: ' + pFilialOrcamento + ' - Orçamento: ' + pNumeroOrcamento + ': ';

    oResposta := nil;
    try
        try
            iApi := TApiNodeGeneric.New;

            cApi_URL := TFuncoes.ParametroValor(pFilialOrcamento, 'APISIATDLINKPAG', '');

            if cApi_URL.Trim.IsEmpty then
            begin
                LogWrite(cCabMen + ' URl não encontrada.');
                Exit;
            end;

            cApi_URL := cApi_URL + '/Consultar';

            iApi.PullRequest.Seturl(cApi_URL);

            iApi.PullRequest.Setparams('filialOrcamento', pFilialOrcamento, pkGETorPOST);
            iApi.PullRequest.Setparams('orcamentoNumero', pNumeroOrcamento, pkGETorPOST);

            if not iApi.ConsumirApi(rmGET, cResposta, pFilialOrcamento, dmSistemas.NomeSistema, False, False) then
            begin
                Exit;
            end;

            if iApi.GetStatusCode >= 400 then
            begin
                LogWrite(cCabMen);

                if iApi.GetMensagemResposta.Trim.IsEmpty = False then
                    LogWrite(iApi.GetMensagemResposta);

                if iApi.GetMensagemResposta.Trim.IsEmpty = False then
                    LogWrite(iApi.GetMensagemResposta);

                LogWrite(iApi.GetStatusCodeString);
                LogWrite(cResposta);
                Exit;
            end;

            cResposta := cResposta.Replace(#$D, EmptyStr).Replace(#$A, EmptyStr).Replace(#9, EmptyStr);

            if iApi.GetStatusText.Trim.IsEmpty = False then
                LogWrite(iApi.GetStatusText);

            if iApi.GetMensagemResposta.Trim.IsEmpty = False then
                LogWrite(iApi.GetMensagemResposta);

            if iApi.GetMensagemResposta.Trim.IsEmpty = False then
                LogWrite(iApi.GetMensagemResposta);

            if cResposta = EmptyStr then
            begin
                Result := False;
                LogWrite(cCabMen);
                LogWrite('Status: ERRO_VALIDACAO');
                LogWrite('Mensagem: ' + 'Não foi possível obter RESPOSTA');
                LogWrite(cResposta);
                Exit;
            end;

            FJsonArray := TJSONObject.ParseJSONValue(cResposta) as TJSONArray;
            oResposta := TJsonHelper.JsonArrayStringToArray<TLinkPag_DadosZMF>(cResposta);

            Result := True;
        except
            on E: Exception do
            begin
                LogWrite(cCabMen);
                LogWrite(E.Message);
            end;
        end;
    finally
        try
            if FJsonArray <> nil then
                FreeAndNil(FJsonArray);
        except
        end;

        try
            if oResposta <> nil then
            begin
                for var i := 0 to High(oResposta) do
                    FreeAndNil(oResposta[i]);

                oResposta := nil;
            end;
        except
            on E: Exception do
        end;
    end;
end;

constructor TLinkPagSIATDRest_Dao.Create;
begin
end;

destructor TLinkPagSIATDRest_Dao.Destroy;
begin

    inherited;
end;

class function TLinkPagSIATDRest_Dao.New: iLinkPagSIATDRest_Dao;
begin
    Result := Self.Create;
end;

end.
