unit UsuarioAfastamente_TOTVS_Dao;

interface

uses
    REST.Types,
    System.JSON,
    System.SysUtils,
    System.Classes,
    REST.JSON,
    System.Generics.Collections,
    UsuarioAfastamente_TOTVS_Entity;


type
    iUsuarioAfastamente_TOTVS_Dao = interface
        ['{AC5BE096-7F35-4F97-8E0E-11E36752E988}']
        function consultar(pFilialLogada, pCodigoMatricula: String; var pDadosAfastamento: TObjectList<TUsuarioAfastamento_TOTVS_Entity>): Boolean;
    end;

    TUsuarioAfastamente_TOTVS_Dao = class(TInterfacedObject, iUsuarioAfastamente_TOTVS_Dao)
        private
            _cMensagem: String;
            procedure AddMen(pMensagem: String);
        public
            constructor Create;
            destructor Destroy; override;

            class function New: iUsuarioAfastamente_TOTVS_Dao;

            function consultar(pFilialLogada, pCodigoMatricula: String; var pDadosAfastamento: TObjectList<TUsuarioAfastamento_TOTVS_Entity>): Boolean;
    end;

implementation

uses
    clsFuncoes,
    Util_Json,
    Lib.Rest.Json_TOTVS,
    Entity.Rest.Json;

{ TUsuarioAfastamente_TOTVS_Dao }

procedure TUsuarioAfastamente_TOTVS_Dao.AddMen(pMensagem: String);
begin
    if _cMensagem.IsEmpty = False then
        _cMensagem := _cMensagem + TFuncoes.Enter(1);

    _cMensagem := _cMensagem + pMensagem;
end;

function TUsuarioAfastamente_TOTVS_Dao.consultar(pFilialLogada, pCodigoMatricula: String; var pDadosAfastamento: TObjectList<TUsuarioAfastamento_TOTVS_Entity>): Boolean;
var
    iTotvsApi: iServicesApiTotvs<TUsuarioAfastamento_TOTVS_Entity>;
    ParamsApi: TList;
    cResposta: String;
    cStatus: String;
    cMensagem: String;
    FJsonArray: TJSONArray;
begin
    Result := False;
    FJsonArray := nil;
    try
        try
            ParamsApi := TList.Create;
            ParamsApi.Add(TAPiHeader.Create('pFilial', ''));
            ParamsApi.Add(TAPiHeader.Create('pMatricula', pCodigoMatricula));
            ParamsApi.Add(TAPiHeader.Create('pNome', ''));

            iTotvsApi := TServicesApiTotvs<TUsuarioAfastamento_TOTVS_Entity>.New;

            iTotvsApi.Find(ParamsApi, Result, pDadosAfastamento);
            if not Result then
            begin
                Exit;
            end;
            // iTotvsApi.ToJsonArray(FJArray);

            Result := True;

        except
            on E: Exception do
            begin
                AddMen('Erro ao consultar afastamento do usuário');
                AddMen('Matricula: ' + pCodigoMatricula);
                AddMen(E.Message);
            end;
        end;
    finally
        if ParamsApi <> nil then
        begin
            for var i := 0 to ParamsApi.Count - 1 do
                TAPiHeader(ParamsApi.Items[i]).Destroy;
            FreeAndNil(ParamsApi);
            ParamsApi := nil;
        end;
    end;
end;

constructor TUsuarioAfastamente_TOTVS_Dao.Create;
begin
    _cMensagem := '';
end;

destructor TUsuarioAfastamente_TOTVS_Dao.Destroy;
begin

    inherited;
end;

class function TUsuarioAfastamente_TOTVS_Dao.New: iUsuarioAfastamente_TOTVS_Dao;
begin
    Result := Self.Create;
end;

end.
