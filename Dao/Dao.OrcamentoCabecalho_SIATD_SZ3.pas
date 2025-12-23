unit Dao.OrcamentoCabecalho_SIATD_SZ3;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.OrcamentoCabecalho_SIATD_SZ3,
    System.JSON,
    clsFuncoes, clsEnumeradores, Dao.Orcamento_ControleIntegracao_TOTVS_Z80;

type
    iDaoOrcamentoCabecalho_SIATD_SZ3 = interface
        ['{850A708F-414D-4679-B0F1-85B2F2DA6527}']
        function Get(var pLista: TObjectList<TOrcamentoCabecalhoSZ3>; pFilial, pNumero, pDataEmissao: String; pValidaDelet: Boolean = True; pOrcLib: TDArrayString = nil;
            pOrderBy: TDArrayString = nil; pWhere: String = ''): Boolean;

        function Post(pEntity: TOrcamentoCabecalhoSZ3; var pId: Integer): Boolean; overload;
        // function Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean; overload;

        function Put(pEntity: TOrcamentoCabecalhoSZ3; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;

        function OrcamentoDadosZ80_SL1_Faturado(pFilial, pNumeroOrcamentoSIATD: string): Boolean;

        function OrcamentoAlterarStatus(pFilial, pNumeroOrcamento: String; pTipoStatus: TEnum_Z3_ORCLIB; pStatusOrcamentoBloquearDesbloquear: TStatusOrcamentoBloquearDesbloquear): Boolean;
    end;

    TDaoOrcamentoCabecalho_SIATD_SZ3 = class(TInterfacedObject, iDaoOrcamentoCabecalho_SIATD_SZ3)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoOrcamentoCabecalho_SIATD_SZ3;

            function Get(var pLista: TObjectList<TOrcamentoCabecalhoSZ3>; pFilial, pNumero, pDataEmissao: String; pValidaDelet: Boolean = True; pOrcLib: TDArrayString = nil;
                pOrderBy: TDArrayString = nil; pWhere: String = ''): Boolean;

            function Post(pEntity: TOrcamentoCabecalhoSZ3; var pId: Integer): Boolean; overload;
            // function Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean; overload;

            function Put(pEntity: TOrcamentoCabecalhoSZ3; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;

            function OrcamentoDadosZ80_SL1_Faturado(pFilial, pNumeroOrcamentoSIATD: string): Boolean;

            function OrcamentoAlterarStatus(pFilial, pNumeroOrcamento: String; pTipoStatus: TEnum_Z3_ORCLIB; pStatusOrcamentoBloquearDesbloquear: TStatusOrcamentoBloquearDesbloquear): Boolean;
    end;

implementation

{ TDaoOrcamentoCabecalho_SIATD_SZ3 }

uses SIATD.Controller, Entity.OrcamentoControleIntegracao_TOTVS_Z80,
    SimpleRTTI, Dao.EmpresaFilial_SIATDEMPRESA, uServico, uCore;

constructor TDaoOrcamentoCabecalho_SIATD_SZ3.Create;
begin

end;

destructor TDaoOrcamentoCabecalho_SIATD_SZ3.Destroy;
begin

    inherited;
end;

function TDaoOrcamentoCabecalho_SIATD_SZ3.Get(var pLista: TObjectList<TOrcamentoCabecalhoSZ3>; pFilial, pNumero, pDataEmissao: String; pValidaDelet: Boolean = True;
    pOrcLib: TDArrayString = nil; pOrderBy: TDArrayString = nil; pWhere: String = ''): Boolean;
var
    iDao: iControllerEntity<TOrcamentoCabecalhoSZ3>;
    cOrclib: string;
    cOrderBy: String;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.OrcamentoCabecalhoSZ3;

            if pFilial.Trim <> '' then
                iDao.This.Dao.SQL.Where('Z3_FILIAL = ' + QuotedStr(pFilial))
            else
                iDao.This.Dao.SQL.Where('Z3_FILIAL in (' + TDaoEmpresaFilial_SIATD.New.GetFiliais(dmSistemas.FConfig.EmpresaStartCodigo) + ')');

            if pOrcLib <> nil then
            begin
                cOrclib := '';
                for var i := 0 to High(pOrcLib) do
                begin
                    if cOrclib = '' then
                        cOrclib := QuotedStr(pOrcLib[i])
                    else
                        cOrclib := cOrclib + ',' + QuotedStr(pOrcLib[i]);
                end;

                if cOrclib <> '' then
                    iDao.This.Dao.SQL.Where(' AND Z3_ORCLIB IN (' + cOrclib + ')');
            end;

            if pNumero <> '' then
                iDao.This.Dao.SQL.Where(' AND Z3_NUM = ' + QuotedStr(pNumero));

            if pDataEmissao <> '' then
                iDao.This.Dao.SQL.Where(' AND Z3_EMISSAO = ' + QuotedStr(pDataEmissao));

//            if pZ3_SITUA.Trim.IsEmpty = False then
//                iDao.This.Dao.SQL.Where(' AND Z3_SITUA <> ' + QuotedStr(pZ3_SITUA));

            if pValidaDelet then
                iDao.This.Dao.SQL.Where(' AND D_E_L_E_T_ = ' + QuotedStr(''));

            if pWhere.Trim.IsEmpty = False then
                iDao.This.Dao.SQL.Where(pWhere);

            if pOrderBy <> nil then
            begin
                cOrderBy := '';
                for var i := 0 to High(pOrderBy) do
                begin
                    if cOrderBy = '' then
                        cOrderBy := pOrderBy[i]
                    else
                        cOrderBy := cOrderBy + ',' + pOrderBy[i];
                end;

                if cOrderBy <> '' then
                    iDao.This.Dao.SQL.OrderBy(cOrderBy);
            end
            else
            begin
                iDao.This.Dao.SQL.OrderBy(iDao.This.Dao.SQL.OrderByTable);
            end;

            iDao.This.Find(pLista);

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + ' - Erro ao consutlar');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

class function TDaoOrcamentoCabecalho_SIATD_SZ3.New: iDaoOrcamentoCabecalho_SIATD_SZ3;
begin
    Result := Self.Create;
end;

function TDaoOrcamentoCabecalho_SIATD_SZ3.OrcamentoAlterarStatus(pFilial, pNumeroOrcamento: String; pTipoStatus: TEnum_Z3_ORCLIB;
    pStatusOrcamentoBloquearDesbloquear: TStatusOrcamentoBloquearDesbloquear): Boolean;
var
    cStatusNovo_Z3_ORCLIB: String;
    oSZ3List: TObjectList<TOrcamentoCabecalhoSZ3>;
    DictionaryFields: TDictionary<String, Variant>;
    oListaCamposNaoAlterados: TList<string>;
    Key: String;
begin
    Result := False;
    oSZ3List := Nil;
    oListaCamposNaoAlterados := nil;
    DictionaryFields := nil;
    try
        try
            cStatusNovo_Z3_ORCLIB := TEnumeradorFuncoes.Converter_TStatusOrcamento_String(pTipoStatus);

            if cStatusNovo_Z3_ORCLIB <> '' then
            begin
                if TDaoOrcamentoCabecalho_SIATD_SZ3.New.Get(oSZ3List, pFilial, pNumeroOrcamento, '', True, nil, nil) = False then
                    Exit;

                if (oSZ3List = nil) or (oSZ3List.Items[0] = nil) then
                begin
                    LogWriteLinhaInicio;
                    LogWrite(Self.QualifiedClassName + '.OrcamentoAlterarStatus');
                    LogWrite('Erro ao consultar orcamento ou não existe');
                    LogWrite(' ---> Filial: ' + pFilial + ' - Numero: ' + pNumeroOrcamento);
                    LogWriteLinhaFinal;
                end;

                if (oSZ3List.Items[0].Z3_ORCLIB.Trim = 'FAT') or ((oSZ3List.Items[0].Z3_ORCLIB.Trim = 'FATCT') and (cStatusNovo_Z3_ORCLIB <> 'CTFAT')) or (oSZ3List.Items[0].Z3_ORCLIB.Trim = 'CTFAT')
                then
                    raise Exception.Create('Não é permitido alterar este orçamento ' + pFilial + ' - ' + pNumeroOrcamento + ', status: ' + oSZ3List.Items[0].Z3_ORCLIB.Trim);

                if cStatusNovo_Z3_ORCLIB = '1-ENV' then
                    if oSZ3List.Items[0].Z3_ORCLIB.Trim = '1-ENV' then
                        raise Exception.Create('Orçamento já enviado!');

                if cStatusNovo_Z3_ORCLIB = '2-ORC' then
                    if oSZ3List.Items[0].Z3_ORCLIB.Trim = 'FAT' then
                        raise Exception.Create('Orçamento já faturado!');

                // Campo para não serem alterados
                DictionaryFields := TDictionary<String, Variant>.Create;
                TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(oSZ3List.Items[0]).DictionaryFields(DictionaryFields);

                if DictionaryFields.Count > 0 then
                begin
                    oListaCamposNaoAlterados := TList<string>.Create;
                    for Key in DictionaryFields.Keys do
                    begin
                        if (Key.Trim <> 'Z3_ORCLIB') and (Key.Trim <> 'Z3_SITUA') and (Key.Trim <> 'Z3_ORCLBA') then
                        begin
                            oListaCamposNaoAlterados.Add(Key);
                        end;

                        if pStatusOrcamentoBloquearDesbloquear = sobBloquearOrcamento then
                        begin
                            if (Key.Trim <> 'Z3_USERBLQ') and (Key.Trim <> 'Z3_USERTOV') and (Key.Trim <> 'Z3_DATABLQ') then
                            begin
                                oListaCamposNaoAlterados.Add(Key);
                            end;
                        end;

                        if pStatusOrcamentoBloquearDesbloquear = sobDesbloquearOrcamento then
                        begin
                            if (Key.Trim <> 'Z3_USERBLQ') and (Key.Trim <> 'Z3_USERTOV') and (Key.Trim <> 'Z3_DATABLQ') then
                            begin
                                oListaCamposNaoAlterados.Add(Key);
                            end;
                        end;
                    end;
                end;

                oSZ3List.Items[0].Z3_ORCLIB := cStatusNovo_Z3_ORCLIB;
                oSZ3List.Items[0].Z3_SITUA := '';
                oSZ3List.Items[0].Z3_ORCLBA := oSZ3List.Items[0].Z3_ORCLIB;

                if pStatusOrcamentoBloquearDesbloquear = sobBloquearOrcamento then
                begin
                    oSZ3List.Items[0].Z3_USERBLQ := dmSistemas.UsuarioLogado;
                    oSZ3List.Items[0].Z3_USERTOV := dmSistemas.UsuarioLogado;
                    oSZ3List.Items[0].Z3_DATABLQ := TFuncoes.DataAtual(True);
                end;

                if pStatusOrcamentoBloquearDesbloquear = sobDesbloquearOrcamento then
                begin
                    oSZ3List.Items[0].Z3_USERBLQ := '';
                    oSZ3List.Items[0].Z3_USERTOV := '';
                    oSZ3List.Items[0].Z3_DATABLQ := '';
                end;

                if TDaoOrcamentoCabecalho_SIATD_SZ3.New.Put(oSZ3List.Items[0], oListaCamposNaoAlterados) = False then
                    raise Exception.Create('Erro ao Alterar cadastro!');

                Result := True;

                TFuncoes.GravaLogUsuario(Self.QualifiedClassName + '.OrcamentoAlterarStatus' //
                    , 'Alterar status SZ3 Z3_ORCLIB = ''' + cStatusNovo_Z3_ORCLIB + ''' ' //
                    , 'Status Anterior: ' + oSZ3List.Items[0].Z3_ORCLIB.Trim //
                    , pFilial, pNumeroOrcamento //
                    , 'ORC', '');

            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.OrcamentoAlterarStatus');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
                // cmem := E.Message;
                TFuncoes.GravaLogUsuario(Self.QualifiedClassName + '.OrcamentoAlterarStatus' //
                    , 'Erro ao Alterar status SZ3 Z3_ORCLIB = ''' + cStatusNovo_Z3_ORCLIB + ''' ' //
                    , 'Status Anterior: ' + oSZ3List.Items[0].Z3_ORCLIB.Trim //
                    , pFilial, pNumeroOrcamento, 'ORC', '');
            end;
        end;
    finally
        try
            if oSZ3List <> nil then
            begin
                FreeAndNil(oSZ3List);
            end;
        except
        end;

        try
            if oListaCamposNaoAlterados <> nil then
                FreeAndNil(oListaCamposNaoAlterados);
        except
        end;

        try
            if DictionaryFields <> nil then
                FreeAndNil(DictionaryFields);
        except
        end;
    end;
end;

function TDaoOrcamentoCabecalho_SIATD_SZ3.OrcamentoDadosZ80_SL1_Faturado(pFilial, pNumeroOrcamentoSIATD: string): Boolean;
var
    oList: TObjectList<TOrcamentoControleIntegracao_Z80_TOTVS>;
begin
    Result := False;
    oList := nil;
    try
        try
            if pFilial = '' then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.OrcamentoDadosZ80_SL1_Faturado');
                LogWrite('Obrigatório preencher campo pFilial');
                LogWriteLinhaFinal;
                Exit;
            end;

            if pNumeroOrcamentoSIATD = '' then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.OrcamentoDadosZ80_SL1_Faturado');
                LogWrite('Obrigatório preencher campo pNumeroOrcamentoSIATD');
                LogWriteLinhaFinal;
                Exit;
            end;

            if TDaoControleIntegracaoZ80TOTVS.New.Get(oList, pFilial, pNumeroOrcamentoSIATD) then
            begin
                if oList <> nil then
                begin
                    if oList.Items[0] <> nil then
                    begin
                        if Trim(oList.Items[0].faturadoProtheus) = 'S' then
                        begin
                            Result := True;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                Result := False;
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.OrcamentoDadosZ80_SL1_Faturado');
                LogWrite('Erro ao consultar');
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

function TDaoOrcamentoCabecalho_SIATD_SZ3.Post(pEntity: TOrcamentoCabecalhoSZ3; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TOrcamentoCabecalhoSZ3>;
begin
    Result := False;
    try
        try
            obj := TController.New.OrcamentoCabecalhoSZ3;

            pId := obj.This.Insert(pEntity, Result);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + ' - Erro ao Incluir');
                LogWrite(E.Message);
                if pEntity <> nil then
                begin
                    try
                        LogWrite(TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

// function TDaoOrcamentoCabecalho_SIATD_SZ3.Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean;
// var
// oObj: TOrcamentoCabecalhoSZ3;
// begin
// Result := False;
// oObj := Nil;
// try
// try
// oObj:= TOrcamentoCabecalhoSZ3.Create;
// oObj.ZM1_FILIAL := '';
// oObj.ZM1_COD := pClienteCodigo;
// oObj.ZM1_LOJA := pClienteLoja;
// oObj.ZM1_NOME := pClienteNome;
// oObj.ZM1_CGC := pClienteCGC;
//
// Result := Self.Post(oObj, pId);
// except
// on E: Exception do
// begin
// LogWriteLinhaInicio;
// dmSistemas.oLog.doSaveLog(Self.QualifiedClassName+' - Erro ao Incluir');
// dmSistemas.oLog.doSaveLog(E.Message);
// if oObj <> nil then
// begin
// try
// dmSistemas.oLog.doSaveLog(TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(oObj).EntityToString(oObj));
// except
// end;
// end;
// LogWriteLinhaFinal;
// end;
// end;
// finally
// try
// if oObj <> nil then
// FreeAndNil(oObj);
// except
// end;
// end;
// end;

function TDaoOrcamentoCabecalho_SIATD_SZ3.Put(pEntity: TOrcamentoCabecalhoSZ3; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TOrcamentoCabecalhoSZ3>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.OrcamentoCabecalhoSZ3;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(pEntity).EntityToString(pEntity));
                except
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if aJarray <> nil then
                FreeAndNil(aJarray);
        except
        end;
    end;
end;

end.
