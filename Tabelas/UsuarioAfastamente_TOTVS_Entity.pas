unit UsuarioAfastamente_TOTVS_Entity;

interface

uses
    SimpleAttributes;

type
    [Tabela('SRA', 'TDAPIUsuario/ConsultaAfastamento', '1')]
    TUsuarioAfastamento_TOTVS_Entity = class
        private
            Fdemissao: String;
            Ffilial: String;
            FdataIniAfa: String;
            FrescRai: String;
            Fmat: String;
            FdataFimAfa: String;
            FsitFolha: String;
            Fvend: String;
            FdescAfa: String;
            FtipoAfa: String;
            Fnome: String;
            procedure SetdataFimAfa(const Value: String);
            procedure SetdataIniAfa(const Value: String);
            procedure Setdemissao(const Value: String);
            procedure SetdescAfa(const Value: String);
            procedure Setfilial(const Value: String);
            procedure Setmat(const Value: String);
            procedure Setnome(const Value: String);
            procedure SetrescRai(const Value: String);
            procedure SetsitFolha(const Value: String);
            procedure SettipoAfa(const Value: String);
            procedure Setvend(const Value: String);
        public
            constructor Create;
            destructor Destroy; override;

            property filial: String read Ffilial write Setfilial;
            property nome: String read Fnome write Setnome;
            property mat: String read Fmat write Setmat;
            property sitFolha: String read FsitFolha write SetsitFolha;
            property vend: String read Fvend write Setvend;
            property demissao: String read Fdemissao write Setdemissao;
            property rescRai: String read FrescRai write SetrescRai;
            property dataIniAfa: String read FdataIniAfa write SetdataIniAfa;
            property dataFimAfa: String read FdataFimAfa write SetdataFimAfa;
            property tipoAfa: String read FtipoAfa write SettipoAfa;
            property descAfa: String read FdescAfa write SetdescAfa;
    end;

implementation

{ TUsuarioAfastamento_TOTVS_Entity }

constructor TUsuarioAfastamento_TOTVS_Entity.Create;
begin

end;

destructor TUsuarioAfastamento_TOTVS_Entity.Destroy;
begin

    inherited;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.SetdataFimAfa(const Value: String);
begin
    FdataFimAfa := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.SetdataIniAfa(const Value: String);
begin
    FdataIniAfa := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.Setdemissao(const Value: String);
begin
    Fdemissao := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.SetdescAfa(const Value: String);
begin
    FdescAfa := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.Setfilial(const Value: String);
begin
    Ffilial := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.Setmat(const Value: String);
begin
    Fmat := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.Setnome(const Value: String);
begin
    Fnome := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.SetrescRai(const Value: String);
begin
    FrescRai := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.SetsitFolha(const Value: String);
begin
    FsitFolha := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.SettipoAfa(const Value: String);
begin
    FtipoAfa := Value;
end;

procedure TUsuarioAfastamento_TOTVS_Entity.Setvend(const Value: String);
begin
    Fvend := Value;
end;

end.
