unit SimpleSQL;

interface

uses
    SimpleInterface,
    System.Generics.Collections;

Type
    TSimpleSQL<T: class, constructor> = class(TInterfacedObject, iSimpleSQL<T>)
        private
            FInstance: T;
            FFields: String;
            FWhere: String;
            FOrderBy: String;
            FGroupBy: String;
            FJoin: String;
        public
            constructor Create(aInstance: T);
            destructor Destroy; override;
            class function New(aInstance: T): iSimpleSQL<T>;
            function InsertSql(var aSQL: String; var pDeuErro: Boolean): iSimpleSQL<T>;
            function Update(var aSQL: String; var aValue: String; const alistFieldsNotRequest: TList<String>): iSimpleSQL<T>;
            function Delete(var aSQL: String): iSimpleSQL<T>;
            function Select(var aSQL: String; aTop: Integer; aDistinct: Boolean): iSimpleSQL<T>;
            function SelectId(var aSQL: String): iSimpleSQL<T>;
            function Fields(aSQL: String): iSimpleSQL<T>;
            function Where(aSQL: String): iSimpleSQL<T>;
            function OrderBy(aSQL: String): iSimpleSQL<T>;
            function GroupBy(aSQL: String): iSimpleSQL<T>;
            function Join(aSQL: String): iSimpleSQL<T>;
            function LastID(var aSQL: String): iSimpleSQL<T>;
            function LastRecord(var aSQL: String): iSimpleSQL<T>;
            function PrimaryKey(var aSQL: String; aPKBanco: Boolean): iSimpleSQL<T>;
            function Empresa(var aSQL: String): iSimpleSQL<T>;
            function DeletCampo(var aSQL: String; aCampoDeleteBanco: Boolean): iSimpleSQL<T>;
            function FieldRecnoDelet(var aSQL: String; aFieldDoBanco: Boolean): iSimpleSQL<T>;
            function OrderByTable(var aSQL: String): iSimpleSQL<T>;
    end;

implementation

uses
    SimpleRTTI, System.SysUtils;
{ TSimpleSQL<T> }

constructor TSimpleSQL<T>.Create(aInstance: T);
begin
    FInstance := aInstance;
end;

function TSimpleSQL<T>.DeletCampo(var aSQL: String; aCampoDeleteBanco: Boolean): iSimpleSQL<T>;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).DeletCampo(aSQL, aCampoDeleteBanco);
end;

function TSimpleSQL<T>.Delete(var aSQL: String): iSimpleSQL<T>;
var
    aClassName, aWhere: String;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).TableName(aClassName).Where(aWhere);
    aSQL := aSQL + 'DELETE FROM ' + aClassName;
    aSQL := aSQL + ' WHERE ' + aWhere;
end;

destructor TSimpleSQL<T>.Destroy;
begin
    inherited;
end;

function TSimpleSQL<T>.Empresa(var aSQL: String): iSimpleSQL<T>;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).Empresa(aSQL);
end;

function TSimpleSQL<T>.FieldRecnoDelet(var aSQL: String; aFieldDoBanco: Boolean): iSimpleSQL<T>;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).FieldRecnoDelet(aSQL, aFieldDoBanco);
end;

function TSimpleSQL<T>.Fields(aSQL: String): iSimpleSQL<T>;
begin
    Result := Self;
    if Trim(aSQL) <> '' then
        FFields := aSQL;
end;

function TSimpleSQL<T>.GroupBy(aSQL: String): iSimpleSQL<T>;
begin
    Result := Self;
    if Trim(aSQL) <> '' then
        FGroupBy := aSQL;
end;

function TSimpleSQL<T>.InsertSql(var aSQL: String; var pDeuErro: Boolean): iSimpleSQL<T>;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).Insert(aSQL, pDeuErro);
end;

function TSimpleSQL<T>.Join(aSQL: String): iSimpleSQL<T>;
begin
    Result := Self;
    FJoin := aSQL;
end;

function TSimpleSQL<T>.LastID(var aSQL: String): iSimpleSQL<T>;
var
    aClassName, aPK: String;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).TableName(aClassName).PrimaryKey(aPK, true);
    aSQL := aSQL + 'select first(1) ' + aPK;
    aSQL := aSQL + ' from ' + aClassName;
    aSQL := aSQL + ' order by ' + aPK + ' desc';
end;

function TSimpleSQL<T>.LastRecord(var aSQL: String): iSimpleSQL<T>;
var
    aClassName, aPK, aFields: String;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).TableName(aClassName).Fields(aFields).PrimaryKey(aPK, true);
    aSQL := aSQL + 'select first(1) ' + aFields;
    aSQL := aSQL + ' from ' + aClassName;
    aSQL := aSQL + ' order by ' + aPK + ' desc';
end;

class function TSimpleSQL<T>.New(aInstance: T): iSimpleSQL<T>;
begin
    Result := Self.Create(aInstance);
end;

function TSimpleSQL<T>.OrderBy(aSQL: String): iSimpleSQL<T>;
begin
    Result := Self;
    FOrderBy := aSQL;
end;

function TSimpleSQL<T>.OrderByTable(var aSQL: String): iSimpleSQL<T>;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).OrderBy(aSQL);
end;

function TSimpleSQL<T>.PrimaryKey(var aSQL: String; aPKBanco: Boolean): iSimpleSQL<T>;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).PrimaryKey(aSQL, aPKBanco);
end;

function TSimpleSQL<T>.Select(var aSQL: String; aTop: Integer; aDistinct: Boolean): iSimpleSQL<T>;
var
    aFields, aClassName, cDistinct: String;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).Fields(aFields).TableName(aClassName);

    cDistinct := '';
    if aDistinct then
        cDistinct := ' DISTINCT ';

    if aTop > 0 then
        aSQL := aSQL + ' SELECT TOP ' + IntToStr(aTop)
    else
        aSQL := aSQL + ' SELECT ' + cDistinct;

    if Trim(FFields) <> '' then
    begin
        aSQL := aSQL + FFields;
    end
    else
    begin
        aSQL := aSQL + aFields;
    end;

    aSQL := aSQL + ' FROM ' + aClassName;

    if Trim(FJoin) <> '' then
        aSQL := aSQL + ' ' + FJoin + ' ';

    if Trim(FWhere) <> '' then
        aSQL := aSQL + ' WHERE ' + FWhere;

    if Trim(FGroupBy) <> '' then
        aSQL := aSQL + ' GROUP BY ' + FGroupBy;

    if Trim(FOrderBy) <> '' then
        aSQL := aSQL + ' ORDER BY ' + FOrderBy;
end;

function TSimpleSQL<T>.SelectId(var aSQL: String): iSimpleSQL<T>;
var
    aFields, aClassName, aKey: String;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).Fields(aFields).TableName(aClassName).PrimaryKey(aKey, True);

    aSQL := aSQL + ' SELECT ' + aFields;
    aSQL := aSQL + ' FROM ' + aClassName;

    if Trim(FWhere) <> '' then
        aSQL := aSQL + ' WHERE ' + FWhere
    else
        aSQL := aSQL + ' WHERE ' + aKey + ' = '

    //aSQL := aSQL + ' WHERE ' + aWhere;
end;

function TSimpleSQL<T>.Update(var aSQL: String; var aValue: String; const alistFieldsNotRequest: TList<String>): iSimpleSQL<T>;
var
    ClassName, aUpdate, aWhere: String;
begin
    Result := Self;
    TSimpleRTTI<T>.New(FInstance).TableName(ClassName).Update(aUpdate, alistFieldsNotRequest).Where(aWhere).PrimaryKeyValue(aValue);

    if aUpdate.Trim.IsEmpty = False then
    begin
        aSQL := aSQL + 'UPDATE ' + ClassName;
        aSQL := aSQL + ' SET ' + aUpdate;
        aSQL := aSQL + ' WHERE ' + aWhere;
    end;
end;

function TSimpleSQL<T>.Where(aSQL: String): iSimpleSQL<T>;
begin
    Result := Self;
    FWhere := aSQL;
end;

end.
