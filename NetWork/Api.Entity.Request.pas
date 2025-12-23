unit Api.Entity.Request;

interface

uses
    System.Classes, REST.Types;

type
    TAPiParams = class
        private
            Fparam: string;
            FValue: string;
            FparamKind: TRESTRequestParameterKind;
            procedure Setparam(const Value: string);
            procedure SetValue(const Value: string);
            procedure SetparamKind(const Value: TRESTRequestParameterKind);
        public
            constructor Create(pparam, pValue: String; pParamKind: TRESTRequestParameterKind = pkGETorPOST);
            destructor Destroy; override;
            property param: string read Fparam write Setparam;
            property Value: string read FValue write SetValue;
            property paramKind: TRESTRequestParameterKind read FparamKind write SetparamKind;
    end;

type
    TAPiHeader = class
        private
            Fheader: string;
            FValue: string;
            procedure Setheader(const Value: string);
            procedure SetValue(const Value: string);
        public
            constructor Create(pHeader, pValue: String);
            destructor Destroy; override;
            property header: string read Fheader write Setheader;
            property Value: string read FValue write SetValue;
    end;

type
    iApiRequest = interface
        ['{8E5FF254-C45A-4C10-B4BB-71D7FE550504}']
        procedure Setbody(const Value: String);
        procedure Setheaders(const pHeader, pValue: string);
        procedure Setparams(const pparam, pValue: string; pParamKind: TRESTRequestParameterKind = pkGETorPOST);
        procedure Seturl(const Value: string);
        procedure SetResource(const pparam, pValue: string);
        procedure SetContentType(const pValue: string = 'application/json;CharSet=utf-8');
        procedure SetAccept(const pAccept: string = 'application/json;CharSet=utf-8');
        procedure SetBaseAuthenticator(const UserName, PassWord: string);

        function GetBody: String;
        function GetUrl: String;
        function GetHeaders: TList;
        function GetParams: TList;
        function GetContentType: string;
        function GetAccept: string;
        function GetUserAuthenticator: string;
        function GetUserPasswordAuthenticator: string;
        function GetResource: string;
    end;

    TApiRequest = class(TInterfacedObject, iApiRequest)
        private
        public
            url: string;
            headers: TList;
            params: TList;
            body: String;
            contentType: String;
            accept: String;
            baseAuthUserName: String;
            baseAuthPassword: String;
            FResource: String;

            constructor Create;
            destructor Destroy; override;

            class function New: iApiRequest;

            procedure Setbody(const Value: String);
            procedure Setheaders(const pHeader, pValue: string);
            procedure Setparams(const pparam, pValue: string; pParamKind: TRESTRequestParameterKind = pkGETorPOST);
            procedure SetResource(const pparam, pValue: string);
            procedure Seturl(const Value: string);
            procedure SetContentType(const pValue: string = 'application/json;CharSet=utf-8');
            procedure SetAccept(const pAccept: string = 'application/json;CharSet=utf-8');
            procedure SetBaseAuthenticator(const UserName, PassWord: string);

            function GetBody: String;
            function GetUrl: String;
            function GetHeaders: TList;
            function GetParams: TList;
            function GetContentType: string;
            function GetAccept: string;
            function GetUserAuthenticator: string;
            function GetUserPasswordAuthenticator: string;
            function GetResource: string;
    end;

implementation

uses
    System.SysUtils;

{ TApiRequest }

constructor TApiRequest.Create;
begin
    inherited Create;
    headers := nil;
    params := nil;
    FResource := '';

    Self.SetContentType();
    Self.SetAccept();
end;

destructor TApiRequest.Destroy;
var
    i: Integer;
begin
    if headers <> nil then
    begin
        for i := 0 to headers.Count - 1 do
            TAPiHeader(headers.Items[i]).Destroy;
        FreeAndNil(headers);
        headers := nil;
    end;

    if params <> nil then
    begin
        for i := 0 to params.Count - 1 do
            TAPiParams(params.Items[i]).Destroy;
        FreeAndNil(params);
        params := nil;
    end;

    inherited;
end;

function TApiRequest.GetAccept: string;
begin
    Result := accept;
end;

function TApiRequest.GetBody: String;
begin
    Result := body;
end;

function TApiRequest.GetContentType: string;
begin
    Result := contentType;
end;

function TApiRequest.GetHeaders: TList;
begin
    Result := headers;
end;

function TApiRequest.GetParams: TList;
begin
    Result := params;
end;

function TApiRequest.GetResource: string;
begin
    Result := FResource;
end;

function TApiRequest.GetUrl: String;
begin
    Result := url;
end;

function TApiRequest.GetUserAuthenticator: string;
begin
    Result := baseAuthUserName;
end;

function TApiRequest.GetUserPasswordAuthenticator: string;
begin
    Result := baseAuthPassword;
end;

class function TApiRequest.New: iApiRequest;
begin
    Result := Self.Create;
end;

procedure TApiRequest.SetAccept(const pAccept: string);
begin
    accept := pAccept;
end;

procedure TApiRequest.SetBaseAuthenticator(const UserName, PassWord: string);
begin
    baseAuthUserName := UserName;
    baseAuthPassword := PassWord;
end;

procedure TApiRequest.Setbody(const Value: String);
begin
    body := Value;
end;

procedure TApiRequest.SetContentType(const pValue: string);
begin
    contentType := pValue;
end;

procedure TApiRequest.Setheaders(const pHeader, pValue: string);
begin
    if headers = nil then
        headers := TList.Create;

    headers.Add(TAPiHeader.Create(pHeader, pValue));
end;

procedure TApiRequest.Setparams(const pparam, pValue: string; pParamKind: TRESTRequestParameterKind);
begin
    if params = nil then
        params := TList.Create;
    params.Add(TAPiParams.Create(pparam, pValue, pParamKind));
end;

procedure TApiRequest.SetResource(const pparam, pValue: string);
begin
    if pparam.Trim.IsEmpty then
    begin
        if FResource.IsEmpty then
            FResource := '?' + pValue
        else
            FResource := FResource + '&' + pValue;
    end
    else
    begin
        if FResource.IsEmpty then
            FResource := '?' + pparam + '=' + pValue
        else
            FResource := FResource + '&' + pparam + '=' + pValue;
    end;
end;

procedure TApiRequest.Seturl(const Value: string);
begin
    url := Value;
end;

{ TAPiHeader }

constructor TAPiHeader.Create(pHeader, pValue: String);
begin
    Setheader(pHeader);
    SetValue(pValue);
end;

destructor TAPiHeader.Destroy;
begin

    inherited;
end;

procedure TAPiHeader.Setheader(const Value: string);
begin
    Fheader := Value;
end;

procedure TAPiHeader.SetValue(const Value: string);
begin
    FValue := Value;
end;

{ TAPiParams }

constructor TAPiParams.Create(pparam, pValue: String; pParamKind: TRESTRequestParameterKind);
begin
    Setparam(pparam);
    SetValue(pValue);
    SetparamKind(pParamKind);
end;

destructor TAPiParams.Destroy;
begin

    inherited;
end;

procedure TAPiParams.Setparam(const Value: string);
begin
    Fparam := Value;
end;

procedure TAPiParams.SetparamKind(const Value: TRESTRequestParameterKind);
begin
    FparamKind := Value;
end;

procedure TAPiParams.SetValue(const Value: string);
begin
    FValue := Value;
end;

end.
