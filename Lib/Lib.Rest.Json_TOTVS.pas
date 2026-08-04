unit Lib.Rest.Json_TOTVS;

interface

uses
    System.Json, System.Classes, Datasnap.DBClient,
    SimpleAttributes, Data.DB, System.Generics.Collections,

    Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, Vcl.Graphics,
    Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
    FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
    FireDAC.DApt.Intf, Vcl.StdCtrls, FireDAC.Comp.DataSet,
    FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids;

type
    TRetornoTOTVS = class
        private
            FCLOSE_SECONDS: Currency;
            FELAPTIME_MILLISECONDS: Currency;
            FINIT_TIME: string;
            FSTATUS: String;
            FINIT_SECONDS: Currency;
            FMENSAGEM: String;
            // FRESPOSTA: TJSONArray;
            FCLOSE_TIME: String;
            procedure SetCLOSE_SECONDS(const Value: Currency);
            procedure SetCLOSE_TIME(const Value: String);
            procedure SetELAPTIME_MILLISECONDS(const Value: Currency);
            procedure SetINIT_SECONDS(const Value: Currency);
            procedure SetINIT_TIME(const Value: string);
            procedure SetMENSAGEM(const Value: String);
            // procedure SetRESPOSTA(const Value: TJSONArray);
            procedure SetSTATUS(const Value: String);
        public

            constructor Create;
            destructor Destroy; override;

            property INIT_TIME: string read FINIT_TIME write SetINIT_TIME;
            property INIT_SECONDS: Currency read FINIT_SECONDS write SetINIT_SECONDS;
            // property RESPOSTA: TJSONArray read FRESPOSTA write SetRESPOSTA;
            property MENSAGEM: String read FMENSAGEM write SetMENSAGEM;
            property STATUS: String read FSTATUS write SetSTATUS;
            property CLOSE_TIME: String read FCLOSE_TIME write SetCLOSE_TIME;
            property CLOSE_SECONDS: Currency read FCLOSE_SECONDS write SetCLOSE_SECONDS;
            property ELAPTIME_MILLISECONDS: Currency read FELAPTIME_MILLISECONDS write SetELAPTIME_MILLISECONDS;
    end;

type
    iServicesApiTotvs<T: class> = interface
        ['{ED3CCED3-BBD6-494A-B0E5-93D47B07E559}']
        function Find(pParams: TList; var pOk: Boolean; var pList: TObjectList<T>): iServicesApiTotvs<T>; overload;
        function Put(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>; overload;
        function Post(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>; overload;
        function Patch(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>; overload;
        function Delete(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>; overload;

        function GetStatusCode: Integer;
    end;

    TServicesApiTotvs<T: class, constructor> = class(TInterfacedObject, iServicesApiTotvs<T>)
        private
            FjArrayTotvs: TJSONArray;
            vStatusCode: Integer;

            function TramentoDeErro(var pJson: String): Boolean;
            // procedure JsonArrayToDataSet;
            procedure ToJsonArray(var pList: TObjectList<T>); overload;
        public
            constructor Create;
            destructor Destroy; override;

            class function New: iServicesApiTotvs<T>;

            function Find(pParams: TList; var pOk: Boolean; var pList: TObjectList<T>): iServicesApiTotvs<T>; overload;
            function Put(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>; overload;

            function Post(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>; overload;

            function Patch(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>; overload;

            function Delete(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>; overload;

            function GetStatusCode: Integer;

            // function ToDataSet: TDataSet;

    end;

implementation

uses
    System.Rtti,
    System.TypInfo,
    SimpleRTTIHelper,
    Rest.Response.Adapter,
    Rest.Json,
    SimpleRTTI,
    SimpleInterface,
    clsFuncoes, Rest.JsonSIATD, Entity.Rest.Json, dmSistema, uServico, uCore;

{ TServicesApiTotvs }

constructor TServicesApiTotvs<T>.Create;
begin
    FjArrayTotvs := nil;
    vStatusCode := 0;
end;

// function TServicesApiTotvs<T>.ToDataSet: TDataSet;
// var
// vConv: TCustomJSONDataSetAdapter;
// begin
// vConv := TCustomJSONDataSetAdapter.Create(Nil);
// try
// JsonArrayToDataSet;
// vConv.DataSet := Fcds;
// vConv.UpdateDataSet(FjArrayTotvs);
// finally
// vConv.Free;
// end;
//
// Result := Fcds;
// end;

function TServicesApiTotvs<T>.Delete(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>;
var
    cUrlBase: String;
    vApi: iAPIGeneric;
    i: Integer;
    cUrlConsulta: String;
    cFilial: String;
    cAPI: String;
    irtti: iSimpleRTTI<T>;
    FInstance: T;
    cTenantId: string;
    cTenantIdCampo: string;
    cRetornoTotvs: string;
  cUsuarioAutenticacao: string;
  cSenhaAutenticacao: string;
begin
    cUrlConsulta := '';
    cFilial := '';
    FInstance := nil;
    pOk := False;
    try
        try
            vApi := TAPIGeneric.New;

            for i := 0 to pParams.Count - 1 do
            begin
                if TAPiParams(pParams.Items[i]).Param = 'url' then
                    cUrlConsulta := TAPiParams(pParams.Items[i]).Value
                else if TAPiParams(pParams.Items[i]).Param = 'tenantid' then
                begin
                    cFilial := TAPiParams(pParams.Items[i]).Value;
                    cTenantId := TFuncoes.EmpresaCodigo + ',' + cFilial;
                    cTenantIdCampo := 'Tenantid';
                    vApi.PullRequest.Setparams(cTenantIdCampo, cTenantId);
                end
                else
                    vApi.PullRequest.Setparams(TAPiParams(pParams.Items[i]).Param, TAPiParams(pParams.Items[i]).Value);
            end;

            if cFilial.Trim.IsEmpty then
            begin
                cFilial := dmSistemas.FConfig.FilialStartCodigo;
            end;

            cUrlBase := TFuncoes.ParametroValor(cFilial, 'APITOVBASE', '');

            if cUrlBase.Trim.IsEmpty then
            begin
                LogWrite(Self.QualifiedClassName + '.Delete');
                LogWrite('urlbase em branco!');
                Exit;
            end;

            FInstance := T.Create;
            irtti := TSimpleRTTI<T>.New(FInstance);
            irtti.TableApi(cAPI);
            cUrlBase := cUrlBase + cAPI;

            if cUrlConsulta.Trim.IsEmpty = False then
            begin
                cUrlBase := cUrlBase + '/' + cUrlConsulta;
            end;

            vApi.PullRequest.Seturl(cUrlBase);
//            cUsuarioAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRTOTVS');
//            cSenhaAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRSENHATOTVS');
            //vApi.PullRequest.SetBaseAuthenticator('JOBWSINTTD', 'WSTD2020');
            if TFuncoes.UsuarioSenhaRest(cUsuarioAutenticacao, cSenhaAutenticacao) = False then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Delete' + ' Erro Usuario autenticação WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            if pBoby.Trim.IsEmpty = False then
                vApi.PullRequest.Setbody(pBoby);

            cRetornoTotvs := vApi.Delete(pOk);

            if not TramentoDeErro(cRetornoTotvs) then
            begin
                LogWrite(Self.QualifiedClassName + '.Delete');
                LogWrite('Erro ao executar API TOTVS ' + cUrlBase);
                LogWrite('Código Status: ' + vApi.StatusCode.ToString);
                LogWrite('Status texto: ' + vApi.StatusText);
                LogWrite(cRetornoTotvs);
                if vApi.StatusCode = 404 then
                    pOk := True;
                Exit;
            end;

            try
                // create TJSonObject from string
                FjArrayTotvs := TJSONObject.ParseJSONValue(cRetornoTotvs) as TJSONArray;
                // irtti.TrataJsonArrayTotvs(jArrayTotvs, cRetornoTotvs);

                pOk := True;
            except
                on E: Exception do
                begin
                    LogWriteLinhaInicio;
                    LogWrite(Self.QualifiedClassName + '.Delete');
                    LogWrite(E.Message);
                    LogWriteLinhaFinal;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Delete');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        Result := Self;

        if FInstance <> nil then
        begin
            FreeAndNil(FInstance);
            FInstance := nil;
        end;
    end;
end;

destructor TServicesApiTotvs<T>.Destroy;
var
    i: Integer;
begin
    try
        if FjArrayTotvs <> nil then
        begin
            for i := FjArrayTotvs.Count - 1 downto 0 do
            begin
                FjArrayTotvs.Items[i].Destroy;;
                FjArrayTotvs.Remove(i);
            end;
            FreeAndNil(FjArrayTotvs);
            FjArrayTotvs := nil;
        end;
    except
    end;

    inherited;
end;

function TServicesApiTotvs<T>.GetStatusCode: Integer;
begin
    Result := Self.vStatusCode;
end;

procedure TServicesApiTotvs<T>.ToJsonArray(var pList: TObjectList<T>);
var
    Entity: T;
begin
    Entity := nil;
    if FjArrayTotvs <> nil then
    begin
        TSimpleRTTI<T>.New(Entity).JsonArrayToObjectList(FjArrayTotvs, pList);
    end;
end;

// procedure TServicesApiTotvs<T>.JsonArrayToDataSet;
// var
// ctxRtti: TRttiContext;
// typRtti: TRttiType;
// prpRtti: TRttiProperty;
// Info: PTypeInfo;
// cCampoNome: String;
// begin
// Fcds := TClientDataSet.Create(nil);
// Fcds.Close;
// Fcds.FieldDefs.Clear;
//
// Info := System.TypeInfo(T);
// ctxRtti := TRttiContext.Create;
// try
// typRtti := ctxRtti.GetType(Info);
// for prpRtti in typRtti.GetProperties do
// begin
// cCampoNome := prpRtti.Name;
//
// if not cCampoNome.Trim.IsEmpty then
// begin
// case prpRtti.PropertyType.TypeKind of
// tkUnknown, tkString, tkWChar, tkLString, tkWString, tkUString:
// begin
// Fcds.FieldDefs.Add(cCampoNome, ftString, prpRtti.GetAttribute<FormatAtt>.MaxSize);
// end;
// tkInteger, tkInt64:
// Fcds.FieldDefs.Add(cCampoNome, ftInteger);
// tkEnumeration:
// begin
// Fcds.FieldDefs.Add(cCampoNome, ftString, 4000);
// end;
// tkFloat:
// Fcds.FieldDefs.Add(cCampoNome, ftCurrency);
// else
// begin
// if prpRtti.Tem<FormatAtt> then
// Fcds.FieldDefs.Add(cCampoNome, ftString, prpRtti.GetAttribute<FormatAtt>.MaxSize)
// else
// Fcds.FieldDefs.Add(cCampoNome, ftString, 1);
// end;
// end;
// end;
// end;
// Fcds.CreateDataSet;
//
// finally
// ctxRtti.Free;
// end;
// end;

function TServicesApiTotvs<T>.Find(pParams: TList; var pOk: Boolean; var pList: TObjectList<T>): iServicesApiTotvs<T>;
var
    cUrlBase: String;
    vApi: iAPIGeneric;
    i: Integer;
    cUrlConsulta: String;
    cFilial: String;
    cAPI: String;
    irtti: iSimpleRTTI<T>;
    FInstance: T;
    cTenantId: string;
    cTenantIdCampo: string;
    cRetornoTotvs: string;
  cUsuarioAutenticacao: string;
  cSenhaAutenticacao: string;
begin
    cUrlConsulta := '';
    cFilial := '';
    FInstance := nil;
    pOk := False;
    try
        try
            vApi := TAPIGeneric.New;

            for i := 0 to pParams.Count - 1 do
            begin
                if TAPiParams(pParams.Items[i]).Param = 'url' then
                    cUrlConsulta := TAPiParams(pParams.Items[i]).Value
                else if TAPiParams(pParams.Items[i]).Param = 'tenantid' then
                begin
                    cFilial := TAPiParams(pParams.Items[i]).Value;
                    cTenantId := TFuncoes.EmpresaCodigo + ',' + cFilial;
                    cTenantIdCampo := 'Tenantid';
                    vApi.PullRequest.Setparams(cTenantIdCampo, cTenantId);
                end
                else
                    vApi.PullRequest.Setparams(TAPiParams(pParams.Items[i]).Param, TAPiParams(pParams.Items[i]).Value);
            end;

            if cFilial.Trim.IsEmpty then
            begin
                cFilial := dmSistemas.FConfig.FilialStartCodigo;
            end;

            cUrlBase := TFuncoes.ParametroValor(cFilial, 'APITOVBASE', '');

            if cUrlBase.Trim.IsEmpty then
            begin
                LogWrite(Self.QualifiedClassName + '.Find');
                LogWrite('urlbase em branco!');
                Exit;
            end;

            FInstance := T.Create;
            irtti := TSimpleRTTI<T>.New(FInstance);
            irtti.TableApi(cAPI);
            cUrlBase := cUrlBase + cAPI;

            if cUrlConsulta.Trim.IsEmpty = False then
            begin
                cUrlBase := cUrlBase + '/' + cUrlConsulta;
            end;

            vApi.PullRequest.Seturl(cUrlBase);
//            cUsuarioAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRTOTVS');
//            cSenhaAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRSENHATOTVS');
            //vApi.PullRequest.SetBaseAuthenticator('JOBWSINTTD', 'WSTD2020');
            if TFuncoes.UsuarioSenhaRest(cUsuarioAutenticacao, cSenhaAutenticacao) = False then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Find' + ' Erro Usuario autenticação WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            cRetornoTotvs := vApi.Get(pOk);

            Self.vStatusCode := vApi.StatusCode;

            if not TramentoDeErro(cRetornoTotvs) then
            begin
                LogWrite(Self.QualifiedClassName + '.Find');
                LogWrite('Erro ao conultar API TOTVS - ');
                LogWrite('Código Status: ' + vApi.StatusCode.ToString);
                LogWrite('Status texto: ' + vApi.StatusText);
                LogWrite(cRetornoTotvs);

                if vApi.StatusCode = 404 then
                    pOk := True
                else
                    pOk := False;
                Exit;
            end;

            try
                // create TJSonObject from string
                if (cRetornoTotvs.Trim <> '') and (cRetornoTotvs.Trim <> '[]') then
                    FjArrayTotvs := TJSONObject.ParseJSONValue(cRetornoTotvs) as TJSONArray;
                // irtti.TrataJsonArrayTotvs(jArrayTotvs, cRetornoTotvs);

                pOk := True;

                Self.ToJsonArray(pList);

            except
                on E: Exception do
                begin
                    LogWriteLinhaInicio;
                    LogWrite(Self.QualifiedClassName + '.Find');
                    LogWrite(E.Message);
                    LogWriteLinhaFinal;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Find');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        Result := Self;

        if FInstance <> nil then
        begin
            FreeAndNil(FInstance);
            FInstance := nil;
        end;
    end;
end;

class function TServicesApiTotvs<T>.New: iServicesApiTotvs<T>;
begin
    Result := Self.Create;
end;

function TServicesApiTotvs<T>.Patch(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>;
var
    cUrlBase: String;
    vApi: iAPIGeneric;
    i: Integer;
    cUrlConsulta: String;
    cFilial: String;
    cAPI: String;
    irtti: iSimpleRTTI<T>;
    FInstance: T;
    cTenantId: string;
    cTenantIdCampo: string;
    cRetornoTotvs: string;
  cUsuarioAutenticacao: string;
  cSenhaAutenticacao: string;
begin
    cUrlConsulta := '';
    cFilial := '';
    FInstance := nil;
    pOk := False;
    try
        try
            vApi := TAPIGeneric.New;

            for i := 0 to pParams.Count - 1 do
            begin
                if TAPiParams(pParams.Items[i]).Param = 'url' then
                    cUrlConsulta := TAPiParams(pParams.Items[i]).Value
                else if TAPiParams(pParams.Items[i]).Param = 'tenantid' then
                begin
                    cFilial := TAPiParams(pParams.Items[i]).Value;
                    cTenantId := TFuncoes.EmpresaCodigo + ',' + cFilial;
                    cTenantIdCampo := 'Tenantid';
                    vApi.PullRequest.Setparams(cTenantIdCampo, cTenantId);
                end
                else
                    vApi.PullRequest.Setparams(TAPiParams(pParams.Items[i]).Param, TAPiParams(pParams.Items[i]).Value);
            end;

            if cFilial.Trim.IsEmpty then
            begin
                cFilial := dmSistemas.FConfig.FilialStartCodigo;
            end;

            cUrlBase := TFuncoes.ParametroValor(cFilial, 'APITOVBASE', '');

            if cUrlBase.Trim.IsEmpty then
            begin
                LogWrite(Self.QualifiedClassName + '.Patch');
                LogWrite('urlbase em branco!');
                Exit;
            end;

            FInstance := T.Create;
            irtti := TSimpleRTTI<T>.New(FInstance);
            irtti.TableApi(cAPI);
            cUrlBase := cUrlBase + cAPI;

            if cUrlConsulta.Trim.IsEmpty = False then
            begin
                cUrlBase := cUrlBase + '/' + cUrlConsulta;
            end;

            vApi.PullRequest.Seturl(cUrlBase);
//            cUsuarioAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRTOTVS');
//            cSenhaAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRSENHATOTVS');
            //vApi.PullRequest.SetBaseAuthenticator('JOBWSINTTD', 'WSTD2020');
            if TFuncoes.UsuarioSenhaRest(cUsuarioAutenticacao, cSenhaAutenticacao) = False then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Patch' + ' Erro Usuario autenticação WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            if pBoby.Trim.IsEmpty = False then
                vApi.PullRequest.Setbody(pBoby);

            cRetornoTotvs := vApi.Patch(pOk);

            if not TramentoDeErro(cRetornoTotvs) then
            begin
                LogWrite(Self.QualifiedClassName + '.Patch');
                LogWrite('Erro ao executar API TOTVS ' + cUrlBase);
                LogWrite('Código Status: ' + vApi.StatusCode.ToString);
                LogWrite('Status texto: ' + vApi.StatusText);
                LogWrite(cRetornoTotvs);
                if vApi.StatusCode = 404 then
                    pOk := True;
                Exit;
            end;

            try
                FjArrayTotvs := TJSONObject.ParseJSONValue(cRetornoTotvs) as TJSONArray;

                pOk := True;
            except
                on E: Exception do
                begin
                    LogWriteLinhaInicio;
                    LogWrite(Self.QualifiedClassName + '.Patch');
                    LogWrite(E.Message);
                    LogWriteLinhaFinal;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Patch');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        Result := Self;

        if FInstance <> nil then
        begin
            FreeAndNil(FInstance);
            FInstance := nil;
        end;
    end;
end;

function TServicesApiTotvs<T>.Post(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>;
var
    cUrlBase: String;
    vApi: iAPIGeneric;
    i: Integer;
    cUrlConsulta: String;
    cFilial: String;
    cAPI: String;
    irtti: iSimpleRTTI<T>;
    FInstance: T;
    cTenantId: string;
    cTenantIdCampo: string;
    cRetornoTotvs: string;
  cUsuarioAutenticacao: string;
  cSenhaAutenticacao: string;
begin
    cUrlConsulta := '';
    cFilial := '';
    FInstance := nil;
    pOk := False;
    try
        try
            vApi := TAPIGeneric.New;

            for i := 0 to pParams.Count - 1 do
            begin
                if TAPiParams(pParams.Items[i]).Param = 'url' then
                    cUrlConsulta := TAPiParams(pParams.Items[i]).Value
                else if TAPiParams(pParams.Items[i]).Param = 'tenantid' then
                begin
                    cFilial := TAPiParams(pParams.Items[i]).Value;
                    cTenantId := TFuncoes.EmpresaCodigo + ',' + cFilial;
                    cTenantIdCampo := 'Tenantid';
                    vApi.PullRequest.Setparams(cTenantIdCampo, cTenantId);
                end
                else
                    vApi.PullRequest.Setparams(TAPiParams(pParams.Items[i]).Param, TAPiParams(pParams.Items[i]).Value);
            end;

            if cFilial.Trim.IsEmpty then
            begin
                cFilial := dmSistemas.FConfig.FilialStartCodigo;
                // AddMenErro('Erro ao consultar API TOTVS, filial deve estar preenchida!');
                // Exit;
            end;

            cUrlBase := TFuncoes.ParametroValor(cFilial, 'APITOVBASE', '');

            if cUrlBase.Trim.IsEmpty then
            begin
                LogWrite(Self.QualifiedClassName + '.Post');
                LogWrite('urlbase em branco!');
                Exit;
            end;

            FInstance := T.Create;
            irtti := TSimpleRTTI<T>.New(FInstance);
            irtti.TableApi(cAPI);
            cUrlBase := cUrlBase + cAPI;

            if cUrlConsulta.Trim.IsEmpty = False then
            begin
                cUrlBase := cUrlBase + '/' + cUrlConsulta;
            end;

            vApi.PullRequest.Seturl(cUrlBase);
//            cUsuarioAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRTOTVS');
//            cSenhaAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRSENHATOTVS');
            //vApi.PullRequest.SetBaseAuthenticator('JOBWSINTTD', 'WSTD2020');
            if TFuncoes.UsuarioSenhaRest(cUsuarioAutenticacao, cSenhaAutenticacao) = False then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Post' + ' Erro Usuario autenticação WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            if pBoby.Trim.IsEmpty = False then
                vApi.PullRequest.Setbody(pBoby);

            cRetornoTotvs := vApi.Post(pOk);

            if not TramentoDeErro(cRetornoTotvs) then
            begin
                LogWrite(Self.QualifiedClassName + '.Post');
                LogWrite('Erro ao executar API TOTVS ' + cUrlBase);
                LogWrite('Código Status: ' + vApi.StatusCode.ToString);
                LogWrite('Status texto: ' + vApi.StatusText);
                LogWrite(cRetornoTotvs);
                if vApi.StatusCode = 404 then
                    pOk := True;
                Exit;
            end;

            try
                FjArrayTotvs := TJSONObject.ParseJSONValue(cRetornoTotvs) as TJSONArray;

                pOk := True;
            except
                on E: Exception do
                begin
                    LogWriteLinhaInicio;
                    LogWrite(Self.QualifiedClassName + '.Post');
                    LogWrite(E.Message);
                    LogWriteLinhaFinal;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Post');
                LogWrite(E.Message);
                LogWrite(cRetornoTotvs);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        Result := Self;

        if FInstance <> nil then
        begin
            FreeAndNil(FInstance);
            FInstance := nil;
        end;
    end;
end;

function TServicesApiTotvs<T>.Put(pParams: TList; pBoby: String; var pOk: Boolean): iServicesApiTotvs<T>;
var
    cUrlBase: String;
    vApi: iAPIGeneric;
    i: Integer;
    cUrlConsulta: String;
    cFilial: String;
    cAPI: String;
    irtti: iSimpleRTTI<T>;
    FInstance: T;
    cTenantId: string;
    cTenantIdCampo: string;
    cRetornoTotvs: string;
  cUsuarioAutenticacao: string;
  cSenhaAutenticacao: string;
begin
    cUrlConsulta := '';
    cFilial := '';
    FInstance := nil;
    pOk := False;
    try
        try
            vApi := TAPIGeneric.New;

            for i := 0 to pParams.Count - 1 do
            begin
                if TAPiParams(pParams.Items[i]).Param = 'url' then
                    cUrlConsulta := TAPiParams(pParams.Items[i]).Value
                else if TAPiParams(pParams.Items[i]).Param = 'tenantid' then
                begin
                    cFilial := TAPiParams(pParams.Items[i]).Value;
                    cTenantId := TFuncoes.EmpresaCodigo + ',' + cFilial;
                    cTenantIdCampo := 'Tenantid';
                    vApi.PullRequest.Setparams(cTenantIdCampo, cTenantId);
                end
                else
                    vApi.PullRequest.Setparams(TAPiParams(pParams.Items[i]).Param, TAPiParams(pParams.Items[i]).Value);
            end;

            if cFilial.Trim.IsEmpty then
            begin
                cFilial := dmSistemas.FConfig.FilialStartCodigo;
                // AddMenErro('Erro ao consultar API TOTVS, filial deve estar preenchida!');
                // Exit;
            end;

            cUrlBase := TFuncoes.ParametroValor(cFilial, 'APITOVBASE', '');

            if cUrlBase.Trim.IsEmpty then
            begin
                LogWrite(Self.QualifiedClassName + '.Put');
                LogWrite('urlbase em branco!');
                Exit;
            end;

            FInstance := T.Create;
            irtti := TSimpleRTTI<T>.New(FInstance);
            irtti.TableApi(cAPI);
            cUrlBase := cUrlBase + cAPI;

            if cUrlConsulta.Trim.IsEmpty = False then
            begin
                cUrlBase := cUrlBase + '/' + cUrlConsulta;
            end;

            if pBoby.Trim.IsEmpty = False then
                vApi.PullRequest.Setbody(pBoby);

            vApi.PullRequest.Seturl(cUrlBase);
//            cUsuarioAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRTOTVS');
//            cSenhaAutenticacao := TFuncoes.ParametroValor(cFilial, 'APIUSRSENHATOTVS');
            //vApi.PullRequest.SetBaseAuthenticator('JOBWSINTTD', 'WSTD2020');
            if TFuncoes.UsuarioSenhaRest(cUsuarioAutenticacao, cSenhaAutenticacao) = False then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Put' + ' Erro Usuario autenticação WebService Consulta TOTVS está em branco');
                LogWriteLinhaFinal;
                Exit;
            end;

            cRetornoTotvs := vApi.Put(pOk);

            if not TramentoDeErro(cRetornoTotvs) then
            begin
                LogWrite(Self.QualifiedClassName + '.Put');
                LogWrite('Erro ao conultar API TOTVS ' + cUrlBase);
                LogWrite('Código Status: ' + vApi.StatusCode.ToString);
                LogWrite('Status texto: ' + vApi.StatusText);
                LogWrite(cRetornoTotvs);
                if vApi.StatusCode = 404 then
                    pOk := True;
                Exit;
            end;

            try
                FjArrayTotvs := TJSONObject.ParseJSONValue(cRetornoTotvs) as TJSONArray;

                pOk := True;
            except
                on E: Exception do
                begin
                    LogWriteLinhaInicio;
                    LogWrite(Self.QualifiedClassName + '.Put');
                    LogWrite(E.Message);
                    LogWriteLinhaFinal;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Put');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        Result := Self;

        if FInstance <> nil then
        begin
            FreeAndNil(FInstance);
            FInstance := nil;
        end;
    end;
end;

function TServicesApiTotvs<T>.TramentoDeErro(var pJson: String): Boolean;
var
    jObj: TJSONObject;
    cStatus: String;
    lAchouCampo: Boolean;
begin
    Result := False;
    jObj := nil;
    try
        try
            if pJson = EmptyStr then
            begin
                LogWrite(Self.QualifiedClassName + '.TramentoDeErro');
                LogWrite('Nenhum retorno!');
                Exit;
            end;

            jObj := TFuncoes.JsonToObject(pJson);

            if jObj = nil then
            begin
                LogWrite(Self.QualifiedClassName + '.TramentoDeErro');
                LogWrite('O resultado da API não foi possível converter em Objeto!');
                Exit;
            end;

            cStatus := TFuncoes.GetForFieldValue(jObj, 'STATUS', lAchouCampo);

            if cStatus = EmptyStr then
            begin
                LogWrite(Self.QualifiedClassName + '.TramentoDeErro');
                LogWrite('Status resposta não encontrado!');
                Exit;
            end;

            if cStatus <> 'SUCESSO' then
            begin
                LogWrite(Self.QualifiedClassName + '.TramentoDeErro');
                LogWrite('Status: ' + cStatus);
                LogWrite('Mensagem: ' + TFuncoes.GetForFieldValue(jObj, 'MENSAGEM', lAchouCampo));
                Exit;
            end;

            pJson := TFuncoes.GetForFieldValue(jObj, 'RESPOSTA', lAchouCampo);

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.TramentoDeErro');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        if jObj <> nil then
            jObj.Destroy;
    end;
end;

{ TRetornoTOTVS }

constructor TRetornoTOTVS.Create;
begin

end;

destructor TRetornoTOTVS.Destroy;
begin

    inherited;
end;

procedure TRetornoTOTVS.SetCLOSE_SECONDS(const Value: Currency);
begin
    FCLOSE_SECONDS := Value;
end;

procedure TRetornoTOTVS.SetCLOSE_TIME(const Value: String);
begin
    FCLOSE_TIME := Value;
end;

procedure TRetornoTOTVS.SetELAPTIME_MILLISECONDS(const Value: Currency);
begin
    FELAPTIME_MILLISECONDS := Value;
end;

procedure TRetornoTOTVS.SetINIT_SECONDS(const Value: Currency);
begin
    FINIT_SECONDS := Value;
end;

procedure TRetornoTOTVS.SetINIT_TIME(const Value: string);
begin
    FINIT_TIME := Value;
end;

procedure TRetornoTOTVS.SetMENSAGEM(const Value: String);
begin
    FMENSAGEM := Value;
end;

// procedure TRetornoTOTVS.SetRESPOSTA(const Value: TJSONArray);
// begin
// FRESPOSTA := Value;
// end;

procedure TRetornoTOTVS.SetSTATUS(const Value: String);
begin
    FSTATUS := Value;
end;

end.
