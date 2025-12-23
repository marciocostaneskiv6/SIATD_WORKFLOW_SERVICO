unit DataSetConverter4D.Helper;

interface

uses
  System.JSON,
  Data.DB,
  DataSetConverter4D;

type

  TDataSetConverterHelper = class helper for TDataSet
  public
    function AsJSONObject(const aKeysIsEntity: Boolean; const aEntity: TObject): TJSONObject;
    function AsJSONArray(const aKeysIsEntity: Boolean; const aEntity: TObject; const AKeysInLowerCase: Boolean = False): TJSONArray;

    function AsJSONObjectString(const aKeysIsEntity: Boolean; const aEntity: TObject): string;
    function AsJSONArrayString(const aKeysIsEntity: Boolean; const aEntity: TObject): string;

    procedure FromJSONObject(json: TJSONObject);
    procedure FromJSONArray(json: TJSONArray);

    procedure RecordFromJSONObject(json: TJSONObject);
  end;

implementation

uses
  DataSetConverter4D.Impl;
{ TDataSetConverterHelper }

function TDataSetConverterHelper.AsJSONArray(const aKeysIsEntity: Boolean; const aEntity: TObject; const AKeysInLowerCase: Boolean): TJSONArray;
begin
  Result := TConverter<self>.New.DataSet(Self).AsJSONArray(aKeysIsEntity, aEntity, AKeysInLowerCase);
end;

function TDataSetConverterHelper.AsJSONArrayString(const aKeysIsEntity: Boolean; const aEntity: TObject): string;
var
  ja: TJSONArray;
begin
  ja := Self.AsJSONArray(aKeysIsEntity, aEntity);
  try
    Result := ja.ToString;
  finally
    ja.Free;
  end;
end;

function TDataSetConverterHelper.AsJSONObject(const aKeysIsEntity: Boolean; const aEntity: TObject): TJSONObject;
begin
  Result := TConverter.New.DataSet(Self).AsJSONObject(aKeysIsEntity, aEntity);
end;

function TDataSetConverterHelper.AsJSONObjectString(const aKeysIsEntity: Boolean; const aEntity: TObject): string;
var
  jo: TJSONObject;
begin
  jo := Self.AsJSONObject(aKeysIsEntity, aEntity);
  try
    Result := jo.ToString;
  finally
    jo.Free;
  end;
end;

procedure TDataSetConverterHelper.FromJSONArray(json: TJSONArray);
begin
  TConverter.New.JSON(json).ToDataSet(Self);
end;

procedure TDataSetConverterHelper.FromJSONObject(json: TJSONObject);
begin
  TConverter.New.JSON(json).ToDataSet(Self);
end;

procedure TDataSetConverterHelper.RecordFromJSONObject(json: TJSONObject);
begin
  TConverter.New.JSON(json).ToRecord(Self);
end;

end.
