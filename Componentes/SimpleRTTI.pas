{$A8,B-,C+,D+,E-,F-,G+,H+,I+,J-,K-,L+,M-,N-,O+,P+,Q-,R-,S-,T-,U-,V+,W-,X+,Y+,Z1}
{$MINSTACKSIZE $00004000}
{$MAXSTACKSIZE $00100000}
{$IMAGEBASE $00400000}
{$WARN SYMBOL_DEPRECATED ON}
{$WARN SYMBOL_LIBRARY ON}
{$WARN SYMBOL_PLATFORM ON}
{$WARN SYMBOL_EXPERIMENTAL ON}
{$WARN UNIT_LIBRARY ON}
{$WARN UNIT_PLATFORM ON}
{$WARN UNIT_DEPRECATED ON}
{$WARN UNIT_EXPERIMENTAL ON}
{$WARN HRESULT_COMPAT ON}
{$WARN HIDING_MEMBER ON}
{$WARN HIDDEN_VIRTUAL ON}
{$WARN GARBAGE ON}
{$WARN BOUNDS_ERROR ON}
{$WARN ZERO_NIL_COMPAT ON}
{$WARN STRING_CONST_TRUNCED ON}
{$WARN FOR_LOOP_VAR_VARPAR ON}
{$WARN TYPED_CONST_VARPAR ON}
{$WARN ASG_TO_TYPED_CONST ON}
{$WARN CASE_LABEL_RANGE ON}
{$WARN FOR_VARIABLE ON}
{$WARN CONSTRUCTING_ABSTRACT ON}
{$WARN COMPARISON_FALSE ON}
{$WARN COMPARISON_TRUE ON}
{$WARN COMPARING_SIGNED_UNSIGNED ON}
{$WARN COMBINING_SIGNED_UNSIGNED ON}
{$WARN UNSUPPORTED_CONSTRUCT ON}
{$WARN FILE_OPEN ON}
{$WARN FILE_OPEN_UNITSRC ON}
{$WARN BAD_GLOBAL_SYMBOL ON}
{$WARN DUPLICATE_CTOR_DTOR ON}
{$WARN INVALID_DIRECTIVE ON}
{$WARN PACKAGE_NO_LINK ON}
{$WARN PACKAGED_THREADVAR ON}
{$WARN IMPLICIT_IMPORT ON}
{$WARN HPPEMIT_IGNORED ON}
{$WARN NO_RETVAL ON}
{$WARN USE_BEFORE_DEF ON}
{$WARN FOR_LOOP_VAR_UNDEF ON}
{$WARN UNIT_NAME_MISMATCH ON}
{$WARN NO_CFG_FILE_FOUND ON}
{$WARN IMPLICIT_VARIANTS ON}
{$WARN UNICODE_TO_LOCALE ON}
{$WARN LOCALE_TO_UNICODE ON}
{$WARN IMAGEBASE_MULTIPLE ON}
{$WARN SUSPICIOUS_TYPECAST ON}
{$WARN PRIVATE_PROPACCESSOR ON}
{$WARN UNSAFE_TYPE OFF}
{$WARN UNSAFE_CODE OFF}
{$WARN UNSAFE_CAST OFF}
{$WARN OPTION_TRUNCATED ON}
{$WARN WIDECHAR_REDUCED ON}
{$WARN DUPLICATES_IGNORED ON}
{$WARN UNIT_INIT_SEQ ON}
{$WARN LOCAL_PINVOKE ON}
{$WARN MESSAGE_DIRECTIVE ON}
{$WARN TYPEINFO_IMPLICITLY_ADDED ON}
{$WARN RLINK_WARNING ON}
{$WARN IMPLICIT_STRING_CAST ON}
{$WARN IMPLICIT_STRING_CAST_LOSS ON}
{$WARN EXPLICIT_STRING_CAST OFF}
{$WARN EXPLICIT_STRING_CAST_LOSS OFF}
{$WARN CVT_WCHAR_TO_ACHAR ON}
{$WARN CVT_NARROWING_STRING_LOST ON}
{$WARN CVT_ACHAR_TO_WCHAR ON}
{$WARN CVT_WIDENING_STRING_LOST ON}
{$WARN NON_PORTABLE_TYPECAST ON}
{$WARN XML_WHITESPACE_NOT_ALLOWED ON}
{$WARN XML_UNKNOWN_ENTITY ON}
{$WARN XML_INVALID_NAME_START ON}
{$WARN XML_INVALID_NAME ON}
{$WARN XML_EXPECTED_CHARACTER ON}
{$WARN XML_CREF_NO_RESOLVE ON}
{$WARN XML_NO_PARM ON}
{$WARN XML_NO_MATCHING_PARM ON}
{$WARN IMMUTABLE_STRINGS OFF}
unit SimpleRTTI;

interface

uses
    SimpleInterface,
    System.Generics.Collections,
    System.RTTI,
    System.NetEncoding,
    Data.DB,
    Data.SqlTimSt,
    Data.FmtBcd,
    TypInfo,
    System.Classes,
    System.SysUtils,
    System.JSON,
    Datasnap.DBClient,
    clsEnumeradores;

Type
    ESimpleRTTI = Exception;
    EDataSetConverterException = class(Exception);

    TSimpleRTTI<T: class, constructor> = class(TInterfacedObject, iSimpleRTTI<T>)
        private
            FInstance: T;
            _linterno: Boolean;
            function __FloatFormat(aValue: String): Currency;
            procedure CriarDataSet(var pDataSet: TClientDataSet);
            function BooleanFieldToType(const booleanField: TBooleanField): TBooleanFieldType;
            function BooleanToJSON(const value: Boolean): TJSONValue;
            function DataSetFieldToType(const dataSetField: TDataSetField): TDataSetFieldType;
            function DateToISODate(const date: TDateTime): string;
            function DateTimeToISOTimeStamp(const dateTime: TDateTime): string;
            function PegaValor(pPropRtti: TRttiProperty; var pDeuErro: Boolean; pForXml: Boolean = False; pTratarObrigatorio: Boolean = False): String;
        public
            constructor Create(aInstance: T);
            destructor Destroy; override;
            class function New(aInstance: T): iSimpleRTTI<T>;

            function TableName(var aTableName: String): iSimpleRTTI<T>;
            function TableApi(var aTableAPi: String): iSimpleRTTI<T>;
            function TabelaXmlIndiceUnico(var pXmlIndiceUnico: String): iSimpleRTTI<T>;
            function TabelaXmlAlteracaoPorRecLock: Boolean;
            function OrderBy(var aOrderBy: String): iSimpleRTTI<T>;
            // function ClassName(var aClassName: String): iSimpleRTTI<T>;
            function Empresa(var aEmpresa: String): iSimpleRTTI<T>;

            // Campos
            function Fields(var aFields: String; pForXml: Boolean = False; pForXmlTag: String = ''): iSimpleRTTI<T>;
            function FieldsForXml_PUT_POST(var aFields: String; const alistFieldsForUpdate: TList<String>): iSimpleRTTI<T>;
            function DictionaryFields(var aDictionary: TDictionary<string, variant>): iSimpleRTTI<T>;
            function DictionaryTypeFields(var aDictionary: TDictionary<string, TFieldType>): iSimpleRTTI<T>;
            function ListFields(var List: TList<String>): iSimpleRTTI<T>;
            function PrimaryKey(var aPK: String; aPKBanco: Boolean; pForXml: Boolean = False): iSimpleRTTI<T>;
            function PrimaryKeyValue(var aValeu: String): iSimpleRTTI<T>;
            function DeletCampo(var aCampoDelete: String; aaCampoDeleteBanco: Boolean): iSimpleRTTI<T>;
            function FieldRecnoDelet(var aFieldRecnoDelet: String; aFieldDoBanco: Boolean): iSimpleRTTI<T>;
            function FieldFiltro(var pListFiltro: String): iSimpleRTTI<T>;
            // function FieldList(var pList: TList<string>; aFieldDoBanco: Boolean): iSimpleRTTI<T>;
            procedure PegaListaDeCampos(var aLista: TList<string>);

            // Persistencia
            function Insert(var aInsert: String; var pDeuErro: Boolean): iSimpleRTTI<T>;
            function Select(var aSelect: String; pTopSelect: Integer = 5000; pWithNolock: Boolean = True; pForXml: Boolean = False): iSimpleRTTI<T>;
            // function Param(var aParam: String): iSimpleRTTI<T>;
            function Where(var aWhere: String): iSimpleRTTI<T>;
            function Update(var aUpdate: String; const alistFieldsNotRequest: TList<String>): iSimpleRTTI<T>; overload;
            function Update(var aUpdate: String; const alistFieldsNotRequest: TList<String>; var pDeuErro: Boolean; pForXml: Boolean = False; pTratarObrigatorio: Boolean = True)
                : iSimpleRTTI<T>; overload;

            // Conversoes
            function DataSetToEntityList(aDataSet: TDataSet; var aList: TObjectList<T>): iSimpleRTTI<T>; overload;
            function DataSetToEntityList(aDataSet: TClientDataSet; var aList: TObjectList<T>): Boolean; overload;
            function DataSetToEntity(aDataSet: TDataSet; var aEntity: T): iSimpleRTTI<T>; overload;
            function DataSetToEntity(aDataSet: TClientDataSet; var aEntity: T): Boolean; overload;
            function DataSetToJSONArray(dataSet: TDataSet; const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean = False): TJSONArray;
            function DataSetToJSONObject(dataSet: TDataSet; const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean = False): TJSONObject;

            procedure JsonArrayToDataSet(const pJarray: TJSONArray; var pDataSet: TClientDataSet);
            procedure JsonArrayToObjectList(const pJarray: TJSONArray; var pList: TObjectList<T>);
            procedure EntityToDataSet(pEntity: T; var pDataSet: TClientDataSet);
            procedure EntityInsertToDataSet(pEntity: T; var pDataSet: TClientDataSet);
            procedure EntityDataStringToData(var pEntity: T);
            function EntityToString(pEntity: T): String;
            function JsonStringPToJsonArray(pJsonString: String; var pJsonArray: TJSONArray): Boolean;

            // Validacoes
            procedure FieldsNotRequest(ajObj: TJSONObject; var aListFieldsNotReq: TList<String>);
            function ValidarCampo(): Boolean; overload;
//            function ValidarCampo(var pErro: ISIATDRespostaPadrao): Boolean; overload;
            function CarregarValorPadrao(var aEntity: T): Boolean; overload;
//            function CarregarValorPadrao(var pErro: ISIATDRespostaPadrao; var aEntity: T): Boolean; overload;
            function XmlTratamento(var aEntity: T): Boolean;

            //
            procedure FreeLista(var pList: TObjectList<T>);
    end;

implementation

uses
    SimpleAttributes,
    Variants,
    SimpleRTTIHelper,
    System.UITypes,
    Vcl.StdCtrls,
    Vcl.ComCtrls,
    REST.JSON,
    clsFuncoes, uCore;

{ TSimpleRTTI }

function TSimpleRTTI<T>.__FloatFormat(aValue: String): Currency;
begin
    while Pos('.', aValue) > 0 do
        delete(aValue, Pos('.', aValue), 1);

    Result := StrToCurr(aValue);
end;

function TSimpleRTTI<T>.BooleanFieldToType(const booleanField: TBooleanField): TBooleanFieldType;
const
    DESC_BOOLEAN_FIELD_TYPE: array [TBooleanFieldType] of string = ('Unknown', 'Boolean', 'Integer');
var
    index: Integer;
    origin: string;
begin
    Result := bfUnknown;
    origin := Trim(booleanField.origin);
    for index := Ord(Low(TBooleanFieldType)) to Ord(High(TBooleanFieldType)) do
        if (LowerCase(DESC_BOOLEAN_FIELD_TYPE[TBooleanFieldType(index)]) = LowerCase(origin)) then
            Exit(TBooleanFieldType(index));
end;

function TSimpleRTTI<T>.BooleanToJSON(const value: Boolean): TJSONValue;
begin
    if value then
        Result := TJSONTrue.Create
    else
        Result := TJSONFalse.Create;
end;

function TSimpleRTTI<T>.CarregarValorPadrao(var aEntity: T): Boolean;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    cValor: string;
    cOpcoes: string;
    value: TValue;
    cOpcao: String;
    cAux: String;
begin
    Result := True;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.Tem<Campo> then
            begin
                cValor := prpRtti.ValorPadrao;

                if cValor.Trim.IsEmpty = False then
                begin
                    if Pos('DATAATUAL', UpperCase(cValor)) > 0 then
                    begin
                        if Trim(TFuncoes.TextoCopiar(cValor, 2, '(')) <> ')' then
                        begin
                            cValor := TFuncoes.DataFormatar(TFuncoes.DataAtual(StrToIntDef(Trim(TFuncoes.TextoCopiar(cValor, 2, '(')), 0)), df_DataParaString);
                        end
                        else
                        begin
                            cValor := TFuncoes.DataAtual(True);
                        end;
                    end;

                    if Pos('HORAATUAL', UpperCase(cValor)) > 0 then
                    begin
                        cValor := TFuncoes.HoraAtual;
                    end;

                    if Pos('FILIALLOGADA', UpperCase(cValor)) > 0 then
                    begin
                        // cValor := TFuncoes.FilialCodigo;
                    end;

                    cOpcoes := prpRtti.CampoOpcoes;
                    if not cOpcoes.Trim.IsEmpty then
                    begin
                        cOpcao := '';
                        for var i := 1 to Length(cOpcoes) do
                        begin
                            cAux := TFuncoes.TextoCopiar(cOpcoes, i, '|');
                            cAux := TFuncoes.TextoCopiar(cAux, 1, '=');
                            if cAux <> '' then
                            begin
                                cOpcao := cOpcao + cAux + '|';
                            end;
                        end;

                        if Pos(cValor, cOpcao) <= 0 then
                        begin
                            Result := False;
                            LogWrite('Campo com valor inválido: ' + prpRtti.Name + ' Valor: ' + cValor + ' Permitido: ' + cOpcoes);
                        end;
                    end;

                    value := cValor;
                    case prpRtti.PropertyType.TypeKind of
                        tkInteger, tkInt64:
                            begin
                                if prpRtti.GetValue(Pointer(aEntity)).ToString.Trim.IsEmpty = False then
                                    cValor := prpRtti.GetValue(Pointer(aEntity)).ToString;

                                value := StrToIntDef(cValor, 0);
                            end;
                        tkChar:
                            ;
                        tkEnumeration:
                            ;
                        tkFloat:
                            begin
                                if prpRtti.GetValue(Pointer(aEntity)).ToString.Trim.IsEmpty = False then
                                    cValor := prpRtti.GetValue(Pointer(aEntity)).ToString;
                                value := strtoCurrDef(cValor, 0);
                            end;
                        tkSet:
                            ;
                        tkClass:
                            ;
                        tkMethod:
                            ;
                        tkVariant:
                            ;
                        tkArray:
                            ;
                        tkRecord:
                            ;
                        tkInterface:
                            ;
                        tkDynArray:
                            ;
                        tkClassRef:
                            ;
                        tkPointer:
                            ;
                        tkProcedure:
                            ;
                    else
                        begin
                            if prpRtti.GetValue(Pointer(aEntity)).ToString.Trim.IsEmpty = False then
                            begin
                                cValor := prpRtti.GetValue(Pointer(aEntity)).ToString;
                                value := cValor;
                            end;
                        end;
                    end;
                    prpRtti.SetValue(Pointer(aEntity), value);
                end;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

//function TSimpleRTTI<T>.CarregarValorPadrao(var pErro: ISIATDRespostaPadrao;
//  var aEntity: T): Boolean;
//begin
//    Result := TSimpleRTTI<T>.New(FInstance).CarregarValorPadrao(aEntity);
//end;

// function TSimpleRTTI<T>.ClassName(var aClassName: String): iSimpleRTTI<T>;
// var
// Info: PTypeInfo;
// ctxRtti: TRttiContext;
// typRtti: TRttiType;
// begin
// Result := Self;
// Info := System.TypeInfo(T);
// ctxRtti := TRttiContext.Create;
// try
// typRtti := ctxRtti.GetType(Info);
// aClassName := Copy(typRtti.Name, 2, Length(typRtti.Name));
// finally
// ctxRtti.Free;
// end;
// end;

constructor TSimpleRTTI<T>.Create(aInstance: T);
begin
    _linterno := False;
    if aInstance = nil then
    begin
        aInstance := T.Create;
        _linterno := True;
    end;
    FInstance := aInstance;
end;

procedure TSimpleRTTI<T>.CriarDataSet(var pDataSet: TClientDataSet);
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    cCampoNome: String;
    cOrderBy: string;
    i: Integer;
    cIndice: string;
    cCampoIndice: String;
    iPos: Integer;
begin
    pDataSet := TClientDataSet.Create(nil);
    pDataSet.Close;
    pDataSet.FieldDefs.Clear;

    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;

    try
        try
            typRtti := ctxRtti.GetType(Info);
            if typRtti.Tem<OrderByTable> then
                cOrderBy := typRtti.GetAttribute<OrderByTable>.OrderByString;
            for prpRtti in typRtti.GetProperties do
            begin
                cCampoNome := prpRtti.FieldName;

                if prpRtti.EhCampo = False then
                    Continue;

                if not cCampoNome.Trim.IsEmpty then
                begin
                    case prpRtti.PropertyType.TypeKind of
                        tkUnknown, tkString, tkWChar, tkLString, tkWString, tkUString:
                            begin
                                pDataSet.FieldDefs.Add(cCampoNome, ftString, prpRtti.GetAttribute<FormatAtt>.MaxSize);
                            end;
                        tkInteger, tkInt64:
                            pDataSet.FieldDefs.Add(cCampoNome, ftInteger);
                        tkEnumeration:
                            begin
                                pDataSet.FieldDefs.Add(cCampoNome, ftString, 4000);
                            end;
                        tkFloat:
                            pDataSet.FieldDefs.Add(cCampoNome, ftCurrency);
                        tkDynArray:
                            begin

                            end
                    else
                        begin
                            if prpRtti.Tem<FormatAtt> then
                                pDataSet.FieldDefs.Add(cCampoNome, ftString, prpRtti.GetAttribute<FormatAtt>.MaxSize)
                            else
                                pDataSet.FieldDefs.Add(cCampoNome, ftString, 1);
                        end;
                    end;
                end;
            end;
            pDataSet.CreateDataSet;

            for prpRtti in typRtti.GetProperties do
            begin
                cCampoNome := prpRtti.FieldName;

                if prpRtti.EhCampo = False then
                    Continue;

                case prpRtti.PropertyType.TypeKind of
                    tkDynArray:
                        begin

                        end
                else
                    begin
                        pDataSet.FieldByName(cCampoNome).DisplayLabel := prpRtti.FieldDescricao;

                        if prpRtti.Tem<NotMostrarGrid> then
                            pDataSet.FieldByName(cCampoNome).Visible := False;
                    end;
                end;
            end;

            if cOrderBy.Trim.IsEmpty = False then
            begin
                cIndice := '';
                for i := 1 to 20 do
                begin
                    cCampoIndice := TFuncoes.TextoCopiar(cOrderBy, i, ';');
                    if Pos('.', cCampoIndice) > 0 then
                        cCampoIndice := Copy(cCampoIndice, Pos('.', cCampoIndice) + 1, Length(cCampoIndice));
                    if not cCampoIndice.Trim.IsEmpty then
                    begin
                        iPos := Pos(' DESC', cCampoIndice);
                        if iPos > 0 then
                            cCampoIndice := Trim(Copy(cCampoIndice, 1, iPos));

                        with pDataSet.IndexDefs.AddIndexDef do
                        begin
                            Name := cCampoIndice;
                            Fields := cCampoIndice;
                            if iPos > 0 then
                                Options := [ixDescending, ixCaseInsensitive];
                        end;

                        if cIndice = '' then
                            cIndice := cCampoIndice
                        else
                            cIndice := cIndice + ';' + cCampoIndice;
                    end
                    else
                        Break;
                end;

                if cIndice <> '' then
                    pDataSet.IndexFieldNames := cIndice;
            end;
        except
            on E: Exception do
            begin
                // LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.CriarDataSet');
                LogWrite(E.Message);
                // LogWriteLinhaFinal;
                try
                    if pDataSet <> nil then
                        FreeAndNil(pDataSet);
                except
                    on E: Exception do
                    begin
                        pDataSet := nil;
                    end;
                end;
            end;
        end;

    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.DataSetToEntity(aDataSet: TDataSet; var aEntity: T): iSimpleRTTI<T>;
var
    Field: TField;
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    // Info: PTypeInfo;
    value: TValue;
begin
    Result := Self;
    // Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    if aEntity = nil then
        aEntity := T.Create;
    try
        for Field in aDataSet.Fields do
        begin
            typRtti := ctxRtti.GetType(aEntity.ClassInfo);
            for prpRtti in typRtti.GetProperties do
            begin
                if LowerCase(prpRtti.FieldName) = LowerCase(Field.DisplayName) then
                begin
                    value := Field.AsString;
                    case prpRtti.PropertyType.TypeKind of
                        tkUnknown, tkString, tkWChar, tkLString, tkWString, tkUString:
                            value := Field.AsString;
                        tkInteger, tkInt64:
                            value := Field.AsInteger;
                        tkChar:
                            ;
                        tkEnumeration:
                            ;
                        tkFloat:
                            value := Field.AsFloat;
                        tkSet:
                            ;
                        tkClass:
                            ;
                        tkMethod:
                            ;
                        tkVariant:
                            ;
                        tkArray:
                            ;
                        tkRecord:
                            ;
                        tkInterface:
                            ;
                        tkDynArray:
                            ;
                        tkClassRef:
                            ;
                        tkPointer:
                            ;
                        tkProcedure:
                            ;
                    end;
                    prpRtti.SetValue(Pointer(aEntity), value);
                end;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.DataSetFieldToType(const dataSetField: TDataSetField): TDataSetFieldType;
const
    DESC_DATASET_FIELD_TYPE: array [TDataSetFieldType] of string = ('Unknown', 'JSONObject', 'JSONArray');
var
    index: Integer;
    origin: string;
begin
    Result := dfUnknown;
    origin := Trim(dataSetField.origin);
    for index := Ord(Low(TDataSetFieldType)) to Ord(High(TDataSetFieldType)) do
        if (LowerCase(DESC_DATASET_FIELD_TYPE[TDataSetFieldType(index)]) = LowerCase(origin)) then
            Exit(TDataSetFieldType(index));
end;

function TSimpleRTTI<T>.DataSetToEntity(aDataSet: TClientDataSet; var aEntity: T): Boolean;
var
    Field: TField;
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    value: TValue;
    cCampoRtti: string;
begin
    Result := False;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        try
            for Field in aDataSet.Fields do
            begin
                typRtti := ctxRtti.GetType(Info);
                for prpRtti in typRtti.GetProperties do
                begin
                    cCampoRtti := prpRtti.FieldName;
                    if LowerCase(cCampoRtti) = LowerCase(Field.FieldName) then
                    begin
                        value := Field.AsString;
                        case prpRtti.PropertyType.TypeKind of
                            tkUnknown, tkString, tkWChar, tkLString, tkWString, tkUString:
                                value := Field.AsString;
                            tkInteger, tkInt64:
                                value := Field.AsInteger;
                            tkChar:
                                ;
                            tkEnumeration:
                                ;
                            tkFloat:
                                value := Field.AsFloat;
                            tkSet:
                                ;
                            tkClass:
                                ;
                            tkMethod:
                                ;
                            tkVariant:
                                ;
                            tkArray:
                                ;
                            tkRecord:
                                ;
                            tkInterface:
                                ;
                            tkDynArray:
                                ;
                            tkClassRef:
                                ;
                            tkPointer:
                                ;
                            tkProcedure:
                                ;
                        end;
                        prpRtti.SetValue(Pointer(aEntity), value);
                    end;
                end;
            end;
            Result := True;
        except
            on E: Exception do
            begin
                // LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.DataSetToEntity');
                LogWrite(E.Message);
                // LogWriteLinhaFinal;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.DataSetToEntityList(aDataSet: TClientDataSet; var aList: TObjectList<T>): Boolean;
var
    Field: TField;
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    value: TValue;
    cCampoRtti: String;
begin
    Result := False;
    aList.Clear;
    try
        try
            while not aDataSet.Eof do
            begin
                aList.Add(T.Create);
                Info := System.TypeInfo(T);
                ctxRtti := TRttiContext.Create;
                try
                    for Field in aDataSet.Fields do
                    begin
                        typRtti := ctxRtti.GetType(Info);
                        for prpRtti in typRtti.GetProperties do
                        begin
                            cCampoRtti := prpRtti.FieldName;
                            if LowerCase(cCampoRtti) = LowerCase(Field.FieldName) then
                            begin
                                Field.DisplayLabel := prpRtti.Name;
                                value := Field.AsString;
                                case prpRtti.PropertyType.TypeKind of
                                    tkUnknown, tkString, tkWChar, tkLString, tkWString, tkUString:
                                        value := Field.AsString;
                                    tkInteger, tkInt64:
                                        value := Field.AsInteger;
                                    tkChar:
                                        ;
                                    tkEnumeration:
                                        ;
                                    tkFloat:
                                        value := Field.AsFloat;
                                    tkSet:
                                        ;
                                    tkClass:
                                        ;
                                    tkMethod:
                                        ;
                                    tkVariant:
                                        ;
                                    tkArray:
                                        ;
                                    tkRecord:
                                        ;
                                    tkInterface:
                                        ;
                                    tkDynArray:
                                        ;
                                    tkClassRef:
                                        ;
                                    tkPointer:
                                        ;
                                    tkProcedure:
                                        ;
                                end;
                                prpRtti.SetValue(Pointer(aList[Pred(aList.Count)]), value);
                            end;
                        end;
                    end;
                finally
                    ctxRtti.Free;
                end;
                aDataSet.Next;
            end;
            aDataSet.First;
            Result := True;

        except
            on E: Exception do
            begin
                LogWrite('Erro ao converter dataset em lista de objetos - DataSetToEntityList!');
                LogWrite(E.Message);
            end;
        end;
    finally

    end;
end;

function TSimpleRTTI<T>.DataSetToJSONArray(dataSet: TDataSet; const aKeysIsEntity, AKeysInLowerCase: Boolean): TJSONArray;
var
    bookMark: TBookmark;
begin
    Result := nil;
    if Assigned(dataSet) and (not dataSet.IsEmpty) then
        try
            Result := TJSONArray.Create;
            bookMark := dataSet.bookMark;
            dataSet.First;
            while not dataSet.Eof do
            begin
                Result.AddElement(DataSetToJSONObject(dataSet, aKeysIsEntity, AKeysInLowerCase));
                dataSet.Next;
            end;
        finally
            if dataSet.BookmarkValid(bookMark) then
                dataSet.GotoBookmark(bookMark);
            dataSet.FreeBookmark(bookMark);
        end;
end;

function TSimpleRTTI<T>.DataSetToJSONObject(dataSet: TDataSet; const aKeysIsEntity, AKeysInLowerCase: Boolean): TJSONObject;
var
    i: Integer;
    key: string;
    timeStamp: TSQLTimeStamp;
    nestedDataSet: TDataSet;
    dft: TDataSetFieldType;
    bft: TBooleanFieldType;
    ms: TMemoryStream;
    ss: TStringStream;
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := nil;
    try
        Info := System.TypeInfo(T);
        ctxRtti := TRttiContext.Create;
        typRtti := ctxRtti.GetType(Info);
        if Assigned(dataSet) and (not dataSet.IsEmpty) then
        begin
            Result := TJSONObject.Create;
            for i := 0 to Pred(dataSet.FieldCount) do
            begin
                key := dataSet.Fields[i].FieldName;
                prpRtti := nil;

                if aKeysIsEntity then
                begin
                    for prpRtti in typRtti.GetProperties do
                    begin
                        if LowerCase(prpRtti.FieldName) = LowerCase(key) then
                        begin
                            key := prpRtti.Name;
                            Break;
                        end;
                    end;
                end;

                if AKeysInLowerCase then
                    key := AnsiLowerCase(key);

                case dataSet.Fields[i].DataType of
                    TFieldType.ftBoolean:
                        begin
                            bft := BooleanFieldToType(TBooleanField(dataSet.Fields[i]));
                            case bft of
                                bfUnknown, bfBoolean:
                                    Result.AddPair(key, BooleanToJSON(dataSet.Fields[i].AsBoolean));
                                bfInteger:
                                    Result.AddPair(key, TJSONNumber.Create(dataSet.Fields[i].AsInteger));
                            end;
                        end;
                    TFieldType.ftInteger, TFieldType.ftSmallint, TFieldType.ftShortint:
                        Result.AddPair(key, TJSONNumber.Create(dataSet.Fields[i].AsInteger));
                    TFieldType.ftLargeint:
                        Result.AddPair(key, TJSONNumber.Create(dataSet.Fields[i].AsLargeInt));
                    TFieldType.ftSingle, TFieldType.ftFloat:
                        begin
                            if prpRtti <> nil then
                            begin
                                if prpRtti.Tem<FormatAtt> then
                                begin
                                    if prpRtti.GetAttribute<FormatAtt>.Precision > 0 then
                                        Result.AddPair(key, TJSONNumber.Create(dataSet.Fields[i].AsFloat))
                                    else
                                        Result.AddPair(key, TJSONNumber.Create(dataSet.Fields[i].AsInteger));
                                end
                                else
                                    Result.AddPair(key, TJSONNumber.Create(dataSet.Fields[i].AsFloat));
                            end
                            else
                            begin
                                Result.AddPair(key, TJSONNumber.Create(dataSet.Fields[i].AsFloat));
                            end;
                        end;
                    ftString, ftWideString, ftMemo, ftWideMemo:
                        Result.AddPair(key, TJSONString.Create(dataSet.Fields[i].AsWideString));
                    TFieldType.ftDate:
                        begin
                            if not dataSet.Fields[i].IsNull then
                                Result.AddPair(key, TJSONString.Create(DateToISODate(dataSet.Fields[i].AsDateTime)))
                            else
                                Result.AddPair(key, TJSONNull.Create);
                        end;
                    TFieldType.ftTimeStamp, TFieldType.ftDateTime:
                        begin
                            if not dataSet.Fields[i].IsNull then
                                Result.AddPair(key, TJSONString.Create(DateTimeToISOTimeStamp(dataSet.Fields[i].AsDateTime)))
                            else
                                Result.AddPair(key, TJSONNull.Create);
                        end;
                    TFieldType.ftTime:
                        begin
                            if not dataSet.Fields[i].IsNull then
                            begin
                                timeStamp := dataSet.Fields[i].AsSQLTimeStamp;
                                Result.AddPair(key, TJSONString.Create(SQLTimeStampToStr('hh:nn:ss', timeStamp)));
                            end
                            else
                                Result.AddPair(key, TJSONNull.Create);
                        end;
                    TFieldType.ftCurrency:
                        begin
                            if not dataSet.Fields[i].IsNull then
                                Result.AddPair(key, TJSONString.Create(FormatCurr('0.00##', dataSet.Fields[i].AsCurrency)))
                            else
                                Result.AddPair(key, TJSONNull.Create);
                        end;
                    TFieldType.ftFMTBcd, TFieldType.ftBCD:
                        begin
                            if not dataSet.Fields[i].IsNull then
                            begin
                                if round(frac(BcdToDouble(dataSet.Fields[i].AsBcd)) * 100) > 0 then
                                    Result.AddPair(key, TJSONNumber.Create(BcdToDouble(dataSet.Fields[i].AsBcd)))
                                else
                                    Result.AddPair(key, TJSONNumber.Create(BcdToInt64(dataSet.Fields[i].AsBcd)))
                            end
                            else
                                Result.AddPair(key, TJSONNull.Create);
                        end;
                    TFieldType.ftDataSet:
                        begin
                            dft := DataSetFieldToType(TDataSetField(dataSet.Fields[i]));
                            nestedDataSet := TDataSetField(dataSet.Fields[i]).nestedDataSet;
                            case dft of
                                dfJSONObject:
                                    Result.AddPair(key, DataSetToJSONObject(nestedDataSet, aKeysIsEntity));
                                dfJSONArray:
                                    Result.AddPair(key, DataSetToJSONArray(nestedDataSet, aKeysIsEntity));
                            end;
                        end;
                    TFieldType.ftGraphic, TFieldType.ftBlob, TFieldType.ftStream:
                        begin
                            ms := TMemoryStream.Create;
                            try
                                TBlobField(dataSet.Fields[i]).SaveToStream(ms);
                                ms.Position := 0;
                                ss := TStringStream.Create;
                                try
                                    TNetEncoding.Base64.Encode(ms, ss);
                                    Result.AddPair(key, TJSONString.Create(ss.DataString));
                                finally
                                    ss.Free;
                                end;
                            finally
                                ms.Free;
                            end;
                        end;
                    TFieldType.ftAutoInc:
                        begin
                            Result.AddPair(key, TJSONNumber.Create(dataSet.Fields[i].AsInteger));
                        end
                else
                    raise EDataSetConverterException.CreateFmt('Cannot find type for field "%s"', [key]);
                end;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.DateTimeToISOTimeStamp(const dateTime: TDateTime): string;
var
    fs: TFormatSettings;
begin
    fs.TimeSeparator := ':';
    Result := FormatDateTime('yyyy-mm-dd hh:nn:ss', dateTime, fs);
end;

function TSimpleRTTI<T>.DateToISODate(const date: TDateTime): string;
begin
    Result := FormatDateTime('YYYY-MM-DD', date);
end;

function TSimpleRTTI<T>.DataSetToEntityList(aDataSet: TDataSet; var aList: TObjectList<T>): iSimpleRTTI<T>;
var
    Field: TField;
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    value: TValue;
begin
    Result := Self;
    aList.Clear;
    while not aDataSet.Eof do
    begin
        aList.Add(T.Create);
        Info := System.TypeInfo(T);
        ctxRtti := TRttiContext.Create;
        try
            for Field in aDataSet.Fields do
            begin
                typRtti := ctxRtti.GetType(Info);
                for prpRtti in typRtti.GetProperties do
                begin
                    if LowerCase(prpRtti.FieldName) = LowerCase(Field.FieldName) then
                    begin
                        Field.DisplayLabel := prpRtti.Name;
                        value := Field.AsString;
                        case prpRtti.PropertyType.TypeKind of
                            tkUnknown, tkString, tkWChar, tkLString, tkWString, tkUString:
                                value := Field.AsString;
                            tkInteger, tkInt64:
                                value := Field.AsInteger;
                            tkChar:
                                ;
                            tkEnumeration:
                                ;
                            tkFloat:
                                value := Field.AsFloat;
                            tkSet:
                                ;
                            tkClass:
                                ;
                            tkMethod:
                                ;
                            tkVariant:
                                ;
                            tkArray:
                                ;
                            tkRecord:
                                ;
                            tkInterface:
                                ;
                            tkDynArray:
                                ;
                            tkClassRef:
                                ;
                            tkPointer:
                                ;
                            tkProcedure:
                                ;
                        end;
                        prpRtti.SetValue(Pointer(aList[Pred(aList.Count)]), value);
                    end;
                end;
            end;
        finally
            ctxRtti.Free;
        end;
        aDataSet.Next;
    end;
    aDataSet.First;
end;

function TSimpleRTTI<T>.DeletCampo(var aCampoDelete: String; aaCampoDeleteBanco: Boolean): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    aCampoDelete := '';
    try
        typRtti := ctxRtti.GetType(Info);

        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.IsDelete then
                if aaCampoDeleteBanco then
                    aCampoDelete := prpRtti.FieldName
                else
                    aCampoDelete := prpRtti.Name;
        end;
    finally
        ctxRtti.Free;
    end;
end;

destructor TSimpleRTTI<T>.Destroy;
begin
    if _linterno then
    begin
        try
            if FInstance <> nil then
                FreeAndNil(FInstance);
        except
        end;
    end;
    inherited;
end;

function TSimpleRTTI<T>.DictionaryFields(var aDictionary: TDictionary<string, variant>): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.IsIgnore then
                Continue;

            if not prpRtti.EhCampo then
                Continue;

            if prpRtti.Tem<CampoVirtual> then
                Continue;

            case prpRtti.PropertyType.TypeKind of
                tkInteger, tkInt64:
                    begin
                        if prpRtti.EhChaveEstrangeira then
                        begin
                            if prpRtti.GetValue(Pointer(FInstance)).AsInteger = 0 then
                                aDictionary.Add(prpRtti.FieldName, Null)
                            else
                                aDictionary.Add(prpRtti.FieldName, prpRtti.GetValue(Pointer(FInstance)).AsInteger);
                        end
                        else
                            aDictionary.Add(prpRtti.FieldName, prpRtti.GetValue(Pointer(FInstance)).AsInteger);
                    end;
                tkFloat:
                    begin
                        if prpRtti.GetValue(Pointer(FInstance)).TypeInfo = TypeInfo(TDateTime) then
                        begin
                            if prpRtti.GetValue(Pointer(FInstance)).AsExtended = 0 then
                                aDictionary.Add(prpRtti.FieldName, Null)
                            else
                                aDictionary.Add(prpRtti.FieldName, StrToDateTime(prpRtti.GetValue(Pointer(FInstance)).ToString));
                        end
                        else if prpRtti.GetValue(Pointer(FInstance)).TypeInfo = TypeInfo(TDate) then
                            aDictionary.Add(prpRtti.FieldName, StrToDate(prpRtti.GetValue(Pointer(FInstance)).ToString))
                        else if prpRtti.GetValue(Pointer(FInstance)).TypeInfo = TypeInfo(TTime) then
                            aDictionary.Add(prpRtti.FieldName, StrToTime(prpRtti.GetValue(Pointer(FInstance)).ToString))
                        else
                            aDictionary.Add(prpRtti.FieldName, __FloatFormat(prpRtti.GetValue(Pointer(FInstance)).ToString));
                    end;
                tkWChar, tkLString, tkWString, tkUString, tkString:
                    aDictionary.Add(prpRtti.FieldName, prpRtti.GetValue(Pointer(FInstance)).AsString);
                tkVariant:
                    aDictionary.Add(prpRtti.FieldName, prpRtti.GetValue(Pointer(FInstance)).AsVariant);
            else
                aDictionary.Add(prpRtti.FieldName, prpRtti.GetValue(Pointer(FInstance)).AsString);
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.DictionaryTypeFields(var aDictionary: TDictionary<string, TFieldType>): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.IsIgnore then
                Continue;

            if not prpRtti.EhCampo then
                Continue;

            if prpRtti.Tem<CampoVirtual> then
                Continue;

            case prpRtti.PropertyType.TypeKind of
                tkInteger, tkInt64:
                    begin
                    end;
                tkFloat:
                    begin
                        if prpRtti.GetValue(Pointer(FInstance)).TypeInfo = TypeInfo(TDateTime) then
                            aDictionary.Add(prpRtti.FieldName, TFieldType.ftDateTime)
                        else if prpRtti.GetValue(Pointer(FInstance)).TypeInfo = TypeInfo(TDate) then
                            aDictionary.Add(prpRtti.FieldName, TFieldType.ftDate)
                        else if prpRtti.GetValue(Pointer(FInstance)).TypeInfo = TypeInfo(TTime) then
                            aDictionary.Add(prpRtti.FieldName, TFieldType.ftTime)
                    end;
                tkWChar, tkLString, tkWString, tkUString:
                    ;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.Empresa(var aEmpresa: String): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    aEmpresa := '';
    try
        typRtti := ctxRtti.GetType(Info);

        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.EhEmpresa then
            begin
                aEmpresa := prpRtti.FieldName;
                Break;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

procedure TSimpleRTTI<T>.EntityDataStringToData(var pEntity: T);
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    cCampoNome: String;
    JSON: TJson;
begin

    ctxRtti := TRttiContext.Create;

    JSON := nil;
    try
        try
            if pEntity <> nil then
            begin
                JSON := TJson.Create;

                typRtti := ctxRtti.GetType(pEntity.ClassInfo);
                for prpRtti in typRtti.GetProperties do
                begin
                    cCampoNome := prpRtti.FieldName;
                    if not cCampoNome.Trim.IsEmpty then
                    begin
                        // Pega e trata valor
                        case prpRtti.PropertyType.TypeKind of
                            tkWChar, tkLString, tkWString, tkUString, tkString:
                                begin
                                    if prpRtti.Tem<DataTOTVS> then
                                        prpRtti.SetValue(Pointer(pEntity), TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(pEntity)).AsString, df_StringParaData));
                                end;
                            tkVariant:
                                if prpRtti.Tem<DataTOTVS> then
                                    prpRtti.SetValue(Pointer(pEntity), TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(pEntity)).AsString, df_StringParaData));

                        else
                            begin
                                if prpRtti.Tem<DataTOTVS> then
                                    prpRtti.SetValue(Pointer(pEntity), TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(pEntity)).AsString, df_StringParaData));
                            end;
                        end;
                        // pDataSet.Fieldbyname(cCampoNome).DisplayLabel := prpRtti.FieldDescricao;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWrite(Self.QualifiedClassName + '.EntityDataStringToData');
                LogWrite(E.Message);
            end;
        end;

    finally
        ctxRtti.Free;
        try
            if JSON <> nil then
                FreeAndNil(JSON);
        except
        end;
    end;
end;

procedure TSimpleRTTI<T>.EntityInsertToDataSet(pEntity: T; var pDataSet: TClientDataSet);
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    cCampoNome: String;
    JSON: TJson;
begin

    ctxRtti := TRttiContext.Create;

    JSON := nil;
    try
        try
            if pDataSet = nil then
                CriarDataSet(pDataSet);

            if pDataSet = nil then
                Exit;

            if pEntity <> nil then
            begin
                JSON := TJson.Create;
                pDataSet.Insert();

                typRtti := ctxRtti.GetType(pEntity.ClassInfo);
                for prpRtti in typRtti.GetProperties do
                begin
                    cCampoNome := prpRtti.FieldName;
                    if not cCampoNome.Trim.IsEmpty then
                    begin

                        // Pega e trata valor
                        case prpRtti.PropertyType.TypeKind of
                            tkInteger, tkInt64:
                                begin
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsInteger := prpRtti.GetValue(Pointer(pEntity)).AsInteger;
                                    // TFloatField(pDataSet.FieldByName(cCampoNome)).DisplayFormat := '###,###,##0';
                                end;
                            tkFloat:
                                begin
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsFloat := prpRtti.GetValue(Pointer(pEntity)).AsCurrency;
                                    TFloatField(pDataSet.FieldByName(cCampoNome)).DisplayFormat := '###,###,##0.' + TFuncoes.TextoReplicar(prpRtti.GetAttribute<FormatAtt>.Precision, '0');
                                end;
                            tkWChar, tkLString, tkWString, tkUString, tkString:
                                begin
                                    if prpRtti.Tem<DataTOTVS> then
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsString := TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(pEntity)).AsString, df_StringParaData)
                                    else
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(pEntity)).AsString;
                                end;
                            tkVariant:
                                pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(pEntity)).AsString;
                            tkEnumeration:
                                begin
                                    if prpRtti.Tem<BooleanOnly> then
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsBoolean := prpRtti.GetValue(Pointer(pEntity)).AsBoolean
                                    else
                                        try
                                            pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(pEntity)).ToString;
                                        except
                                            pDataSet.FieldList.FieldByName(cCampoNome).AsVariant := prpRtti.GetValue(Pointer(pEntity)).AsVariant;
                                        end;
                                end;
                            tkDynArray:
                                begin

                                end;
                        else
                            begin
                                if typRtti.Tem<DataTOTVS> then
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsString := TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(pEntity)).AsString, df_StringParaData)
                                else
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(pEntity)).AsString;
                            end;
                        end;
                        // pDataSet.Fieldbyname(cCampoNome).DisplayLabel := prpRtti.FieldDescricao;
                    end;
                end;
                pDataSet.Post;

                pDataSet.First;
            end;
        except
            on E: Exception do
            begin
                LogWrite(Self.QualifiedClassName + '.EntityInsertToDataSet');
                LogWrite(E.Message);
                try
                    if pDataSet <> nil then
                        FreeAndNil(pDataSet);
                except
                end;
            end;
        end;

    finally
        ctxRtti.Free;
        try
            if JSON <> nil then
                FreeAndNil(JSON);
        except
        end;
    end;
end;

procedure TSimpleRTTI<T>.EntityToDataSet(pEntity: T; var pDataSet: TClientDataSet);
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    cCampoNome: String;
    JSON: TJson;
begin

    ctxRtti := TRttiContext.Create;

    JSON := nil;
    try
        try
            CriarDataSet(pDataSet);

            if pDataSet = nil then
                Exit;

            if pEntity <> nil then
            begin
                JSON := TJson.Create;
                pDataSet.Insert();

                typRtti := ctxRtti.GetType(pEntity.ClassInfo);
                for prpRtti in typRtti.GetProperties do
                begin
                    cCampoNome := prpRtti.FieldName;
                    if not cCampoNome.Trim.IsEmpty then
                    begin

                        // Pega e trata valor
                        case prpRtti.PropertyType.TypeKind of
                            tkInteger, tkInt64:
                                begin
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsInteger := prpRtti.GetValue(Pointer(pEntity)).AsInteger;
                                    // TFloatField(pDataSet.FieldByName(cCampoNome)).DisplayFormat := '###,###,##0';
                                end;
                            tkFloat:
                                begin
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsFloat := prpRtti.GetValue(Pointer(pEntity)).AsCurrency;
                                    TFloatField(pDataSet.FieldByName(cCampoNome)).DisplayFormat := '###,###,##0.' + TFuncoes.TextoReplicar(prpRtti.GetAttribute<FormatAtt>.Precision, '0');
                                end;
                            tkWChar, tkLString, tkWString, tkUString, tkString:
                                begin
                                    if prpRtti.Tem<DataTOTVS> then
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsString := TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(pEntity)).AsString, df_StringParaData)
                                    else
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(pEntity)).AsString;
                                end;
                            tkVariant:
                                pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(pEntity)).AsString;
                            tkEnumeration:
                                begin
                                    if prpRtti.Tem<BooleanOnly> then
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsBoolean := prpRtti.GetValue(Pointer(pEntity)).AsBoolean
                                    else
                                        try
                                            pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(pEntity)).ToString;
                                        except
                                            pDataSet.FieldList.FieldByName(cCampoNome).AsVariant := prpRtti.GetValue(Pointer(pEntity)).AsVariant;
                                        end;
                                end;
                            tkDynArray:
                                begin

                                end;
                        else
                            begin
                                if typRtti.Tem<DataTOTVS> then
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsString := TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(pEntity)).AsString, df_StringParaData)
                                else
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(pEntity)).AsString;
                            end;
                        end;
                        // pDataSet.Fieldbyname(cCampoNome).DisplayLabel := prpRtti.FieldDescricao;
                    end;
                end;
                pDataSet.Post;

                pDataSet.First;
            end;
        except
            on E: Exception do
            begin
                LogWrite(Self.QualifiedClassName + '.EntityToDataSet');
                LogWrite(E.Message);
                try
                    FreeAndNil(pDataSet);
                except
                end;

            end;
        end;

    finally
        ctxRtti.Free;
        try
            if JSON <> nil then
                FreeAndNil(JSON);
        except
        end;
    end;
end;

function TSimpleRTTI<T>.EntityToString(pEntity: T): String;
var
    oJSON: TJson;
begin
    Result := '';
    oJSON := nil;
    try
        try
            oJSON := TJson.Create;
            Result := oJSON.ObjectToJsonString(pEntity);
        except
            on E: Exception do
            begin
                LogWrite('Erro ao converter TSimpleRTTI<T>.EntityToString');
                LogWrite(E.Message);
            end;
        end;
    finally
        try
            if oJSON <> nil then
                FreeAndNil(oJSON);
        except
        end;
    end;
end;

function TSimpleRTTI<T>.FieldFiltro(var pListFiltro: String): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    lDeuErro: Boolean;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    pListFiltro := '';
    try
        typRtti := ctxRtti.GetType(Info);

        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.isXmlFiltro then
            begin
                pListFiltro := pListFiltro + '<' + prpRtti.FieldName + '>' + Self.PegaValor(prpRtti, lDeuErro, True, False) + '</' + prpRtti.FieldName + '>';
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

// function TSimpleRTTI<T>.FieldList(var pList: TList<string>; aFieldDoBanco: Boolean): iSimpleRTTI<T>;
// var
// ctxRtti: TRttiContext;
// typRtti: TRttiType;
// prpRtti: TRttiProperty;
// Info: PTypeInfo;
// begin
// Result := Self;
// Info := System.TypeInfo(T);
// ctxRtti := TRttiContext.Create;
// pList := TList<string>.Create;
// try
// typRtti := ctxRtti.GetType(Info);
//
// for prpRtti in typRtti.GetProperties do
// begin
// if aFieldDoBanco then
// pList.Add(prpRtti.FieldName)
// else
// pList.Add(prpRtti.Name);
// end;
// finally
// ctxRtti.Free;
// end;
// end;

function TSimpleRTTI<T>.FieldRecnoDelet(var aFieldRecnoDelet: String; aFieldDoBanco: Boolean): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    aFieldRecnoDelet := '';
    try
        typRtti := ctxRtti.GetType(Info);

        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.Tem<RecnoDelCampo> then
            begin
                if aFieldDoBanco then
                    aFieldRecnoDelet := prpRtti.FieldName
                else
                    aFieldRecnoDelet := prpRtti.Name;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.Fields(var aFields: String; pForXml: Boolean = False; pForXmlTag: String = ''): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    cCampo: String;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            cCampo := prpRtti.FieldName;
            if (cCampo = 'D_E_L_E_T_') and (pForXml) then
                cCampo := 'DELET';
            if prpRtti.EhCampo then
            begin
                if not prpRtti.IsIgnore then
                begin
                    if prpRtti.EhCampoVirtual then
                    begin
                        if pForXml = False then
                        begin
                            if prpRtti.CampoVirtualSql.Trim.IsEmpty then
                            begin
                                if prpRtti.Tem<NumberOnly> then
                                    aFields := aFields + ('0') + ' as ' + cCampo + ', '
                                else
                                    aFields := aFields + QuotedStr('') + ' as ' + cCampo + ', ';
                            end
                            else
                                aFields := aFields + prpRtti.CampoVirtualSql + ' as ' + cCampo + ', '
                        end;
                    end
                    else if prpRtti.Tem<Cryptography> then
                    begin
                        if pForXml then
                        begin
                            aFields := aFields + '<' + pForXmlTag + '>' + cCampo + '</' + pForXmlTag + '>';
                        end
                        else
                        begin
                            aFields := aFields + '[dbo].[fcriptografia](' + cCampo + ', ''N'') AS ' + cCampo + ', ';
                        end;
                    end
                    else if prpRtti.Tem<CampoSQL> then
                    begin
                        if pForXml = False then
                        begin
                            aFields := aFields + prpRtti.GetAttribute<CampoSQL>.Select + ' AS ' + cCampo + ', ';
                        end;
                    end
                    else if pForXml then
                    begin
                        aFields := aFields + '<' + pForXmlTag + '>' + cCampo + '</' + pForXmlTag + '>';
                    end
                    else
                    begin
                        aFields := aFields + cCampo + ', ';
                    end;
                end;
            end;
        end;
    finally
        if pForXml = False then
            aFields := Copy(aFields, 0, Length(aFields) - 2) + ' ';
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.FieldsForXml_PUT_POST(var aFields: String; const alistFieldsForUpdate: TList<String>): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    cCampo: String;
    lDeuErro: Boolean;
    lAchou: Boolean;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    aFields := '';
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            cCampo := prpRtti.FieldName;
            lAchou := False;

            if (cCampo = 'D_E_L_E_T_') then
                cCampo := 'DELET';

            if prpRtti.EhCampo = False then
                Continue;

            if prpRtti.IsIgnore then
                Continue;

            if prpRtti.EhCampoVirtual then
                Continue;

            if prpRtti.EhChavePrimaria then
                Continue;

            if prpRtti.isXmlFiltro then
                Continue;

            if alistFieldsForUpdate <> nil then
            begin
                for var i := 0 to alistFieldsForUpdate.Count - 1 do
                begin
                    if (alistFieldsForUpdate.Items[i] = prpRtti.FieldName) or (alistFieldsForUpdate.Items[i] = prpRtti.Name.Trim) then
                    begin
                        lAchou := True;
                        Break;
                    end;
                end;
            end;

            if lAchou then
                aFields := aFields + '<' + cCampo + '>' + Self.PegaValor(prpRtti, lDeuErro, True, False) + '</' + cCampo + '>';

        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.Insert(var aInsert: String; var pDeuErro: Boolean): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    cCampoPK, cCampos, cCamposValores, cValor: String;
    lAutoInc: Boolean;
    cTabela: string;
begin
    pDeuErro := False;
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    aInsert := '';
    lAutoInc := False;
    cCampoPK := '';
    cCampos := '';
    cCamposValores := '';

    TableName(cTabela);
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            if not prpRtti.EhCampo then
                Continue;

            // Pega e trata valor
            case prpRtti.PropertyType.TypeKind of
                tkInteger, tkInt64:
                    begin
                        cValor := IntToStr(prpRtti.GetValue(Pointer(FInstance)).AsInteger);
                    end;
                tkFloat:
                    begin
                        cValor := TFuncoes.NumerosGravar(prpRtti.GetValue(Pointer(FInstance)).ToString);
                    end;
                tkWChar, tkLString, tkWString, tkUString, tkString:
                    begin
                        if prpRtti.Tem<FormatAtt> then
                        begin
                            cValor := Copy(prpRtti.GetValue(Pointer(FInstance)).AsString, 1, prpRtti.GetAttribute<FormatAtt>.MaxSize);
                            cValor := QuotedStr(cValor);
                        end
                        else
                        begin
                            cValor := QuotedStr(prpRtti.GetValue(Pointer(FInstance)).AsString);
                        end;
                    end;
                tkVariant:
                    begin
                        if prpRtti.Tem<FormatAtt> then
                        begin
                            cValor := Copy(prpRtti.GetValue(Pointer(FInstance)).AsString, 1, prpRtti.GetAttribute<FormatAtt>.MaxSize);
                            cValor := QuotedStr(cValor);
                        end
                        else
                        begin
                            cValor := QuotedStr(prpRtti.GetValue(Pointer(FInstance)).AsString);
                        end;
                    end
            else
                begin
                    if prpRtti.Tem<FormatAtt> then
                    begin
                        cValor := Copy(prpRtti.GetValue(Pointer(FInstance)).AsString, 1, prpRtti.GetAttribute<FormatAtt>.MaxSize);
                        cValor := QuotedStr(cValor);
                    end
                    else
                    begin
                        cValor := QuotedStr(prpRtti.GetValue(Pointer(FInstance)).AsString);
                    end;
                end;
            end;

            if prpRtti.Tem<PK> then
            begin
                cCampoPK := prpRtti.FieldName;
                if prpRtti.IsAutoInc = False then
                    Continue;
            end;

            if prpRtti.IsAutoInc then
            begin
                lAutoInc := True;
                Continue;
            end;

            if prpRtti.IsIgnore then
                Continue;

            if prpRtti.Tem<CampoVirtual> then
                Continue;

            if prpRtti.IsNotNull then
            begin
                case prpRtti.PropertyType.TypeKind of
                    tkInteger, tkInt64:
                        begin
                            if prpRtti.GetValue(Pointer(FInstance)).AsInteger <= 0 then
                            begin
                                pDeuErro := True;
                                LogWrite('Campo obrigatório: ' + prpRtti.Name);
                            end;
                        end;
                    tkFloat:
                        begin
                            if prpRtti.GetValue(Pointer(FInstance)).AsCurrency <= 0 then
                            begin
                                pDeuErro := True;
                                LogWrite('Campo obrigatório: ' + prpRtti.Name);
                            end;
                        end;
                    tkWChar, tkLString, tkWString, tkUString, tkString:
                        begin
                            if prpRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                            begin
                                pDeuErro := True;
                                LogWrite('Campo obrigatório: ' + prpRtti.Name);
                            end;
                        end;
                    tkVariant:
                        if prpRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                        begin
                            pDeuErro := True;
                            LogWrite('Campo obrigatório: ' + prpRtti.Name);
                        end;
                else
                    if prpRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                    begin
                        pDeuErro := True;
                        LogWrite('Campo obrigatório: ' + prpRtti.Name);
                    end;
                end;
            end;

            if pDeuErro then
                Exit;

            // Monta Campos
            if cCampos.Trim.IsEmpty then
                cCampos := prpRtti.FieldName
            else
                cCampos := cCampos + ', ' + prpRtti.FieldName;

            // Monta Valores
            if prpRtti.Tem<Cryptography> then
                cValor := '[dbo].[fcriptografia](' + cValor + ', ''S'')';

            if cCamposValores.Trim.IsEmpty then
                cCamposValores := cValor
            else
                cCamposValores := cCamposValores + ', ' + cValor;
        end;

        if not lAutoInc then
        begin
            cCampos := cCampos + ',' + cCampoPK;
            cCamposValores := cCamposValores + ', @REC';

            aInsert := 'DECLARE @REC INT';
            aInsert := aInsert + ' SET @REC = (ISNULL((SELECT MAX(' + cCampoPK + ')+1 FROM ' + cTabela + ' WITH(NOLOCK)),1))';
        end;

        aInsert := aInsert + ' INSERT INTO ' + cTabela + '(' + cCampos + ')';
        aInsert := aInsert + ' VALUES(' + cCamposValores + ')';

        if lAutoInc then
        begin
            aInsert := aInsert + ' SELECT @@IDENTITY';
        end
        else
        begin
            aInsert := aInsert + ' SELECT @REC AS RECNO';
        end;
    finally
        ctxRtti.Free;
    end;
end;

procedure TSimpleRTTI<T>.JsonArrayToDataSet(const pJarray: TJSONArray; var pDataSet: TClientDataSet);
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    cCampoNome: String;
    i: Integer;
    JSON: TJson;
    entity: T;
begin

    ctxRtti := TRttiContext.Create;

    JSON := nil;
    entity := nil;
    try
        try
            CriarDataSet(pDataSet);

            if pDataSet = nil then
                Exit;

            if pJarray <> nil then
            begin
                JSON := TJson.Create;
                for i := 0 to pJarray.Count - 1 do
                begin
                    entity := JSON.JsonToObject<T>(TJSONObject(pJarray.Items[i]).Format(), []);
                    pDataSet.Insert();

                    typRtti := ctxRtti.GetType(entity.ClassInfo);
                    for prpRtti in typRtti.GetProperties do
                    begin
                        cCampoNome := prpRtti.FieldName;

                        if prpRtti.EhCampo = False then
                            Continue;

                        if not cCampoNome.Trim.IsEmpty then
                        begin

                            // Pega e trata valor
                            case prpRtti.PropertyType.TypeKind of
                                tkInteger, tkInt64:
                                    begin
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsInteger := prpRtti.GetValue(Pointer(entity)).AsInteger;
                                        // TFloatField(pDataSet.FieldByName(cCampoNome)).DisplayFormat := '###,###,##0';
                                    end;
                                tkFloat:
                                    begin
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsFloat := prpRtti.GetValue(Pointer(entity)).AsCurrency;
                                        TFloatField(pDataSet.FieldByName(cCampoNome)).DisplayFormat := '###,###,##0.' + TFuncoes.TextoReplicar(prpRtti.GetAttribute<FormatAtt>.Precision, '0');
                                    end;
                                tkWChar, tkLString, tkWString, tkUString, tkString:
                                    begin
                                        if prpRtti.Tem<DataTOTVS> then
                                            pDataSet.FieldList.FieldByName(cCampoNome).AsString := TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(entity)).AsString, df_StringParaData)
                                        else
                                            pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(entity)).AsString;
                                    end;
                                tkVariant:
                                    pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(entity)).AsString;
                                tkEnumeration:
                                    begin
                                        if prpRtti.Tem<BooleanOnly> then
                                            pDataSet.FieldList.FieldByName(cCampoNome).AsBoolean := prpRtti.GetValue(Pointer(entity)).AsBoolean
                                        else
                                            try
                                                pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(entity)).ToString;
                                            except
                                                pDataSet.FieldList.FieldByName(cCampoNome).AsVariant := prpRtti.GetValue(Pointer(entity)).AsVariant;
                                            end;
                                    end;
                                tkDynArray:
                                    begin

                                    end;
                            else
                                begin
                                    if typRtti.Tem<DataTOTVS> then
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsString := TFuncoes.DataFormatar(prpRtti.GetValue(Pointer(entity)).AsString, df_StringParaData)
                                    else
                                        pDataSet.FieldList.FieldByName(cCampoNome).AsString := prpRtti.GetValue(Pointer(entity)).AsString;
                                end;
                            end;
                            // pDataSet.Fieldbyname(cCampoNome).DisplayLabel := prpRtti.FieldDescricao;
                        end;
                    end;
                    pDataSet.Post;

                    if entity <> nil then
                        FreeAndNil(entity);
                end;

                pDataSet.First;
            end;
        except
            on E: Exception do
            begin
                // LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.JsonArrayToDataSet');
                LogWrite(E.Message);
                // LogWriteLinhaFinal;
                try
                    if pDataSet <> nil then
                        FreeAndNil(pDataSet);
                except
                    on E: Exception do
                        pDataSet := nil;
                end;
            end;
        end;

    finally
        ctxRtti.Free;
        try
            if JSON <> nil then
                FreeAndNil(JSON);
        except
        end;

        try
            if entity <> nil then
                FreeAndNil(entity);
        except
        end;
    end;
end;

procedure TSimpleRTTI<T>.JsonArrayToObjectList(const pJarray: TJSONArray; var pList: TObjectList<T>);
var
    // ctxRtti: TRttiContext;
    // typRtti: TRttiType;
    // prpRtti: TRttiProperty;
    // cCampoNome: String;
    i: Integer;
    JSON: TJson;
    // entity: T;
begin
    JSON := nil;
    try
        try
            if pJarray <> nil then
            begin
                pList := TObjectList<T>.Create;
                JSON := TJson.Create;
                for i := 0 to pJarray.Count - 1 do
                begin
                    pList.Add(JSON.JsonToObject<T>(TJSONObject(pJarray.Items[i]).Format(), []));

                end;
            end;
        except
            on E: Exception do
            begin
                // LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.JsonArrayToObjectList');
                LogWrite(E.Message);
                // LogWriteLinhaFinal;
            end;
        end;

    finally
        try
            if JSON <> nil then
                FreeAndNil(JSON);
        except
        end;
    end;
end;

function TSimpleRTTI<T>.JsonStringPToJsonArray(pJsonString: String; var pJsonArray: TJSONArray): Boolean;
// var
// oJobj: TJSONObject;
begin
    Result := False;
    pJsonArray := nil;
    // oJobj: nil;
    try
        try
            pJsonArray := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(pJsonString), 0) as TJSONArray;
            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('JsonStringPToJsonArray - Erro ao converter');
                LogWrite(pJsonString);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally

    end;
end;

procedure TSimpleRTTI<T>.FieldsNotRequest(ajObj: TJSONObject; var aListFieldsNotReq: TList<String>);
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    lAchouCampo: Boolean;
begin
    aListFieldsNotReq := nil;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            lAchouCampo := False;
            TFuncoes.GetForFieldValue(ajObj, prpRtti.FieldName, lAchouCampo);
            if not lAchouCampo then
                TFuncoes.GetForFieldValue(ajObj, prpRtti.Name, lAchouCampo);

            if not lAchouCampo then
            begin
                if aListFieldsNotReq = nil then
                    aListFieldsNotReq := TList<string>.Create;

                aListFieldsNotReq.Add(prpRtti.Name);
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

procedure TSimpleRTTI<T>.FreeLista(var pList: TObjectList<T>);
begin
    try
        if pList <> nil then
        begin
            // for var i := 0 to pList.Count - 1 do
            // if pList.Items[i] <> nil then
            // FreeAndNil(pList.Items[i]);
            //
            FreeAndNil(pList);
        end;
    except
    end;
end;

function TSimpleRTTI<T>.ListFields(var List: TList<String>): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := Self;
    if not Assigned(List) then
        List := TList<string>.Create;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            List.Add(prpRtti.FieldName);
        end;
    finally
        ctxRtti.Free;
    end;

end;

class function TSimpleRTTI<T>.New(aInstance: T): iSimpleRTTI<T>;
begin
    Result := Self.Create(aInstance);
end;

function TSimpleRTTI<T>.OrderBy(var aOrderBy: String): iSimpleRTTI<T>;
var
    vInfo: PTypeInfo;
    vCtxRtti: TRttiContext;
    vTypRtti: TRttiType;
begin
    Result := Self;
    aOrderBy := '';
    vInfo := System.TypeInfo(T);
    vCtxRtti := TRttiContext.Create;
    try
        vTypRtti := vCtxRtti.GetType(vInfo);
        if vTypRtti.Tem<OrderByTable> then
            aOrderBy := StringReplace(vTypRtti.GetAttribute<OrderByTable>.OrderByString, ';', ',', [rfReplaceAll]);
    finally
        vCtxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.Select(var aSelect: string; pTopSelect: Integer = 5000; pWithNolock: Boolean = True; pForXml: Boolean = False): iSimpleRTTI<T>;
var
    cCampos: String;
    cTabela: String;
    cWithNolock: String;
begin
    Result := Self;
    cCampos := '';
    cTabela := '';
    cWithNolock := '';
    try
        try
            if pWithNolock then
                cWithNolock := ' WITH(NOLOCK) ';

            Self.Fields(cCampos);

            if pForXml then
                cCampos := cCampos.Replace('D_E_L_E_T_', 'D_E_L_E_T_ AS DELET');

            if cCampos.Trim.IsEmpty = False then
            begin
                Self.TableName(cTabela);
                if pTopSelect = 0 then
                    aSelect := 'SELECT ' + cCampos + ' FROM ' + cTabela + cWithNolock
                else
                    aSelect := 'SELECT TOP ' + IntToStr(pTopSelect) + ' ' + cCampos + ' FROM ' + cTabela + cWithNolock;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Select');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally

    end;
end;

function TSimpleRTTI<T>.PegaValor(pPropRtti: TRttiProperty; var pDeuErro: Boolean; pForXml: Boolean = False; pTratarObrigatorio: Boolean = False): String;
begin
    Result := '';
    pDeuErro := False;
    try

        if not pPropRtti.EhCampo then
            Exit;

        // Pega e trata valor
        case pPropRtti.PropertyType.TypeKind of
            tkInteger, tkInt64:
                begin
                    Result := IntToStr(pPropRtti.GetValue(Pointer(FInstance)).AsInteger);
                end;
            tkFloat:
                begin
                    Result := TFuncoes.NumerosGravar(pPropRtti.GetValue(Pointer(FInstance)).ToString);
                end;
            tkWChar, tkLString, tkWString, tkUString, tkString:
                begin
                    if pPropRtti.Tem<FormatAtt> then
                    begin
                        Result := Copy(pPropRtti.GetValue(Pointer(FInstance)).AsString, 1, pPropRtti.GetAttribute<FormatAtt>.MaxSize);
                        if pForXml = False then
                            Result := QuotedStr(Result);
                    end
                    else
                    begin
                        Result := pPropRtti.GetValue(Pointer(FInstance)).AsString;
                        if pForXml = False then
                            Result := QuotedStr(Result);
                    end;
                end;
            tkVariant:
                begin
                    if pPropRtti.Tem<FormatAtt> then
                    begin
                        Result := Copy(pPropRtti.GetValue(Pointer(FInstance)).AsString, 1, pPropRtti.GetAttribute<FormatAtt>.MaxSize);
                        if pForXml = False then
                            Result := QuotedStr(Result);
                    end
                    else
                    begin
                        Result := pPropRtti.GetValue(Pointer(FInstance)).AsString;

                        if pForXml = False then
                            Result := QuotedStr(Result);
                    end;
                end
        else
            begin
                if pPropRtti.Tem<FormatAtt> then
                begin
                    Result := Copy(pPropRtti.GetValue(Pointer(FInstance)).AsString, 1, pPropRtti.GetAttribute<FormatAtt>.MaxSize);
                    if pForXml = False then
                        Result := QuotedStr(Result);
                end
                else
                begin
                    Result := pPropRtti.GetValue(Pointer(FInstance)).AsString;
                    if pForXml = False then
                        Result := QuotedStr(Result);
                end;
            end;
        end;

        if (pPropRtti.IsNotNull) and (pTratarObrigatorio) then
        begin
            case pPropRtti.PropertyType.TypeKind of
                tkInteger, tkInt64:
                    begin
                        if pPropRtti.GetValue(Pointer(FInstance)).AsInteger <= 0 then
                        begin
                            pDeuErro := True;
                            LogWrite('Campo obrigatório: ' + pPropRtti.Name);
                        end;
                    end;
                tkFloat:
                    begin
                        if pPropRtti.GetValue(Pointer(FInstance)).AsCurrency <= 0 then
                        begin
                            pDeuErro := True;
                            LogWrite('Campo obrigatório: ' + pPropRtti.Name);
                        end;
                    end;
                tkWChar, tkLString, tkWString, tkUString, tkString:
                    begin
                        if pPropRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                        begin
                            pDeuErro := True;
                            LogWrite('Campo obrigatório: ' + pPropRtti.Name);
                        end;
                    end;
                tkVariant:
                    if pPropRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                    begin
                        pDeuErro := True;
                        LogWrite('Campo obrigatório: ' + pPropRtti.Name);
                    end;
            else
                if pPropRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                begin
                    pDeuErro := True;
                    LogWrite('Campo obrigatório: ' + pPropRtti.Name);
                end;
            end;
        end;
    finally
    end;
end;

// function TSimpleRTTI<T>.Param(var aParam: String): iSimpleRTTI<T>;
// var
// ctxRtti: TRttiContext;
// typRtti: TRttiType;
// prpRtti: TRttiProperty;
// Info: PTypeInfo;
// begin
// Result := Self;
// Info := System.TypeInfo(T);
// ctxRtti := TRttiContext.Create;
// try
// typRtti := ctxRtti.GetType(Info);
// for prpRtti in typRtti.GetProperties do
// begin
// if not prpRtti.EhCampo then
// Continue;
//
// if prpRtti.IsIgnore then
// Continue;
//
// if (prpRtti.IsAutoInc) or (prpRtti.Tem<PK>) then
// Continue;
//
// if prpRtti.Tem<CampoVirtual> then
// Continue;
//
// aParam := aParam + ':' + prpRtti.FieldName + ', ';
// end;
// finally
// aParam := Copy(aParam, 0, Length(aParam) - 2) + ' ';
// ctxRtti.Free;
// end;
// end;

procedure TSimpleRTTI<T>.PegaListaDeCampos(var aLista: TList<string>);
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    aLista := nil;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            if aLista = nil then
                aLista := TList<string>.Create;

            aLista.Add(prpRtti.Name);
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.PrimaryKey(var aPK: String; aPKBanco: Boolean; pForXml: Boolean = False): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    lDeuErro: Boolean;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    aPK := '';
    try
        typRtti := ctxRtti.GetType(Info);

        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.EhChavePrimaria then
            begin
                if pForXml = False then
                begin
                    if aPKBanco then
                        aPK := prpRtti.FieldName
                    else
                        aPK := prpRtti.Name;
                    Break;
                end
                else
                begin
                    if prpRtti.isXmlFiltro = False then
                    begin
                        aPK := aPK + '<' + prpRtti.FieldName + '>' + Self.PegaValor(prpRtti, lDeuErro, pForXml, False) + '</' + prpRtti.FieldName + '>';
                    end;
                end;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.PrimaryKeyValue(var aValeu: String): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := Self;
    aValeu := '';
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);

        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.EhChavePrimaria then
            begin
                aValeu := IntToStr(prpRtti.GetValue(Pointer(FInstance)).AsInteger);
                Break;
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.TabelaXmlAlteracaoPorRecLock: Boolean;
var
    vInfo: PTypeInfo;
    vCtxRtti: TRttiContext;
    vTypRtti: TRttiType;
begin
    Result := False;
    vInfo := System.TypeInfo(T);
    vCtxRtti := TRttiContext.Create;
    try
        try
            vTypRtti := vCtxRtti.GetType(vInfo);
            Result := vTypRtti.Tem<XmlAlteracaoPorRecLock>;
        except
            on E: Exception do
        end;
    finally
        vCtxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.TabelaXmlIndiceUnico(var pXmlIndiceUnico: String): iSimpleRTTI<T>;
var
    vInfo: PTypeInfo;
    vCtxRtti: TRttiContext;
    vTypRtti: TRttiType;
begin
    Result := Self;
    pXmlIndiceUnico := '';
    vInfo := System.TypeInfo(T);
    vCtxRtti := TRttiContext.Create;
    try
        vTypRtti := vCtxRtti.GetType(vInfo);
        if vTypRtti.Tem<Tabela> then
            pXmlIndiceUnico := vTypRtti.GetAttribute<Tabela>.XmlIndiceUnico;
    finally
        vCtxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.TableApi(var aTableAPi: String): iSimpleRTTI<T>;
var
    vInfo: PTypeInfo;
    vCtxRtti: TRttiContext;
    vTypRtti: TRttiType;
begin
    Result := Self;
    aTableAPi := '';
    vInfo := System.TypeInfo(T);
    vCtxRtti := TRttiContext.Create;
    try
        vTypRtti := vCtxRtti.GetType(vInfo);
        if vTypRtti.Tem<Tabela> then
            aTableAPi := vTypRtti.GetAttribute<Tabela>.Api;
    finally
        vCtxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.TableName(var aTableName: String): iSimpleRTTI<T>;
var
    vInfo: PTypeInfo;
    vCtxRtti: TRttiContext;
    vTypRtti: TRttiType;
begin
    Result := Self;
    vInfo := System.TypeInfo(T);
    vCtxRtti := TRttiContext.Create;
    try
        vTypRtti := vCtxRtti.GetType(vInfo);
        if vTypRtti.Tem<Tabela> then
        begin
            aTableName := vTypRtti.GetAttribute<Tabela>.NameTable;
            if (Length(aTableName.Trim) = 3) or ((Length(aTableName.Trim) = 6) and (Pos('010', aTableName.Trim) > 0)) then
            begin
                if ((Length(aTableName.Trim) = 6) and (Pos('010', aTableName.Trim) > 0)) then
                    aTableName := Copy(aTableName.Trim, 1, 3) + TFuncoes.EmpresaCodigo + '0'
                else
                    aTableName := aTableName.Trim + TFuncoes.EmpresaCodigo + '0';
            end;
        end;

    finally
        vCtxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.Update(var aUpdate: String; const alistFieldsNotRequest: TList<String>; var pDeuErro: Boolean; pForXml: Boolean = False; pTratarObrigatorio: Boolean = True): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    cCamposValores, cValor: String;
    cTabela: string;
    lAchou: Boolean;
begin
    pDeuErro := False;
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    aUpdate := '';
    cCamposValores := '';

    TableName(cTabela);
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            if not prpRtti.EhCampo then
                Continue;

            if prpRtti.IsIgnore then
                Continue;

            if (prpRtti.IsAutoInc) or (prpRtti.Tem<PK>) then
                Continue;

            if prpRtti.Tem<CampoVirtual> then
                Continue;

            if prpRtti.IsNotAlter then
                Continue;

            lAchou := False;

            if alistFieldsNotRequest <> nil then
            begin
                for var i := 0 to alistFieldsNotRequest.Count - 1 do
                begin
                    if (alistFieldsNotRequest[i] = prpRtti.FieldName) or (alistFieldsNotRequest.Items[i] = prpRtti.Name.Trim) then
                    begin
                        lAchou := True;
                        Break;
                    end;
                end;
            end;

            if not lAchou then
            begin
                cValor := Self.PegaValor(prpRtti, pDeuErro, pForXml, pTratarObrigatorio);

                if pDeuErro then
                    Exit;

                if pForXml = False then
                begin
                    if prpRtti.Tem<Cryptography> then
                        cValor := '[dbo].[fcriptografia](' + cValor + ', ''S'')';

                    if cCamposValores.Trim.IsEmpty then
                        cCamposValores := prpRtti.FieldName + ' = ' + cValor
                    else
                        cCamposValores := cCamposValores + ', ' + prpRtti.FieldName + ' = ' + cValor
                end;

            end;
        end;

        if pForXml = False then
        begin
            if cCamposValores.Trim.IsEmpty = False then
                aUpdate := aUpdate + ' UPDATE ' + cTabela + ' SET ' + cCamposValores;
        end;
    finally
        ctxRtti.Free;
    end;
end;

//function TSimpleRTTI<T>.ValidarCampo(var pErro: ISIATDRespostaPadrao): Boolean;
//begin
//    Result := TSimpleRTTI<T>.New(FInstance).ValidarCampo();
//end;

function TSimpleRTTI<T>.Update(var aUpdate: String; const alistFieldsNotRequest: TList<String>): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    lAchou: Boolean;
    i: Integer;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.IsIgnore then
                Continue;

            if (prpRtti.IsAutoInc) or (prpRtti.Tem<PK>) then
                Continue;

            if not prpRtti.EhCampo then
                Continue;

            if prpRtti.Tem<CampoVirtual> then
                Continue;

            if prpRtti.IsNotAlter then
                Continue;

            lAchou := False;

            if alistFieldsNotRequest <> nil then
            begin
                for i := 0 to alistFieldsNotRequest.Count - 1 do
                begin
                    if (alistFieldsNotRequest[i] = prpRtti.FieldName) or (alistFieldsNotRequest.Items[i] = prpRtti.Name.Trim) then
                    begin
                        lAchou := True;
                        Break;
                    end;
                end;
            end;

            if not lAchou then
            begin
                if prpRtti.Tem<Cryptography> then
                begin
                    aUpdate := aUpdate + prpRtti.FieldName + ' = [dbo].[fcriptografia](:' + prpRtti.FieldName + ', ''S''), ';
                end
                else
                    aUpdate := aUpdate + prpRtti.FieldName + ' = :' + prpRtti.FieldName + ', ';
            end;
        end;
    finally
        if not aUpdate.Trim.IsEmpty then
            aUpdate := Copy(aUpdate, 0, Length(aUpdate) - 2) + ' ';

        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.ValidarCampo(): Boolean;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    cValor: string;
    cOpcoes: string;
    cOpcao: string;
    cAux: string;
begin
    Result := True;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            cValor := '';
            if prpRtti.IsIgnore then
                Continue;

            if not prpRtti.EhCampo then
                Continue;

            if prpRtti.Tem<CampoVirtual> then
                Continue;

            case prpRtti.PropertyType.TypeKind of
                tkInteger, tkInt64:
                    begin
                        cValor := prpRtti.GetValue(Pointer(FInstance)).AsInteger.ToString;
                    end;
                tkFloat:
                    begin
                        cValor := prpRtti.GetValue(Pointer(FInstance)).AsCurrency.ToString;
                    end;
                tkWChar, tkLString, tkWString, tkUString, tkString:
                    begin
                        cValor := prpRtti.GetValue(Pointer(FInstance)).AsString;
                    end;
                tkVariant:
                    cValor := prpRtti.GetValue(Pointer(FInstance)).AsString;
            else
                cValor := prpRtti.GetValue(Pointer(FInstance)).AsString;
            end;

            if prpRtti.IsNotNull then
            begin
                case prpRtti.PropertyType.TypeKind of
                    tkInteger, tkInt64:
                        begin
                            if prpRtti.GetValue(Pointer(FInstance)).AsInteger <= 0 then
                            begin
                                Result := False;
                                LogWrite('Objeto: ' + ctxRtti.GetType(Info).Name);
                                LogWrite('Campo obrigatório: ' + prpRtti.Name);
                            end;
                        end;
                    tkFloat:
                        begin
                            if prpRtti.GetValue(Pointer(FInstance)).AsCurrency <= 0 then
                            begin
                                Result := False;
                                LogWrite('Objeto: ' + ctxRtti.GetType(Info).Name);
                                LogWrite('Campo obrigatório: ' + prpRtti.Name);
                            end;
                        end;
                    tkWChar, tkLString, tkWString, tkUString, tkString:
                        begin
                            if prpRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                            begin
                                Result := False;
                                LogWrite('Objeto: ' + ctxRtti.GetType(Info).Name);
                                LogWrite('Campo obrigatório: ' + prpRtti.Name);
                            end;
                        end;
                    tkVariant:
                        if prpRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                        begin
                            Result := False;
                            LogWrite('Objeto: ' + ctxRtti.GetType(Info).Name);
                            LogWrite('Campo obrigatório: ' + prpRtti.Name);
                        end;
                else
                    if prpRtti.GetValue(Pointer(FInstance)).AsString.Trim.IsEmpty then
                    begin
                        Result := False;
                        LogWrite('Objeto: ' + ctxRtti.GetType(Info).Name);
                        LogWrite('Campo obrigatório: ' + prpRtti.Name);
                    end;
                end;
            end;

            // Valida opções do campo
            if prpRtti.EhCampo then
            begin
                cOpcoes := prpRtti.CampoOpcoes;
                if not cOpcoes.Trim.IsEmpty then
                begin
                    if cValor = '' then
                        cValor := ' ';

                    cOpcao := '';
                    for var i := 1 to Length(cOpcoes) do
                    begin
                        cAux := TFuncoes.TextoCopiar(cOpcoes, i, '|');
                        cAux := TFuncoes.TextoCopiar(cAux, 1, '=');
                        if cAux <> '' then
                        begin
                            cOpcao := cOpcao + cAux + '|';
                        end;
                    end;

                    if Pos(cValor, cOpcao) <= 0 then
                    begin
                        Result := False;
                        LogWrite('Campo com valor inválido: ' + prpRtti.Name + ' Valor: ' + cValor + ' Permitido: ' + cOpcoes);
                    end;
                end;
            end;

        end;

    finally
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.Where(var aWhere: String): iSimpleRTTI<T>;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
begin
    Result := Self;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            if prpRtti.EhChavePrimaria then
                aWhere := aWhere + prpRtti.FieldName + ' = :' + prpRtti.FieldName + ' AND ';
        end;
    finally
        aWhere := Copy(aWhere, 0, Length(aWhere) - 4) + ' ';
        ctxRtti.Free;
    end;
end;

function TSimpleRTTI<T>.XmlTratamento(var aEntity: T): Boolean;
var
    ctxRtti: TRttiContext;
    typRtti: TRttiType;
    prpRtti: TRttiProperty;
    Info: PTypeInfo;
    cValor: string;
    value: TValue;
    lTeveAlteracao: Boolean;
begin
    Result := True;
    Info := System.TypeInfo(T);
    ctxRtti := TRttiContext.Create;
    try
        typRtti := ctxRtti.GetType(Info);
        for prpRtti in typRtti.GetProperties do
        begin
            lTeveAlteracao := False;
            if prpRtti.Tem<Campo> then
            begin
                case prpRtti.PropertyType.TypeKind of
                    tkInteger, tkInt64:
                        begin
                            if prpRtti.GetValue(Pointer(aEntity)).ToString.Trim.IsEmpty = False then
                                cValor := prpRtti.GetValue(Pointer(aEntity)).ToString;

                            value := StrToIntDef(cValor, 0);
                            lTeveAlteracao := True;
                        end;
                    tkChar:
                        ;
                    tkEnumeration:
                        ;
                    tkFloat:
                        begin
                            if prpRtti.GetValue(Pointer(aEntity)).ToString.Trim.IsEmpty = False then
                            begin
                                cValor := prpRtti.GetValue(Pointer(aEntity)).ToString;
                                if prpRtti.Tem<NumberOnly> then
                                begin
                                    if prpRtti.GetAttribute<FormatAtt>.Precision > 0 then
                                    begin
                                        cValor := TFuncoes.NumerosGravar(cValor, '.');
                                        lTeveAlteracao := True;
                                    end;
                                end;
                            end;

                            value := strtoCurrDef(cValor, 0);
                        end;
                    tkSet:
                        ;
                    tkClass:
                        ;
                    tkMethod:
                        ;
                    tkVariant:
                        ;
                    tkArray:
                        ;
                    tkRecord:
                        ;
                    tkInterface:
                        ;
                    tkDynArray:
                        ;
                    tkClassRef:
                        ;
                    tkPointer:
                        ;
                    tkProcedure:
                        ;
                else
                    begin
                        if prpRtti.GetValue(Pointer(aEntity)).ToString.Trim.IsEmpty = False then
                        begin
                            cValor := prpRtti.GetValue(Pointer(aEntity)).ToString;

                            if prpRtti.Tem<DataTOTVS> then
                            begin
                                cValor := TFuncoes.DataFormatar(cValor, df_StringParaDataFormatada);
                                lTeveAlteracao := True;
                            end;

                            value := cValor;
                        end;
                    end;
                end;
                if lTeveAlteracao then
                    prpRtti.SetValue(Pointer(aEntity), value);
            end;
        end;
    finally
        ctxRtti.Free;
    end;
end;

end.
