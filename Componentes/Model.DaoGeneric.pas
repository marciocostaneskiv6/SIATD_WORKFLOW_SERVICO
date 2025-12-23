unit Model.DaoGeneric;

interface

uses
    REST.JSON,
    System.JSON,
    SimpleInterface,
    SimpleDAO,
    SimpleAttributes,
    SimpleQueryFiredac,
    Data.DB,
    FireDAC.Comp.Client,
    // Utils.RespostaPadrao,
    System.Classes,
    System.Generics.Collections;

type

    iDAOGeneric<T: Class> = interface
        ['{2A6C6ED9-40BC-4AF5-A635-26615D8DD321}']
        function Find(aTop: Integer; aDistinct: Boolean): TJsonArray; overload;
        function Find(const aID: String): TJsonArray; overload;
        function Find(var pLista: TObjectList<T>; aDistinct: Boolean = False; aTop: Integer = 0): Boolean; overload;

        function Insert(const aJsonString: String; var pDeuErro: Boolean): TJsonArray; overload;
        function Insert(const aEntity: T; var pDeuErro: Boolean): Integer; overload;
        // function Insert(var aEntityIn_Out: T): Boolean; overload;

        function Update(const aJsonString: String): TJsonArray; overload;
        function Update(aEntity: T; var pDeuErro: Boolean; pListaCamposNaoAlterados: TList<string> = nil): TJsonArray; overload;
        // function Update(aEntity: T; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;

        function Delete(const pID: String): TJsonArray; overload;

        function DAO: ISimpleDAO<T>;
        // function DataSetAsJsonArray(const aKeysIsEntity: Boolean): TJsonArray;
        function DataSet: TDataSet;
    end;

    TDAOGeneric<T: class, constructor> = class(TInterfacedObject, iDAOGeneric<T>)
        private
            FConnection: TFDConnection;
            FQuery: iSimpleQuery;
            FDAO: ISimpleDAO<T>;
            FDataSource: TDataSource;
            FConectadoFora: Boolean;
        public
            constructor Create(const aConnection: TFDConnection = nil);
            destructor Destroy; override;
            class function New(const aConnection: TFDConnection = nil): iDAOGeneric<T>;

            function Find(aTop: Integer; aDistinct: Boolean): TJsonArray; overload;
            function Find(const aID: String): TJsonArray; overload;
            function Find(var pLista: TObjectList<T>; aDistinct: Boolean = False; aTop: Integer = 0): Boolean; overload;

            function Insert(const aJsonString: String; var pDeuErro: Boolean): TJsonArray; overload;
            function Insert(const aEntity: T; var pDeuErro: Boolean): Integer; overload;
            // function Insert(var aEntityIn_Out: T): Boolean; overload;

            function Update(const aJsonString: String): TJsonArray; overload;
            function Update(aEntity: T; var pDeuErro: Boolean; pListaCamposNaoAlterados: TList<string> = nil): TJsonArray; overload;
            // function Update(aEntity: T; pListaCamposNaoAlterados: TList<string> = nil): Boolean; overload;

            function Delete(const pID: String): TJsonArray; overload;

            function DAO: ISimpleDAO<T>;
            // function DataSetAsJsonArray(const aKeysIsEntity: Boolean): TJsonArray;
            function DataSet: TDataSet;
    end;

    iDAOGenericSimple = interface
        ['{3A69D7E4-A998-4A2D-BBC1-3DA3A38F37DA}']
        function Select(const aQuery: String): TDataSet; overload;
        function Update(const aQuery: String): Boolean; overload;
    end;

    TDAOGenericSimple = class(TInterfacedObject, iDAOGenericSimple)
        private
            FConnection: TFDConnection;
            FQuery: iSimpleQuery;
            FDataSource: TDataSource;
        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDAOGenericSimple;

            function Select(const aQuery: String): TDataSet; overload;
            function Update(const aQuery: String): Boolean; overload;
    end;

implementation

{ TDAOGeneric<T> }

uses
    Model.Connection,
    System.SysUtils,
    SimpleRTTI,
    clsFuncoes,
    uCore,
    //uServico,
    dmSistema;

constructor TDAOGeneric<T>.Create(const aConnection: TFDConnection = nil);
begin
    FConectadoFora := False;
    if aConnection = nil then
    begin
        FConectadoFora := True;
        FConnection := Model.Connection.Connect;
    end
    else
        FConnection := aConnection;
    FDataSource := TDataSource.Create(nil);
    FQuery := TSimpleQueryFiredac.New(FConnection);
    FDAO := TSimpleDAO<T>.New(FQuery).DataSource(FDataSource);
end;

function TDAOGeneric<T>.DAO: ISimpleDAO<T>;
begin
    Result := FDAO;
end;

function TDAOGeneric<T>.DataSet: TDataSet;
begin
    Result := FDataSource.DataSet;
end;

// function TDAOGeneric<T>.DataSetAsJsonArray(const aKeysIsEntity: Boolean): TJsonArray;
// var
// iconvert: IDataSetConverter<T>;
// begin
// try
// iconvert := TDataSetConverter<T>.New;
//
// iconvert.Source(FDataSource.DataSet);
// Result := iconvert.AsJSONArray(aKeysIsEntity);
// finally
// end;
// end;

function TDAOGeneric<T>.Delete(const pID: String): TJsonArray;
var
    // iconvert: IDataSetConverter<T>;
    jObj: TJSONObject;
    Entity: T;
    listField: TList<string>;
    cCampoId: string;
    cCampoDelete: string;
    cCampoRecnoDelete: string;
    cJsonString: string;
begin
    Result := nil;
    try
        try
            jObj := nil;
            Entity := nil;
            listField := nil;

            // iconvert := TDataSetConverter<T>.New;

            cCampoId := FDAO.SQL.PrimaryKey(False);

            if cCampoId.Trim.IsEmpty then
            begin
                LogWrite('Campo Id não encontrado!');
                Exit;
            end;

            if (pID.Trim.IsEmpty) or (StrToIntDef(pID, 0) <= 0) then
            begin
                LogWrite('O ' + cCampoId + ' é obrigatório!');
                Exit;
            end;

            cCampoDelete := FDAO.SQL.DeletCampo(False);

            if cCampoDelete.Trim.IsEmpty then
            begin
                LogWrite('Campo D_E_L_E_T_ não encontrado!');
                Exit;
            end;

            cCampoRecnoDelete := FDAO.SQL.FieldRecnoDelet(False);

            cJsonString := '{';
            cJsonString := cJsonString + '"' + cCampoId + '": ' + pID;
            cJsonString := cJsonString + ',"' + cCampoDelete + '": "*"';
            if not cCampoRecnoDelete.Trim.IsEmpty then
                cJsonString := cJsonString + ',"' + cCampoRecnoDelete + '": ' + pID;
            cJsonString := cJsonString + '}';

            jObj := TFuncoes.JsonToObject(cJsonString);

            if jObj = nil then
            begin
                LogWrite('Erro objeto JSON inválido!');
                LogWrite(cJsonString);
                Exit;
            end;

            Entity := TJson.JsonToObject<T>(jObj);

            // Campos não recebidos.
            TSimpleRTTI<T>.New(Entity).FieldsNotRequest(jObj, listField);

            FDAO.Update(Entity, listField);

            Result := TSimpleRTTI<T>.New(Entity).DataSetToJSONArray(FDataSource.DataSet, True);

            // iconvert.Source(FDataSource.DataSet);
            // Result := iconvert.AsJSONArray(True);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro ');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        if jObj <> nil then
            FreeAndNil(jObj);

        if Entity <> nil then
            FreeAndNil(Entity);

        if listField <> nil then
            FreeAndNil(listField);
    end;
end;

destructor TDAOGeneric<T>.Destroy;
begin
    FDataSource.Free;
    if FConectadoFora then
        Model.Connection.Disconnected(FConnection);
    inherited;
end;

function TDAOGeneric<T>.Find(var pLista: TObjectList<T>; aDistinct: Boolean = False; aTop: Integer = 0): Boolean;
begin
    Result := False;
    try
        try
            FDAO.Find(aTop, aDistinct);
            pLista := TObjectList<T>.Create;
            // oWf := TWorkflowTarefa.Create;;
            TSimpleRTTI<T>.New(nil).DataSetToEntityList(FDataSource.DataSet, pLista);

            if FDataSource.DataSet.RecordCount <= 0 then
            begin
                try
                    for var i := 0 to pLista.Count - 1 do
                        FreeAndNil(pLista.Items[i]);

                    FreeAndNil(pLista);
                except
                end;
            end;

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro ao consultar');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDAOGeneric<T>.Find(const aID: String): TJsonArray;
// var
// iconvert: IDataSetConverter<T>;
begin
    // iconvert := TDataSetConverter<T>.New;
    FDAO.Find(StrToInt(aID));
    // iconvert.Source(FDataSource.DataSet);
    // Result := iconvert.AsJSONArray(True);
    Result := TSimpleRTTI<T>.New(nil).DataSetToJSONArray(FDataSource.DataSet, True);
end;

function TDAOGeneric<T>.Insert(const aEntity: T; var pDeuErro: Boolean): Integer;
var
    cJson: String;
begin
    Result := 0;
    try
        try
            FDAO.Insert(aEntity, pDeuErro);
            if pDeuErro = False then
                Result := FDataSource.DataSet.FieldByName(FDAO.SQL.PrimaryKey(True)).AsInteger;

        except
            on E: Exception do
            begin
                Result := 0;
                LogWriteLinhaInicio;
                try
                    cJson := TSimpleRTTI<T>.New(aEntity).EntityToString(aEntity);
                except
                end;
                LogWrite(ClassName + ' - Erro ao incliuir!');
                LogWrite(E.Message);
                LogWrite(cJson);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDAOGeneric<T>.Insert(const aJsonString: String; var pDeuErro: Boolean): TJsonArray;
var
    // iconvert: IDataSetConverter<T>;
    jObj: TJSONObject;
    Entity: T;
begin
    Result := nil;
    jObj := nil;
    Entity := nil;
    try
        try
            // iconvert := TDataSetConverter<T>.New;

            jObj := TFuncoes.JsonToObject(aJsonString);

            if jObj = nil then
            begin
                LogWrite('Erro, solicitação (json) não compatível!');
                Exit;
            end;

            Entity := TJson.JsonToObject<T>(jObj);
            FDAO.Insert(Entity, pDeuErro);

            // iconvert.Source(FDataSource.DataSet);
            // Result := iconvert.AsJSONArray(True);
            Result := TSimpleRTTI<T>.New(Entity).DataSetToJSONArray(FDataSource.DataSet, True);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(ClassName + ' - Erro ao incliuir!');
                LogWrite(E.Message);
                LogWrite(aJsonString);
                LogWriteLinhaFinal;
            end;
        end;

    finally
        try
            if jObj <> nil then
                FreeAndNil(jObj);
        except
        end;

        try
            if Entity <> nil then
                FreeAndNil(Entity);
        except
        end;
    end;
end;

function TDAOGeneric<T>.Find(aTop: Integer; aDistinct: Boolean): TJsonArray;
// var
// iconvert: IDataSetConverter<T>;
begin
    // iconvert := TDataSetConverter<T>.New;
    try
        FDAO.Find(aTop, aDistinct);
        Result := TSimpleRTTI<T>.New(nil).DataSetToJSONArray(FDataSource.DataSet, True);
        // iconvert.Source(FDataSource.DataSet);
        // Result := iconvert.AsJSONArray(True);
    finally
    end;
end;

class function TDAOGeneric<T>.New(const aConnection: TFDConnection = nil): iDAOGeneric<T>;
begin
    Result := Self.Create(aConnection);
end;

// function TDAOGeneric<T>.Update(aEntity: T; pListaCamposNaoAlterados: TList<string> = nil): Boolean;
// begin
// Result := False;
// try
// try
// FDAO.Update(aEntity, pListaCamposNaoAlterados);
//
// Result := True;
//
// except
// on E: Exception do
// begin
// dmSistemas.oLog.doSaveLog('Erro ao alterar registro');
// end;
// end;
//
// finally
// end;
// end;

function TDAOGeneric<T>.Update(aEntity: T; var pDeuErro: Boolean; pListaCamposNaoAlterados: TList<string> = nil): TJsonArray;
// var
// iconvert: IDataSetConverter<T>;
begin
    Result := nil;
    pDeuErro := False;
    try
        try
            // iconvert := TDataSetConverter<T>.New;

            FDAO.Update(aEntity, pListaCamposNaoAlterados);

            Result := TSimpleRTTI<T>.New(aEntity).DataSetToJSONArray(FDataSource.DataSet, True);

            // iconvert.Source(FDataSource.DataSet);
            // Result := iconvert.AsJSONArray(True);
        except
            on E: Exception do
            begin
                pDeuErro := True;
                LogWriteLinhaInicio;

                LogWrite(ClassName + ' - Erro ao alterar!');
                LogWrite(E.Message);
                try
                    LogWrite(TSimpleRTTI<T>.New(aEntity).EntityToString(aEntity));
                except
                end;
                LogWriteLinhaFinal;
            end;
        end;

    finally
    end;
end;

function TDAOGeneric<T>.Update(const aJsonString: String): TJsonArray;
var
    // iconvert: IDataSetConverter<T>;
    jObj: TJSONObject;
    Entity: T;
    listField: TList<string>;
begin
    Result := nil;
    jObj := nil;
    Entity := nil;
    listField := nil;
    try
        try
            // iconvert := TDataSetConverter<T>.New;

            jObj := TFuncoes.JsonToObject(aJsonString);

            if jObj = nil then
                Exit;

            Entity := TJson.JsonToObject<T>(jObj);

            // Campos não recebidos.
            TSimpleRTTI<T>.New(Entity).FieldsNotRequest(jObj, listField);

            FDAO.Update(Entity, listField);

            Result := TSimpleRTTI<T>.New(Entity).DataSetToJSONArray(FDataSource.DataSet, True);

            // iconvert.Source(FDataSource.DataSet);
            // Result := iconvert.AsJSONArray(True);

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(ClassName + ' - Erro ao incliuir!');
                LogWrite(E.Message);
                LogWrite(aJsonString);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if jObj <> nil then
                FreeAndNil(jObj);
        except
        end;

        try
            if Entity <> nil then
                FreeAndNil(Entity);
        except
        end;

        try
            if listField <> nil then
                FreeAndNil(listField);
        except
        end;
    end;
end;

// function TDAOGeneric<T>.Insert(var aEntityIn_Out: T): Boolean;
// var
// lDeuErro: Boolean;
// cJson: string;
// begin
// Result := False;
// try
// try
// FDAO.Insert(aEntityIn_Out, lDeuErro);
// if lDeuErro = False then
// begin
// try
// FreeAndNil(aEntityIn_Out);
// except
// end;
// TSimpleRTTI<T>.New(aEntityIn_Out).DataSetToEntity(FDataSource.DataSet, aEntityIn_Out);
// Result := True;
// end;
// except
// on E: Exception do
// begin
// LogWriteLinhaInicio;
// try
// cJson := TSimpleRTTI<T>.New(aEntityIn_Out).EntityToString(aEntityIn_Out);
// except
// end;
// dmSistemas.oLog.doSaveLog(ClassName + ' - Erro ao incliuir!');
// dmSistemas.oLog.doSaveLog(E.Message);
// dmSistemas.oLog.doSaveLog(cJson);
// LogWriteLinhaFinal;
// end;
// end;
// finally
// end;
// end;

{ TDAOGenericSimple }

constructor TDAOGenericSimple.Create;
begin
    FConnection := Model.Connection.Connect;
    FDataSource := TDataSource.Create(nil);
    FQuery := TSimpleQueryFiredac.New(FConnection);
end;

destructor TDAOGenericSimple.Destroy;
begin
    try
        // FDataSource.Free;
        FreeAndNil(FDataSource);
    except
    end;
    Model.Connection.Disconnected(FConnection);
    inherited;
end;

class function TDAOGenericSimple.New: iDAOGenericSimple;
begin
    Result := Self.Create;
end;

function TDAOGenericSimple.Select(const aQuery: String): TDataSet;
begin
    FQuery := TSimpleQueryFiredac.New(FConnection);
    FQuery.SQL.Clear;
    FQuery.SQL.Add(aQuery);
    if dmSistemas.FConfig.LogRequisicoes then
    begin
        // LogWrite(Self.QualifiedClassName+'.Select');
        LogWrite('Query banco: ');
        LogWrite(aQuery);
    end;
    Result := FQuery.Open.DataSet;
end;

function TDAOGenericSimple.Update(const aQuery: String): Boolean;
begin
    Result := True;
    try
        FQuery := TSimpleQueryFiredac.New(FConnection);
        FQuery.SQL.Clear;
        FQuery.SQL.Add(aQuery);
        if dmSistemas.FConfig.LogRequisicoes then
        begin
            // LogWrite(Self.QualifiedClassName+'.Update');
            LogWrite('Query banco: ');
            LogWrite(aQuery);
        end;
        FQuery.ExecSQL;
    except
        on E: Exception do
            Result := False;
    end;
end;

end.
