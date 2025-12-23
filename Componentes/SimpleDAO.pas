unit SimpleDAO;

interface

uses
    SimpleInterface,
    System.RTTI,
    System.Generics.Collections,
    System.Classes,
    Data.DB,
    SimpleDAOSQLAttribute,
    System.Threading;

Type
    TSimpleDAO<T: class, constructor> = class(TInterfacedObject, iSimpleDAO<T>)
        private
            FQuery: iSimpleQuery;
            FDataSource: TDataSource;
            FSQLAttribute: iSimpleDAOSQLAttribute<T>;
            FList: TObjectList<T>;
            function FillParameter(aInstance: T): iSimpleDAO<T>; overload;
            // function FillParameter(aInstance: T; aId: Variant): iSimpleDAO<T>; overload;
            procedure OnDataChange(Sender: TObject; Field: TField);
        public
            constructor Create(aQuery: iSimpleQuery);
            destructor Destroy; override;
            class function New(aQuery: iSimpleQuery): iSimpleDAO<T>; overload;
            function DataSource(aDataSource: TDataSource): iSimpleDAO<T>;
            function Insert(aValue: T; var pDeuErro: Boolean): iSimpleDAO<T>; overload;
            function Update(aValue: T; const alistFieldsNotRequest: TList<String>): iSimpleDAO<T>; overload;
            function Delete(aValue: T): iSimpleDAO<T>; overload;
            function Delete(aField: String; aValue: String): iSimpleDAO<T>; overload;
            function LastID: iSimpleDAO<T>;
            function LastRecord: iSimpleDAO<T>;
            function Find(aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>; overload;
            function Find(var aList: TObjectList<T>; aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>; overload;
            procedure Find(aId: Integer); overload;
            function Find(aKey: String; aValue: Variant; aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>; overload;
            function SQL: iSimpleDAOSQLAttribute<T>;
    end;

implementation

uses
    System.SysUtils,
    SimpleAttributes,
    System.TypInfo,
    SimpleRTTI,
    SimpleSQL,
    Variants,
    //uServico,
    uCore,
    dmSistema;

{ TGenericDAO }
constructor TSimpleDAO<T>.Create(aQuery: iSimpleQuery);
begin
    FQuery := aQuery;
    FSQLAttribute := TSimpleDAOSQLAttribute<T>.New(Self);
    FList := TObjectList<T>.Create;
end;

function TSimpleDAO<T>.DataSource(aDataSource: TDataSource): iSimpleDAO<T>;
begin
    Result := Self;
    FDataSource := aDataSource;
    FDataSource.DataSet := FQuery.DataSet;
    FDataSource.OnDataChange := OnDataChange;
end;

function TSimpleDAO<T>.Delete(aValue: T): iSimpleDAO<T>;
var
    aSQL: String;
begin
    Result := Self;
    TSimpleSQL<T>.New(aValue).Delete(aSQL);
    FQuery.SQL.Clear;
    FQuery.SQL.Add(aSQL);

    if dmSistemas.FConfig.LogRequisicoes then
    begin
        LogWrite(Self.QualifiedClassName + '.Delete');
        LogWrite('Query banco: ');
        LogWrite(aSQL);
        LogWrite(' ');
    end;

    Self.FillParameter(aValue);
    FQuery.ExecSQL;
end;

function TSimpleDAO<T>.Delete(aField, aValue: String): iSimpleDAO<T>;
var
    aSQL: String;
    Entity: T;
    aTableName: string;
begin
    Result := Self;
    Entity := T.Create;
    try
        TSimpleSQL<T>.New(Entity).Delete(aSQL);
        TSimpleRTTI<T>.New(Entity).TableName(aTableName);
        aSQL := 'DELETE FROM ' + aTableName + ' WHERE ' + aField + ' = ' + aValue;
        FQuery.SQL.Clear;
        FQuery.SQL.Add(aSQL);

        if dmSistemas.FConfig.LogRequisicoes then
        begin
            LogWrite(Self.QualifiedClassName + '.Delete');
            LogWrite('Query banco: ');
            LogWrite(aSQL);
            LogWrite(' ');
        end;

        FQuery.ExecSQL;
    finally
        FreeAndNil(Entity);
    end;
end;

destructor TSimpleDAO<T>.Destroy;
begin
    FreeAndNil(FList);
    inherited;
end;

function TSimpleDAO<T>.Find(aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>;
var
    aSQL: String;
    Entity: T;
begin
    try
        Result := Self;
        Entity := T.Create;
        TSimpleSQL<T>.New(Entity).Fields(FSQLAttribute.Fields).Join(FSQLAttribute.Join).Where(FSQLAttribute.Where).GroupBy(FSQLAttribute.GroupBy).OrderBy(FSQLAttribute.OrderBy)
            .Select(aSQL, aTop, aDistinct);
        FQuery.DataSet.DisableControls;

        if dmSistemas.FConfig.LogRequisicoes then
        begin
            LogWrite(Self.QualifiedClassName + '.Find');
            LogWrite('Query consulta banco: ');
            LogWrite(aSQL);
            LogWrite(' ');
        end;

        FQuery.Open(aSQL);

        FSQLAttribute.Clear;
        FQuery.DataSet.EnableControls;
    finally
        FreeAndNil(Entity);
    end;
end;

procedure TSimpleDAO<T>.Find(aId: Integer);
var
    aSQL: String;
    Entity: T;
begin
    Entity := T.Create;
    TSimpleSQL<T>.New(Entity).SelectId(aSQL);
    FQuery.SQL.Clear;
    aSQL := aSQL + IntToStr(aId);
    FQuery.SQL.Add(aSQL);

    if dmSistemas.FConfig.LogRequisicoes then
    begin
        LogWrite(Self.QualifiedClassName + '.Find');
        LogWrite('Query banco: ');
        LogWrite(aSQL);
        LogWrite(' ');
    end;

    // Self.FillParameter(Entity, aId);
    FQuery.Open;
    FreeAndNil(Entity);
end;

function TSimpleDAO<T>.LastID: iSimpleDAO<T>;
var
    aSQL: String;
begin
    Result := Self;
    TSimpleSQL<T>.New(nil).LastID(aSQL);

    if dmSistemas.FConfig.LogRequisicoes then
    begin
        LogWrite(Self.QualifiedClassName + '.LastID');
        LogWrite('Query banco: ');
        LogWrite(aSQL);
        LogWrite(' ');
    end;

    FQuery.Open(aSQL);
end;

function TSimpleDAO<T>.LastRecord: iSimpleDAO<T>;
var
    aSQL: String;
begin
    Result := Self;
    TSimpleSQL<T>.New(nil).LastRecord(aSQL);
    if dmSistemas.FConfig.LogRequisicoes then
    begin
        LogWrite(Self.QualifiedClassName + '.LastRecord');
        LogWrite('Query banco: ');
        LogWrite(aSQL);
        LogWrite(' ');
    end;
    FQuery.Open(aSQL);
end;

function TSimpleDAO<T>.Find(var aList: TObjectList<T>; aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>;
var
    aSQL: String;
begin
    Result := Self;
    TSimpleSQL<T>.New(nil).Fields(FSQLAttribute.Fields).Join(FSQLAttribute.Join).Where(FSQLAttribute.Where).GroupBy(FSQLAttribute.GroupBy).OrderBy(FSQLAttribute.OrderBy).Select(aSQL, aTop, aDistinct);
    FQuery.Open(aSQL);

    if dmSistemas.FConfig.LogRequisicoes then
    begin
        LogWrite(Self.QualifiedClassName + '.Find');
        LogWrite('Query consulta banco: ');
        LogWrite(aSQL);
        LogWrite(' ');
    end;

    TSimpleRTTI<T>.New(nil).DataSetToEntityList(FQuery.DataSet, aList); // .BindFormToClass(FForm, Entity);
    FSQLAttribute.Clear;
end;

function TSimpleDAO<T>.Insert(aValue: T; var pDeuErro: Boolean): iSimpleDAO<T>;
var
    aSQL: String;
    aPkValue: Integer;
begin
    Result := Self;
    TSimpleSQL<T>.New(aValue).InsertSql(aSQL, pDeuErro);
    FQuery.SQL.Clear;
    FQuery.SQL.Add(aSQL);
    Self.FillParameter(aValue);
    // FQuery.ExecSQL;

    if dmSistemas.FConfig.LogRequisicoes then
    begin
        LogWrite(Self.QualifiedClassName + '.Insert');
        LogWrite('Query banco: ');
        LogWrite(aSQL);
    end;

    if not pDeuErro then
    begin
        aPkValue := FQuery.Open(aSQL).DataSet.Fields[0].AsInteger;

        if aPkValue > 0 then
        begin
            Self.Find(aPkValue);
        end;
    end;
end;

class function TSimpleDAO<T>.New(aQuery: iSimpleQuery): iSimpleDAO<T>;
begin
    Result := Self.Create(aQuery);
end;

procedure TSimpleDAO<T>.OnDataChange(Sender: TObject; Field: TField);
begin
    if (FList.Count > 0) and (FDataSource.DataSet.RecNo - 1 <= FList.Count) then
    begin
    end;
end;

function TSimpleDAO<T>.SQL: iSimpleDAOSQLAttribute<T>;
begin
    Result := FSQLAttribute;
end;

function TSimpleDAO<T>.Update(aValue: T; const alistFieldsNotRequest: TList<String>): iSimpleDAO<T>;
var
    aSQL: String;
    aPkValue: String;
begin
    Result := Self;
    TSimpleSQL<T>.New(aValue).Update(aSQL, aPkValue, alistFieldsNotRequest);
    FQuery.SQL.Clear;
    FQuery.SQL.Add(aSQL);

    if dmSistemas.FConfig.LogRequisicoes then
    begin
        // LogWrite(Self.QualifiedClassName+'.Update');
        LogWrite('Query banco: ');
        LogWrite(aSQL);
    end;

    Self.FillParameter(aValue);

    if dmSistemas.FConfig.LogRequisicoes then
    begin
        try
            LogWrite('FillParameter: ');
            LogWrite(TSimpleRTTI<T>.New(aValue).EntityToString(aValue));
        except
        end;
    end;

    FQuery.ExecSQL;

    if StrToIntDef(aPkValue, -1) > 0 then
    begin
        Self.Find(StrToInt(aPkValue));
    end;
end;

function TSimpleDAO<T>.FillParameter(aInstance: T): iSimpleDAO<T>;
var
    Key: String;
    DictionaryFields: TDictionary<String, Variant>;
    DictionaryTypeFields: TDictionary<String, TFieldType>;
    FieldType: TFieldType;
begin
    DictionaryFields := TDictionary<String, Variant>.Create;
    DictionaryTypeFields := TDictionary<String, TFieldType>.Create;
    TSimpleRTTI<T>.New(aInstance).DictionaryFields(DictionaryFields);
    TSimpleRTTI<T>.New(aInstance).DictionaryTypeFields(DictionaryTypeFields);
    try
        for Key in DictionaryFields.Keys do
        begin
            if FQuery.Params.FindParam(Key) <> nil then
            begin
                if DictionaryTypeFields.TryGetValue(Key, FieldType) then
                    FQuery.Params.ParamByName(Key).DataType := FieldType;
                FQuery.Params.ParamByName(Key).Value := DictionaryFields.Items[Key];
            end;
        end;
    finally
        FreeAndNil(DictionaryFields);
        FreeAndNil(DictionaryTypeFields);
    end;
end;

// function TSimpleDAO<T>.FillParameter(aInstance: T; aId: Variant): iSimpleDAO<T>;
// var
// I: Integer;
// ListFields: TList<String>;
// begin
// ListFields := TList<String>.Create;
// TSimpleRTTI<T>.New(aInstance).ListFields(ListFields);
// try
// for I := 0 to Pred(ListFields.Count) do
// begin
// if FQuery.Params.FindParam(ListFields.Items[I]) <> nil then
// FQuery.Params.ParamByName(ListFields.Items[I]).AsInteger := aId;
// end;
// finally
// FreeAndNil(ListFields);
// end;
// end;

function TSimpleDAO<T>.Find(aKey: String; aValue: Variant; aTop: Integer; aDistinct: Boolean): iSimpleDAO<T>;
var
    aSQL: String;
begin
    Result := Self;
    TSimpleSQL<T>.New(nil).Where(aKey + ' = :' + aKey).Select(aSQL, aTop, aDistinct);
    FQuery.SQL.Clear;
    FQuery.SQL.Add(aSQL);

    if dmSistemas.FConfig.LogRequisicoes then
    begin
        LogWrite(Self.QualifiedClassName + '.Find');
        LogWrite('Query banco: ');
        LogWrite(aSQL);
        LogWrite(' ');
    end;

    FQuery.Params.ParamByName(aKey).Value := aValue;
    FQuery.Open;
end;

end.
