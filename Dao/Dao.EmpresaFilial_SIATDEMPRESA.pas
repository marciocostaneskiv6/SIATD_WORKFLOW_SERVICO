unit Dao.EmpresaFilial_SIATDEMPRESA;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    dmSistema,
    Entity.EmpresaFilial_SIATD,
    System.JSON,
    clsFuncoes,
    SimpleRTTI;

type
    iDaoEmpresaFilial_SIATD = interface
        ['{CBB984AB-1494-454C-AA9E-E82F919CDE96}']
        function Get(var pLista: TObjectList<TEmpresaFilial_SIATD>; pEmpresa, pFilial: String; pValidaDelet: Boolean = True; pFiliaisQuery: Boolean = False): Boolean;
        function GetFiliais(pEmpresa: String; pValidaDelet: Boolean = True): String;

        function Post(pEntity: TEmpresaFilial_SIATD; var pId: Integer): Boolean; overload;
        // function Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean; overload;

        function Put(pEntity: TEmpresaFilial_SIATD; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

    TDaoEmpresaFilial_SIATD = class(TInterfacedObject, iDaoEmpresaFilial_SIATD)
        private

        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoEmpresaFilial_SIATD;

            function Get(var pLista: TObjectList<TEmpresaFilial_SIATD>; pEmpresa, pFilial: String; pValidaDelet: Boolean = True; pFiliaisQuery: Boolean = False): Boolean;
            function GetFiliais(pEmpresa: String; pValidaDelet: Boolean = True): String;

            function Post(pEntity: TEmpresaFilial_SIATD; var pId: Integer): Boolean; overload;
            // function Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean; overload;

            function Put(pEntity: TEmpresaFilial_SIATD; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;
    end;

implementation

{ TDaoEmpresaFilial_SIATD }

uses SIATD.Controller, uCore;

constructor TDaoEmpresaFilial_SIATD.Create;
begin

end;

destructor TDaoEmpresaFilial_SIATD.Destroy;
begin

    inherited;
end;

function TDaoEmpresaFilial_SIATD.Get(var pLista: TObjectList<TEmpresaFilial_SIATD>; pEmpresa, pFilial: String; pValidaDelet: Boolean = True; pFiliaisQuery: Boolean = False): Boolean;
var
    iDao: iControllerEntity<TEmpresaFilial_SIATD>;
begin
    Result := False;
    iDao := nil;
    try
        try
            iDao := TController.New.EmpresaFilial_SIATD;

            if pFiliaisQuery then
            begin
                if pEmpresa.Trim.IsEmpty then
                begin
                    LogWrite('TDaoEmpresaFilial_SIATD.Ge - Parametro empresa obrigátorio!');
                    Exit;
                end;

                iDao.This.Dao.SQL.Where('EMPRESA= ' + QuotedStr(pEmpresa));
                iDao.This.Dao.SQL.Where(' AND FILIAL NOT IN (''00'')');
            end
            else
            begin
                if pEmpresa.Trim <> '' then
                    iDao.This.Dao.SQL.Where('EMPRESA= ' + QuotedStr(pEmpresa));

                if pFilial <> '' then
                    iDao.This.Dao.SQL.Where(' AND FILIAL = ' + QuotedStr(pFilial));
            end;

            if pValidaDelet then
                iDao.This.Dao.SQL.Where(' AND D_E_L_E_T_ = ' + QuotedStr(''));

            iDao.This.Dao.SQL.OrderBy(iDao.This.Dao.SQL.OrderByTable);

            iDao.This.Find(pLista);

            if (pLista = nil) or (pLista.Items[0] = nil) then
            begin
                LogWrite('Nenhum cadastros encontrado para este filtro!');
                Exit;
            end;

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

function TDaoEmpresaFilial_SIATD.GetFiliais(pEmpresa: String; pValidaDelet: Boolean): String;
var
    aFil: TObjectList<TEmpresaFilial_SIATD>;
begin
    Result := '';
    aFil := nil;
    try
        try
            if TDaoEmpresaFilial_SIATD.New.Get(aFil, pEmpresa, '', True, True) = False then
                Exit;

            for var i := 0 to aFil.Count - 1 do
            begin
                if aFil.Items[i] <> nil then
                begin
                    if Result.Trim.IsEmpty then
                        Result := QuotedStr(aFil.Items[i].FILIAL.Trim)
                    else
                        Result := Result + ',' + QuotedStr(aFil.Items[i].FILIAL.Trim);
                end;
            end;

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
        TSimpleRTTI<TEmpresaFilial_SIATD>.New(nil).FreeLista(aFil);
    end;
end;

class function TDaoEmpresaFilial_SIATD.New: iDaoEmpresaFilial_SIATD;
begin
    Result := Self.Create;
end;

function TDaoEmpresaFilial_SIATD.Post(pEntity: TEmpresaFilial_SIATD; var pId: Integer): Boolean;
var
    obj: iControllerEntity<TEmpresaFilial_SIATD>;
begin
    Result := False;
    try
        try
            obj := TController.New.EmpresaFilial_SIATD;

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
                        LogWrite(TSimpleRTTI<TEmpresaFilial_SIATD>.New(pEntity).EntityToString(pEntity));
                    except
                    end;
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

// function TDaoEmpresaFilial_SIATD.Post(pClienteCodigo, pClienteLoja, pClienteNome, pClienteCGC: String; var pId: Integer): Boolean;
// var
// oObj: TEmpresaFilial_SIATD;
// begin
// Result := False;
// oObj := Nil;
// try
// try
// oObj:= TEmpresaFilial_SIATD.Create;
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
// dmSistemas.oLog.doSaveLog(TSimpleRTTI<TEmpresaFilial_SIATD>.New(oObj).EntityToString(oObj));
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

function TDaoEmpresaFilial_SIATD.Put(pEntity: TEmpresaFilial_SIATD; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
var
    obj: iControllerEntity<TEmpresaFilial_SIATD>;
    aJarray: TJSONArray;
begin
    Result := False;
    aJarray := nil;
    try
        try
            obj := TController.New.EmpresaFilial_SIATD;

            aJarray := obj.This.Update(pEntity, Result, pListaCamposNaoAlterados);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + ' - Erro ao Alterar');
                LogWrite(E.Message);
                try
                    if obj <> nil then
                        LogWrite(TSimpleRTTI<TEmpresaFilial_SIATD>.New(pEntity).EntityToString(pEntity));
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
