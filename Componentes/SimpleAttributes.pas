unit SimpleAttributes;

interface

uses
    System.RTTI, System.Variants, System.Classes;

type
    Tabela = class(TCustomAttribute)
        private
            FNameTable: string;
            FApi: string;
            FXmlIndiceUnico: String;
        public
            constructor Create(aName, aApi, aXmlIndiceUnico: string);
            property NameTable: string read FNameTable;
            property Api: string read FApi;
            property XmlIndiceUnico: String read FXmlIndiceUnico;
    end;

    Campo = class(TCustomAttribute)
        private
            FName: string;
            FOpcoes: string;
            FDescricao: String;
            FValorPadrao: String;
        public
            Constructor Create(aName, aOpcoes, aDescricao, aValorPadrao: string);
            property Name: string read FName;
            property Opcoes: string read FOpcoes;
            property Descricao: String read FDescricao;
            property ValorPadrao: String read FValorPadrao;
    end;

    CampoSQL = class(TCustomAttribute)
        private
            FSelect: string;
        public
            Constructor Create(aSql: string);
            property Select: string read FSelect;
    end;

    OrderByTable = class(TCustomAttribute)
        private
            FOrderByString: string;
        public
            Constructor Create(aOrderBy: string);
            property OrderByString: string read FOrderByString;
    end;

    PK = class(TCustomAttribute)
    end;

    FK = class(TCustomAttribute)
    end;

    NotNull = class(TCustomAttribute)
    end;

    Ignore = class(TCustomAttribute)
    end;

    NotAlter = class(TCustomAttribute)
    end;

    AutoInc = class(TCustomAttribute)
    end;

    NumberOnly = class(TCustomAttribute)
    end;

    BooleanOnly = class(TCustomAttribute)
    end;

    EmpresaCampo = class(TCustomAttribute)
    end;

    DeleteCampo = class(TCustomAttribute)
    end;

    RecnoDelCampo = class(TCustomAttribute)
    end;

    Cryptography = class(TCustomAttribute)
    end;

    NotRepeat = class(TCustomAttribute)
    end;

    DataTOTVS = class(TCustomAttribute)
    end;

    NotMostrarGrid = class(TCustomAttribute)
    end;

    ReadOnlySomenteLeitura = class(TCustomAttribute)
    end;

    XmlAlteracaoPorRecLock = class(TCustomAttribute)
    end;

    XmlFiltro = class(TCustomAttribute)
    end;

    CampoVirtual = class(TCustomAttribute)
        private
            FSqlString: String;
            procedure SetSqlString(const Value: string);
        public
            Constructor Create(aSql: string);
            property SqlString: string read FSqlString write SetSqlString;
    end;

    // Informa se o Campo é Blob (varbinary).
    Blob = class(TCustomAttribute)
    end;

    // Bind = class(TCustomAttribute)
    // private
    // FField: String;
    // procedure SetField(const Value: String);
    // public
    // constructor Create(aField: String);
    // property Field: String read FField write SetField;
    // end;

    // Display = class(TCustomAttribute)
    // private
    // FName: string;
    // public
    // constructor Create(const aName: string);
    // property Name: string read FName write FName;
    // end;

    FormatAtt = class(TCustomAttribute)
        private
            FMaxSize: integer;
            FPrecision: integer;
            // FMask: string;
            // FMinSize: integer;
        public
            property MaxSize: integer read FMaxSize write FMaxSize;
            // property MinSize: integer read FMinSize write FMinSize;
            property Precision: integer read FPrecision write FPrecision;
            // property Mask: string read FMask write FMask;
            // function GetNumericMask: string;
            constructor Create(const aSize: integer; const aPrecision: integer = 0); overload;
            // constructor Create(const aMask: string); overload;
            // constructor Create(const aRange: array of integer); overload;
    end;

    // Relationship = class abstract(TCustomAttribute)
    // private
    // FEntityName: string;
    // public
    // constructor Create(const aEntityName: string);
    // property EntityName: string read FEntityName write FEntityName;
    // end;
    //
    // HasOne = class(Relationship)
    // end;
    //
    // BelongsTo = class(Relationship)
    // end;
    //
    // HasMany = class(Relationship)
    // end;
    //
    // BelongsToMany = class(Relationship)
    // end;

implementation

uses
    clsFuncoes;

// { Bind }
//
// constructor Bind.Create(aField: String);
// begin
// FField := aField;
// end;
//
// procedure Bind.SetField(const Value: String);
// begin
// FField := Value;
// end;

{ Tabela }

constructor Tabela.Create(aName, aApi, aXmlIndiceUnico: string);
begin
    FNameTable := aName;
    FApi := aApi;
    FXmlIndiceUnico:= aXmlIndiceUnico;
end;

{ Campo_ }

constructor Campo.Create(aName, aOpcoes, aDescricao, aValorPadrao: string);
begin
    FName := aName;
    FOpcoes := aOpcoes;
    FDescricao := aDescricao;
    FValorPadrao := aValorPadrao;
end;

{ Display }

// constructor Display.Create(const aName: string);
// begin
// FName := aName;
// end;

{ Formato }

constructor FormatAtt.Create(const aSize, aPrecision: integer);
begin
    FMaxSize := aSize;
    FPrecision := aPrecision;
end;

// constructor Format.Create(const aMask: string);
// begin
// FMask := aMask;
// end;

// constructor Format.Create(const aRange: array of integer);
// begin
// FMinSize := aRange[0];
// FMaxSize := aRange[High(aRange)];
// end;

// function Format.GetNumericMask: string;
// var
// sTamanho, sPrecisao: string;
// begin
// sTamanho := StringOfChar('0', FMaxSize - FPrecision);
// sPrecisao := StringOfChar('0', FPrecision);
//
// Result := sTamanho + '.' + sPrecisao;
// end;

{ Relationship }

// constructor Relationship.Create(const aEntityName: string);
// begin
// FEntityName := aEntityName;
// end;

{ CampoVirtual }

constructor CampoVirtual.Create(aSql: string);
begin
    FSqlString := aSql;
end;

procedure CampoVirtual.SetSqlString(const Value: string);
begin
    FSqlString := Value;
    if Pos('010', FSqlString) > 0 then
        TFuncoes.TextoReplace(FSqlString, '010', TFuncoes.EmpresaCodigo + '0');
end;

{ CampoSQL }

constructor CampoSQL.Create(aSql: string);
begin
    FSelect := aSql;
end;

{ OrderBy }

constructor OrderByTable.Create(aOrderBy: string);
begin
    FOrderByString := aOrderBy;
end;

end.
