unit SimpleDAOSQLAttribute;

interface

uses
    SimpleInterface, System.Classes;

Type
    TSimpleDAOSQLAttribute<T: class, constructor> = class(TInterfacedObject, iSimpleDAOSQLAttribute<T>)
    private
        [weak]
        FParent: iSimpleDAO<T>;
        FFields: String;
        FWhere: String;
        FOrderBy: String;
        FGroupBy: String;
        FJoin: String;
    public
        constructor Create(Parent: iSimpleDAO<T>);
        destructor Destroy; override;
        class function New(Parent: iSimpleDAO<T>): iSimpleDAOSQLAttribute<T>;
        function Fields(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function Where(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function WhereIn(aField, aValue: String): iSimpleDAOSQLAttribute<T>; overload;
        function OrderBy(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function GroupBy(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function Join(aSQL: String): iSimpleDAOSQLAttribute<T>; overload;
        function Join: String; overload;
        function Clear: iSimpleDAOSQLAttribute<T>;
        function Fields: String; overload;
        function Where: String; overload;
        function OrderBy: String; overload;
        function GroupBy: String; overload;
        function &End: iSimpleDAO<T>;
        function PrimaryKey(aPKBanco: Boolean): String; overload;
        function Empresa: String; overload;
        function DeletCampo(aPKBanco: Boolean): String; overload;
        function FieldRecnoDelet(aFieldDoBanco: Boolean): String; overload;
        function OrderByTable: String; overload;
        function TableName: String;
    end;

implementation

uses
    System.SysUtils, SimpleRTTI, clsFuncoes;

{ TSimpleDAOSQLAttribute<T> }
function TSimpleDAOSQLAttribute<T>.Empresa: String;
var
    entity: T;
begin
    entity := T.Create;
    TSimpleRTTI<T>.New(entity).Empresa(Result);
    FreeAndNil(entity);
end;

function TSimpleDAOSQLAttribute<T>.&End: iSimpleDAO<T>;
begin
    Result := FParent;
end;

function TSimpleDAOSQLAttribute<T>.FieldRecnoDelet(aFieldDoBanco: Boolean): String;
var
    entity: T;
begin
    entity := T.Create;
    TSimpleRTTI<T>.New(entity).FieldRecnoDelet(Result, aFieldDoBanco);
    FreeAndNil(entity);
end;

function TSimpleDAOSQLAttribute<T>.Fields: String;
begin
    Result := FFields;
end;

function TSimpleDAOSQLAttribute<T>.GroupBy: String;
begin
    Result := FGroupBy;
end;

function TSimpleDAOSQLAttribute<T>.Join: String;
begin
    Result := FJoin;
end;

function TSimpleDAOSQLAttribute<T>.Join(aSQL: String): iSimpleDAOSQLAttribute<T>;
begin
    Result := Self;
    if Trim(aSQL) <> '' then
        FJoin := FJoin + ' ' + aSQL;
end;

function TSimpleDAOSQLAttribute<T>.GroupBy(aSQL: String): iSimpleDAOSQLAttribute<T>;
begin
    Result := Self;
    if Trim(aSQL) <> '' then
        FGroupBy := FGroupBy + ' ' + aSQL;
end;

function TSimpleDAOSQLAttribute<T>.Clear: iSimpleDAOSQLAttribute<T>;
begin
    Result := Self;
    FFields := '';
    FWhere := '';
    FOrderBy := '';
    FGroupBy := '';
    FJoin := '';
end;

constructor TSimpleDAOSQLAttribute<T>.Create(Parent: iSimpleDAO<T>);
begin
    FParent := Parent;
end;

function TSimpleDAOSQLAttribute<T>.DeletCampo(aPKBanco: Boolean): String;
var
    entity: T;
begin
    entity := T.Create;
    TSimpleRTTI<T>.New(entity).DeletCampo(Result, aPKBanco);
    FreeAndNil(entity);
end;

destructor TSimpleDAOSQLAttribute<T>.Destroy;
begin
    inherited;
end;

function TSimpleDAOSQLAttribute<T>.Fields(aSQL: String): iSimpleDAOSQLAttribute<T>;
begin
    Result := Self;
    if Trim(aSQL) <> '' then
        FFields := FFields + ' ' + aSQL;
end;

class function TSimpleDAOSQLAttribute<T>.New(Parent: iSimpleDAO<T>): iSimpleDAOSQLAttribute<T>;
begin
    Result := Self.Create(Parent);
end;

function TSimpleDAOSQLAttribute<T>.OrderBy: String;
begin
    Result := FOrderBy;
end;

function TSimpleDAOSQLAttribute<T>.OrderByTable: String;
var
    entity: T;
begin
    entity := T.Create;
    TSimpleRTTI<T>.New(entity).OrderBy(Result);
    FreeAndNil(entity);
end;

function TSimpleDAOSQLAttribute<T>.PrimaryKey(aPKBanco: Boolean): string;
var
    entity: T;
begin
    entity := T.Create;
    TSimpleRTTI<T>.New(entity).PrimaryKey(Result, aPKBanco);
    FreeAndNil(entity);
end;

function TSimpleDAOSQLAttribute<T>.TableName: String;
var
    entity: T;
begin
    entity := T.Create;
    TSimpleRTTI<T>.New(entity).TableName(Result);
    FreeAndNil(entity);
end;

function TSimpleDAOSQLAttribute<T>.OrderBy(aSQL: String): iSimpleDAOSQLAttribute<T>;
begin
    Result := Self;
    if Trim(aSQL) <> '' then
        FOrderBy := FOrderBy + ' ' + aSQL;
end;

function TSimpleDAOSQLAttribute<T>.Where(aSQL: String): iSimpleDAOSQLAttribute<T>;
begin
    Result := Self;
    if Trim(aSQL) <> '' then
    begin
        if not FWhere.Trim.IsEmpty then
        begin
            if (LowerCase(Copy(aSQL, 1, 5)) <> ' and ') and (LowerCase(Copy(aSQL, 1, 4)) <> 'and ') and (LowerCase(Copy(aSQL, 1, 4)) <> ' or ') and (LowerCase(Copy(aSQL, 1, 3)) <> 'or ') then
                aSQL := ' AND ' + aSQL;
        end
        else
        begin
            if (LowerCase(Copy(aSQL, 1, 5)) = ' and ') then
                aSQL := Copy(aSQL, 6, Length(aSQL))
            else if (LowerCase(Copy(aSQL, 1, 4)) = 'and ') then
                aSQL := Copy(aSQL, 5, Length(aSQL))
            else if (LowerCase(Copy(aSQL, 1, 4)) = ' or ') then
                aSQL := Copy(aSQL, 5, Length(aSQL))
            else if (LowerCase(Copy(aSQL, 1, 3)) = 'or ') then
                aSQL := Copy(aSQL, 4, Length(aSQL));
        end;

        FWhere := FWhere + ' ' + aSQL;
    end;
end;

function TSimpleDAOSQLAttribute<T>.Where: String;
begin
    Result := FWhere;
end;

function TSimpleDAOSQLAttribute<T>.WhereIn(aField, aValue: String): iSimpleDAOSQLAttribute<T>;
var
    s: String;
    i: Integer;
begin
    s := '';
    for i := 1 to 1000000000 do
    begin
        if Trim(TFuncoes.TextoCopiar(aValue, i, '|')).IsEmpty then
            Break;

        if s.Trim.IsEmpty then
            s := QuotedStr(TFuncoes.TextoCopiar(aValue, i, '|'))
        else
            s := s + ',' + QuotedStr(TFuncoes.TextoCopiar(aValue, i, '|'));
    end;

    if not FWhere.Trim.IsEmpty then
        s := ' AND ' + aField + ' IN (' + s + ')'
    else
        s := aField + ' IN (' + s + ')';
    Where(s);
end;

end.
