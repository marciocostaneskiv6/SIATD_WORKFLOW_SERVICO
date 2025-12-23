unit DataSetConverter4D.Impl;

interface

uses
    System.SysUtils,
    System.Classes,
    System.JSON,
    System.DateUtils,
    System.NetEncoding,
    Data.SqlTimSt,
    Data.FmtBcd,
    Data.DB,
    DataSetConverter4D,
    DataSetConverter4D.Util;

type

    TDataSetConverter<T: class, constructor> = class(TInterfacedObject, IDataSetConverter<T>)
        private
            fDataSet: TDataSet;
            fOwns: Boolean;
            procedure ClearDataSet;
        protected
            function GetDataSet: TDataSet;

            function DataSetToJSONObject(dataSet: TDataSet; const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean = False): TJSONObject;
            function DataSetToJSONArray(dataSet: TDataSet; const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean = False): TJSONArray;

            function Source(dataSet: TDataSet): IDataSetConverter<T>; overload;
            function Source(dataSet: TDataSet; const owns: Boolean): IDataSetConverter<T>; overload;

            // function AsJSONObject(const aKeysIsEntity: Boolean): TJSONObject;
            function AsJSONArray(const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean = False): TJSONArray;
        public
            constructor Create;
            destructor Destroy; override;

            class function New: IDataSetConverter<T>; static;
    end;

    // TJSONConverter = class(TInterfacedObject, IJSONConverter)
    // private
    // fJSONObject: TJSONObject;
    // fJSONArray: TJSONArray;
    // fOwns: Boolean;
    // fIsRecord: Boolean;
    // procedure ClearJSONs;
    // protected
    // procedure JSONObjectToDataSet(JSON: TJSONObject; dataSet: TDataSet; const recNo: Integer; const isRecord: Boolean);
    // procedure JSONArrayToDataSet(JSON: TJSONArray; dataSet: TDataSet; const isRecord: Boolean);

    // function Source(JSON: TJSONObject): IJSONConverter; overload;
    // function Source(JSON: TJSONObject; const owns: Boolean): IJSONConverter; overload;

    // function Source(JSON: TJSONArray): IJSONConverter; overload;
    // function Source(JSON: TJSONArray; const owns: Boolean): IJSONConverter; overload;

    // procedure ToDataSet(dataSet: TDataSet);
    // procedure ToRecord(dataSet: TDataSet);
    // public
    // constructor Create;
    // destructor Destroy; override;
    //
    // class function New: IJSONConverter; static;
    // end;

    TConverter<T: class, constructor> = class(TInterfacedObject, IConverter<T>)
        private
            { private declarations }
        protected
            function dataSet: IDataSetConverter<T>; overload;
            function dataSet(dataSet: TDataSet): IDataSetConverter<T>; overload;
            function dataSet(dataSet: TDataSet; const owns: Boolean): IDataSetConverter<T>; overload;

            // function JSON: IJSONConverter; overload;
            // function JSON(JSON: TJSONObject): IJSONConverter; overload;
            // function JSON(JSON: TJSONObject; const owns: Boolean): IJSONConverter; overload;

            // function JSON(JSON: TJSONArray): IJSONConverter; overload;
            // function JSON(JSON: TJSONArray; const owns: Boolean): IJSONConverter; overload;
        public
            class function New: IConverter<T>; static;
    end;

implementation

uses
    System.Rtti, System.TypInfo, SimpleRTTIHelper, SimpleAttributes;

{ TDataSetConverter<T> }

function TDataSetConverter<T>.AsJSONArray(const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean = False): TJSONArray;
begin
    Result := DataSetToJSONArray(GetDataSet, aKeysIsEntity, AKeysInLowerCase);
end;

// function TDataSetConverter<T>.AsJSONObject(const aKeysIsEntity: Boolean): TJSONObject;
// begin
// Result := DataSetToJSONObject(GetDataSet, aKeysIsEntity);
// end;

constructor TDataSetConverter<T>.Create;
begin
    inherited Create;
    fDataSet := nil;
    fOwns := False;
end;

function TDataSetConverter<T>.DataSetToJSONArray(dataSet: TDataSet; const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean): TJSONArray;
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

function TDataSetConverter<T>.DataSetToJSONObject(dataSet: TDataSet; const aKeysIsEntity: Boolean; const AKeysInLowerCase: Boolean): TJSONObject;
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

destructor TDataSetConverter<T>.Destroy;
begin
    ClearDataSet;
    inherited Destroy;
end;

procedure TDataSetConverter<T>.ClearDataSet;
begin
    if fOwns then
        if Assigned(fDataSet) then
            fDataSet.Free;
    fDataSet := nil;
end;

function TDataSetConverter<T>.GetDataSet: TDataSet;
begin
    if (fDataSet = nil) then
        raise EDataSetConverterException.Create('DataSet Uninformed.');
    Result := fDataSet;
end;

class function TDataSetConverter<T>.New: IDataSetConverter<T>;
begin
    Result := TDataSetConverter<T>.Create;
end;

function TDataSetConverter<T>.Source(dataSet: TDataSet; const owns: Boolean): IDataSetConverter<T>;
begin
    ClearDataSet;
    fDataSet := dataSet;
    fOwns := owns;
    Result := Self;
end;

function TDataSetConverter<T>.Source(dataSet: TDataSet): IDataSetConverter<T>;
begin
    Result := Source(dataSet, False);
end;

{ TJSONConverter }

// constructor TJSONConverter.Create;
// begin
// inherited Create;
// fJSONObject := nil;
// fJSONArray := nil;
// fOwns := False;
// fIsRecord := False;
// end;

// destructor TJSONConverter.Destroy;
// begin
// ClearJSONs;
// inherited Destroy;
// end;

// procedure TJSONConverter.ClearJSONs;
// begin
// if fOwns then
// begin
// if Assigned(fJSONObject) then
// fJSONObject.Free;
// if Assigned(fJSONArray) then
// fJSONArray.Free;
// end;
// fJSONObject := nil;
// fJSONArray := nil;
// end;

// procedure TJSONConverter.JSONArrayToDataSet(JSON: TJSONArray; dataSet: TDataSet; const isRecord: Boolean);
// var
// jv: TJSONValue;
// recNo: Integer;
// begin
// if Assigned(JSON) and Assigned(dataSet) then
// begin
// recNo := 0;
// for jv in JSON do
// begin
// if not dataSet.IsEmpty then
// Inc(recNo);
// if (jv is TJSONArray) then
// JSONArrayToDataSet(jv as TJSONArray, dataSet, isRecord)
// else
// JSONObjectToDataSet(jv as TJSONObject, dataSet, recNo, isRecord);
// end;
// dataSet.First;
// end;
// end;

// procedure TJSONConverter.JSONObjectToDataSet(JSON: TJSONObject; dataSet: TDataSet; const recNo: Integer; const isRecord: Boolean);
// var
// field: TField;
// jv: TJSONValue;
// dft: TDataSetFieldType;
// nestedDataSet: TDataSet;
// booleanValue: Boolean;
// ss: TStringStream;
// sm: TMemoryStream;
// begin
// if Assigned(JSON) and Assigned(dataSet) then
// begin
// if (recNo > 0) and (dataSet.RecordCount > 1) then
// dataSet.recNo := recNo;
//
// if isRecord then
// dataSet.Edit
// else
// dataSet.Append;
//
// for field in dataSet.Fields do
// begin
// if Assigned(JSON.Get(field.FieldName)) then
// jv := JSON.Get(field.FieldName).JsonValue
// else
// Continue;
// if field.ReadOnly then
// Continue;
// case field.DataType of
// TFieldType.ftBoolean:
// begin
// if jv is TJSONNull then
// field.Clear
// else if jv.TryGetValue<Boolean>(booleanValue) then
// field.AsBoolean := booleanValue;
// end;
// TFieldType.ftInteger, TFieldType.ftSmallint, TFieldType.ftShortint:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsInteger := StrToIntDef(jv.Value, 0);
// end;
// TFieldType.ftLargeint, TFieldType.ftAutoInc:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsLargeInt := StrToInt64Def(jv.Value, 0);
// end;
// TFieldType.ftCurrency:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsCurrency := (jv as TJSONNumber).AsDouble;
// end;
// TFieldType.ftSingle:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsSingle := (jv as TJSONNumber).AsDouble;
// end;
// TFieldType.ftFloat, TFieldType.ftFMTBcd, TFieldType.ftBCD:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsFloat := (jv as TJSONNumber).AsDouble;
// end;
// ftString, ftWideString, ftMemo, ftWideMemo:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsString := jv.Value;
// end;
// TFieldType.ftDate:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsDateTime := ISODateToDate(jv.Value);
// end;
// TFieldType.ftTimeStamp, TFieldType.ftDateTime:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsDateTime := ISOTimeStampToDateTime(jv.Value);
// end;
// TFieldType.ftTime:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// field.AsDateTime := ISOTimeToTime(jv.Value);
// end;
// TFieldType.ftDataSet:
// begin
// dft := DataSetFieldToType(TDataSetField(field));
// nestedDataSet := TDataSetField(field).nestedDataSet;
// case dft of
// dfJSONObject:
// JSONObjectToDataSet(jv as TJSONObject, nestedDataSet, 0, True);
// dfJSONArray:
// begin
// nestedDataSet.First;
// while not nestedDataSet.Eof do
// nestedDataSet.Delete;
// JSONArrayToDataSet(jv as TJSONArray, nestedDataSet, False);
// end;
// end;
// end;
// TFieldType.ftGraphic, TFieldType.ftBlob, TFieldType.ftStream:
// begin
// if jv is TJSONNull then
// field.Clear
// else
// begin
// ss := TStringStream.Create((jv as TJSONString).Value);
// try
// ss.Position := 0;
// sm := TMemoryStream.Create;
// try
// TNetEncoding.Base64.Decode(ss, sm);
// TBlobField(field).LoadFromStream(sm);
// finally
// sm.Free;
// end;
// finally
// ss.Free;
// end;
// end;
// end;
// else
// raise EDataSetConverterException.CreateFmt('Cannot find type for field "%s"', [field.FieldName]);
// end;
// end;
// dataSet.Post;
// end;
// end;

// class function TJSONConverter.New: IJSONConverter;
// begin
// Result := TJSONConverter.Create;
// end;

// function TJSONConverter.Source(JSON: TJSONObject; const owns: Boolean): IJSONConverter;
// begin
// ClearJSONs;
// fJSONObject := JSON;
// fOwns := owns;
// Result := Self;
// end;

// function TJSONConverter.Source(JSON: TJSONObject): IJSONConverter;
// begin
// Result := Source(JSON, False);
// end;

// function TJSONConverter.Source(JSON: TJSONArray; const owns: Boolean): IJSONConverter;
// begin
// ClearJSONs;
// fJSONArray := JSON;
// fOwns := owns;
// Result := Self;
// end;

// function TJSONConverter.Source(JSON: TJSONArray): IJSONConverter;
// begin
// Result := Source(JSON, False);
// end;

// procedure TJSONConverter.ToDataSet(dataSet: TDataSet);
// begin
// if Assigned(fJSONObject) then
// JSONObjectToDataSet(fJSONObject, dataSet, 0, fIsRecord)
// else if Assigned(fJSONArray) then
// JSONArrayToDataSet(fJSONArray, dataSet, fIsRecord)
// else
// raise EDataSetConverterException.Create('JSON Value Uninformed.');
// end;

// procedure TJSONConverter.ToRecord(dataSet: TDataSet);
// begin
// fIsRecord := True;
// try
// ToDataSet(dataSet);
// finally
// fIsRecord := False;
// end;
// end;

{ TConverter<T> }

function TConverter<T>.dataSet: IDataSetConverter<T>;
begin
    Result := TDataSetConverter<T>.New;
end;

function TConverter<T>.dataSet(dataSet: TDataSet): IDataSetConverter<T>;
begin
    Result := Self.dataSet.Source(dataSet);
end;

function TConverter<T>.dataSet(dataSet: TDataSet; const owns: Boolean): IDataSetConverter<T>;
begin
    Result := Self.dataSet.Source(dataSet, owns);
end;

// function TConverter<T>.JSON(JSON: TJSONObject; const owns: Boolean): IJSONConverter;
// begin
// Result := Self.JSON.Source(JSON, owns);
// end;

// function TConverter<T>.JSON(JSON: TJSONObject): IJSONConverter;
// begin
// Result := Self.JSON.Source(JSON);
// end;

// function TConverter<T>.JSON: IJSONConverter;
// begin
// Result := TJSONConverter.New;
// end;

// function TConverter<T>.JSON(JSON: TJSONArray; const owns: Boolean): IJSONConverter;
// begin
// Result := Self.JSON.Source(JSON, owns);
// end;

// function TConverter<T>.JSON(JSON: TJSONArray): IJSONConverter;
// begin
// Result := Self.JSON.Source(JSON);
// end;

class function TConverter<T>.New: IConverter<T>;
begin
    Result := TConverter<T>.Create;
end;

end.
