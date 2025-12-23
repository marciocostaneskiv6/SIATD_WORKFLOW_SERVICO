unit SIATD.Controller;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    System.JSON,
    Model.DaoGeneric,
    Entity.Workflow.Tarefas,
    Entity.Email.FilaEnvio,
    Entity.ClienteSIATD_ZM1,
    Entity.ProdutoSIATD_ZM0,
    Entity.ClienteAtividadeSIATD_ZM2,
    Entity.FuncionarioSIATD_ZM3,
    Entity.VendedorSIATD_ZM4,
    Entity.ProdutoGrupoTributacaoSIATD_ZM6,
    Entity.ProdutoRegraComissaoAplicadaSIATD_ZM7,
    Entity.EmpresaFilial_SIATD,
    Entity.OrcamentoCabecalho_SIATD_SZ3,
    Entity.LinkPagDados_SIATD_ZMF;


// Utils.RespostaPadrao,
// SIATD.Entity.UsuarioAlcada,
// SIATD.Entity.Usuario,
// SIATD.Entity.UsuarioFiliaisAcesso,
// SIATD.Entity.Filial,
// SIATD.Entity.TipoDeEntrega,
// SELFCOLOR.Entity.Grupo,
// SELFCOLOR.Entity.Cores,
// SELFCOLOR.Entity.Produtos,
// SELFCOLOR.Entity.Embalagens,
// SHERWINWILLIAMS.Entity.Colecao,
// SISTEMATINTOMETRICO.Entity.Formulas,
// SHERWINWILLIAMS.Entity.Embalagens,
// SHERWINWILLIAMS.Entity.Produtos,
// SHERWINWILLIAMS.Entity.Bases,
// SHERWINWILLIAMS.Entity.Cores,
// SIATD.Entity.CondicaoDePagamento,
// SIATD.Entity.HistoricoLibacao, SIATD.Entity.Token,
// SIATD.Entity.ProdutoBloqueio, SIATD.Entity.ClienteLogLimiteCredito,
// Horse.Request,
// SIATD.Entity.HistoricoLibacao,
// SIATD.Entity.OrcamentoListar,
// SIATD.Entity.Token,
// SIATD.Entity.TabelaCalculoTaxasJuros,
// SIATD.Entity.ClienteLogLimiteCredito,
// SIATD.Entity.ProdutoBloqueio,

// SIATD.Entity.OrcamentoItem,
// SIATD.Entity.OrcamentoPagamento,
// ;

type
    iControllerEntity<T: class> = interface;

    iController = interface
        ['{8CAE83D3-06BE-49A6-B281-F9D51C52B5CC}']
        function WorkflowTarefa: iControllerEntity<TWorkflowTarefa>;
        function EmailFilaEnvioZA2: iControllerEntity<TEmailFilaEnvioZA2>;
        function Cliente_ZM1: iControllerEntity<TCliente_ZM1>;
        function Produto_ZM0: iControllerEntity<TProduto_ZM0>;
        function ClienteAtividade_ZM2: iControllerEntity<TClienteAtividade_ZM2>;
        function Funcionario_ZM3: iControllerEntity<TFuncionario_ZM3>;
        function Vendedor_ZM4: iControllerEntity<TVendedor_ZM4>;
        function ProdutoGrupoTributacao_ZM6: iControllerEntity<TProdutoGrupoTributacao_ZM6>;
        function ProdutoRegraComissaAplicada_ZM7: iControllerEntity<TProdutoRegraComissaAplicada_ZM7>;

        function EmpresaFilial_SIATD: iControllerEntity<TEmpresaFilial_SIATD>;

        // function UsuarioSIATD: iControllerEntity<TUsuarioSIATD>;
        // function UsuarioALcadaSIATD: iControllerEntity<TUsuarioALcadaSIATD>;
        // function UsuarioFiliaisAcessoSIATD: iControllerEntity<TUsuarioFilialAcessoSIATD>;

        // function FilialSIATD: iControllerEntity<TFilialSIATD>;

        // function TipoDeEntregaSIATD: iControllerEntity<TTipoDeEntrega>;

        // function Selfcolor_Grupo: iControllerEntity<TSelfcolor_Grupo>;
        // function Selfcolor_Cores: iControllerEntity<TSelfcolor_Cores>;
        // function Selfcolor_Produtos: iControllerEntity<TSelfcolor_Produtos>;
        // function Selfcolor_Embalagens: iControllerEntity<TSelfcolor_Embalagens>;

        // function SherwinWilliams_Colecao: iControllerEntity<TSherwinWilliams_Colecao>;
        // function SherwinWilliams_Formulas: iControllerEntity<TSistemaTintometrico_Formulas>;
        // function SherwinWilliams_Embalagens: iControllerEntity<TSherwinWilliams_Embalagens>;
        // function SherwinWilliams_Bases: iControllerEntity<TSherwinWilliams_Bases>;
        // function SherwinWilliams_Produtos: iControllerEntity<TSherwinWilliams_Produtos>;
        // function SherwinWilliams_Cores: iControllerEntity<TSherwinWilliams_Cores>;

        // function CondicaoDePagamentoSIATD: iControllerEntity<TCondicaoDePagamentoSIATD>;
        //
        // function TabelaCalculoTaxasJurosSIATD: iControllerEntity<TTabelaCalculoTaxasJuros>;
        // function OrcamentoListarSIATD: iControllerEntity<TOrcamentoListar>;
        function OrcamentoCabecalhoSZ3: iControllerEntity<TOrcamentoCabecalhoSZ3>;
        // function OrcamentoItem: iControllerEntity<TOrcamentoItemSZ6>;
        // function OrcamentoPagamento: iControllerEntity<TOrcamentoPagamentoSZ9>;
        // function HistoricoLiberacaoSIATD: iControllerEntity<THistoricoLiberacao>;
        // function TokenLiberacao: iControllerEntity<TTokenLiberacao>;
        // function ProdutoBloqueios: iControllerEntity<TProdutoBloqueios>;
        // function ClienteLimiteCreditoLog: iControllerEntity<TClienteLimiteCreditoLog>;
        //
        function LinkPag_DadosZMF: iControllerEntity<TLinkPag_DadosZMF>;
    end;

    iControllerEntity<T: class> = interface
        ['{17ADA546-FDFD-4880-989F-93B2A1524A7D}']
        // function &End: iController;
        function This: iDAOGeneric<T>;
    end;

type
    TController = class(TInterfacedObject, iController)
        private
            FWorkflowTarefa: iControllerEntity<TWorkflowTarefa>;
            FEmailFilaEnvioZA2: iControllerEntity<TEmailFilaEnvioZA2>;
            FCliente_ZM1: iControllerEntity<TCliente_ZM1>;
            FProduto_ZM0: iControllerEntity<TProduto_ZM0>;
            FClienteAtividade_ZM2: iControllerEntity<TClienteAtividade_ZM2>;
            FFuncionario_ZM3: iControllerEntity<TFuncionario_ZM3>;
            FVendedor_ZM4: iControllerEntity<TVendedor_ZM4>;
            FProdutoGrupoTributacao_ZM6: iControllerEntity<TProdutoGrupoTributacao_ZM6>;
            FProdutoRegraComissaAplicada_ZM7: iControllerEntity<TProdutoRegraComissaAplicada_ZM7>;

            FEmpresaFilial_SIATD: iControllerEntity<TEmpresaFilial_SIATD>;
            // FUsuarioSIATD: iControllerEntity<TUsuarioSIATD>;
            // FUsuarioALcadaSIATD: iControllerEntity<TUsuarioALcadaSIATD>;
            // FUsuarioFiliaisAcessoSIATD: iControllerEntity<TUsuarioFilialAcessoSIATD>;
            //
            // FFilialSIATD: iControllerEntity<TFilialSIATD>;
            //
            // FTipoDeEntregaSIATD: iControllerEntity<TTipoDeEntrega>;
            //
            // FSelfcolor_Grupo: iControllerEntity<TSelfcolor_Grupo>;
            // FSelfcolor_Cores: iControllerEntity<TSelfcolor_Cores>;
            // FSelfcolor_Produtos: iControllerEntity<TSelfcolor_Produtos>;
            // FSelfcolor_Embalagens: iControllerEntity<TSelfcolor_Embalagens>;
            //
            // FSherwinWilliams_Colecao: iControllerEntity<TSherwinWilliams_Colecao>;
            // FSherwinWilliams_Formulas: iControllerEntity<TSistemaTintometrico_Formulas>;
            // FSherwinWilliams_Embalagens: iControllerEntity<TSherwinWilliams_Embalagens>;
            // FSherwinWilliams_Bases: iControllerEntity<TSherwinWilliams_Bases>;
            // FSherwinWilliams_Produtos: iControllerEntity<TSherwinWilliams_Produtos>;
            // FSherwinWilliams_Cores: iControllerEntity<TSherwinWilliams_Cores>;
            //
            // FCondicaoDePagamentoSIATD: iControllerEntity<TCondicaoDePagamentoSIATD>;
            //
            // FTabelaCalculoTaxasJurosSIATD: iControllerEntity<TTabelaCalculoTaxasJuros>;
            // FOrcamentoListarSIATD: iControllerEntity<TOrcamentoListar>;
            FOrcamentoCabecalhoSZ3: iControllerEntity<TOrcamentoCabecalhoSZ3>;
            // FOrcamentoItem: iControllerEntity<TOrcamentoItemSZ6>;
            // FOrcamentoPagamento: iControllerEntity<TOrcamentoPagamentoSZ9>;
            // FHistoricoLiberacaoSIATD: iControllerEntity<THistoricoLiberacao>;
            // FTokenLiberacao: iControllerEntity<TTokenLiberacao>;
            // FProdutoBloqueios: iControllerEntity<TProdutoBloqueios>;
            // FClienteLimiteCreditoLog: iControllerEntity<TClienteLimiteCreditoLog>;
            //
            FLinkPag_DadosZMF: iControllerEntity<TLinkPag_DadosZMF>;
        public
            constructor Create;
            destructor Destroy; override;
            class function New: iController;

            function WorkflowTarefa: iControllerEntity<TWorkflowTarefa>;
            function EmailFilaEnvioZA2: iControllerEntity<TEmailFilaEnvioZA2>;
            function Cliente_ZM1: iControllerEntity<TCliente_ZM1>;
            function Produto_ZM0: iControllerEntity<TProduto_ZM0>;
            function ClienteAtividade_ZM2: iControllerEntity<TClienteAtividade_ZM2>;
            function Funcionario_ZM3: iControllerEntity<TFuncionario_ZM3>;
            function Vendedor_ZM4: iControllerEntity<TVendedor_ZM4>;
            function ProdutoGrupoTributacao_ZM6: iControllerEntity<TProdutoGrupoTributacao_ZM6>;
            function ProdutoRegraComissaAplicada_ZM7: iControllerEntity<TProdutoRegraComissaAplicada_ZM7>;

            function EmpresaFilial_SIATD: iControllerEntity<TEmpresaFilial_SIATD>;

            // function UsuarioSIATD: iControllerEntity<TUsuarioSIATD>;
            // function UsuarioALcadaSIATD: iControllerEntity<TUsuarioALcadaSIATD>;
            // function UsuarioFiliaisAcessoSIATD: iControllerEntity<TUsuarioFilialAcessoSIATD>;
            //
            // function FilialSIATD: iControllerEntity<TFilialSIATD>;
            //
            // function TipoDeEntregaSIATD: iControllerEntity<TTipoDeEntrega>;
            //
            // function Selfcolor_Grupo: iControllerEntity<TSelfcolor_Grupo>;
            // function Selfcolor_Cores: iControllerEntity<TSelfcolor_Cores>;
            // function Selfcolor_Produtos: iControllerEntity<TSelfcolor_Produtos>;
            // function Selfcolor_Embalagens: iControllerEntity<TSelfcolor_Embalagens>;
            //
            // function SherwinWilliams_Colecao: iControllerEntity<TSherwinWilliams_Colecao>;
            // function SherwinWilliams_Formulas: iControllerEntity<TSistemaTintometrico_Formulas>;
            // function SherwinWilliams_Embalagens: iControllerEntity<TSherwinWilliams_Embalagens>;
            // function SherwinWilliams_Bases: iControllerEntity<TSherwinWilliams_Bases>;
            // function SherwinWilliams_Produtos: iControllerEntity<TSherwinWilliams_Produtos>;
            // function SherwinWilliams_Cores: iControllerEntity<TSherwinWilliams_Cores>;
            //
            // function CondicaoDePagamentoSIATD: iControllerEntity<TCondicaoDePagamentoSIATD>;
            //
            // function TabelaCalculoTaxasJurosSIATD: iControllerEntity<TTabelaCalculoTaxasJuros>;
            // function OrcamentoListarSIATD: iControllerEntity<TOrcamentoListar>;
            function OrcamentoCabecalhoSZ3: iControllerEntity<TOrcamentoCabecalhoSZ3>;
            // function OrcamentoItem: iControllerEntity<TOrcamentoItemSZ6>;
            // function OrcamentoPagamento: iControllerEntity<TOrcamentoPagamentoSZ9>;
            // function HistoricoLiberacaoSIATD: iControllerEntity<THistoricoLiberacao>;
            // function TokenLiberacao: iControllerEntity<TTokenLiberacao>;
            // function ProdutoBloqueios: iControllerEntity<TProdutoBloqueios>;
            // function ClienteLimiteCreditoLog: iControllerEntity<TClienteLimiteCreditoLog>;
            //
            function LinkPag_DadosZMF: iControllerEntity<TLinkPag_DadosZMF>;
    end;

type
    TControllerGeneric<T: class, constructor> = class(TInterfacedObject, iControllerEntity<T>)
        private
            FModel: iDAOGeneric<T>;
            [weak]
            FParent: iController;
        public
            constructor Create(Parent: iController);
            destructor Destroy; override;
            class function New(Parent: iController): iControllerEntity<T>;
            function This: iDAOGeneric<T>;
            // function &End: iController;
    end;

implementation

uses
    REST.JSON, dmSistema;

{ TController }

constructor TController.Create;
begin

end;

destructor TController.Destroy;
begin

    inherited;
end;

class function TController.New: iController;
begin
    Result := Self.Create;
end;

function TController.WorkflowTarefa: iControllerEntity<TWorkflowTarefa>;
begin
    if not Assigned(FWorkflowTarefa) then
        FWorkflowTarefa := TControllerGeneric<TWorkflowTarefa>.New(Self);

    Result := FWorkflowTarefa;
end;

function TController.EmailFilaEnvioZA2: iControllerEntity<TEmailFilaEnvioZA2>;
begin
    if not Assigned(FEmailFilaEnvioZA2) then
        FEmailFilaEnvioZA2 := TControllerGeneric<TEmailFilaEnvioZA2>.New(Self);

    Result := FEmailFilaEnvioZA2;
end;

function TController.Cliente_ZM1: iControllerEntity<TCliente_ZM1>;
begin
    if not Assigned(FCliente_ZM1) then
        FCliente_ZM1 := TControllerGeneric<TCliente_ZM1>.New(Self);

    Result := FCliente_ZM1;
end;

function TController.Produto_ZM0: iControllerEntity<TProduto_ZM0>;
begin
    if not Assigned(FProduto_ZM0) then
        FProduto_ZM0 := TControllerGeneric<TProduto_ZM0>.New(Self);

    Result := FProduto_ZM0;
end;

function TController.ClienteAtividade_ZM2: iControllerEntity<TClienteAtividade_ZM2>;
begin
    if not Assigned(FClienteAtividade_ZM2) then
        FClienteAtividade_ZM2 := TControllerGeneric<TClienteAtividade_ZM2>.New(Self);

    Result := FClienteAtividade_ZM2;
end;

function TController.Funcionario_ZM3: iControllerEntity<TFuncionario_ZM3>;
begin
    if not Assigned(FFuncionario_ZM3) then
        FFuncionario_ZM3 := TControllerGeneric<TFuncionario_ZM3>.New(Self);

    Result := FFuncionario_ZM3;
end;

function TController.Vendedor_ZM4: iControllerEntity<TVendedor_ZM4>;
begin
    if not Assigned(FVendedor_ZM4) then
        FVendedor_ZM4 := TControllerGeneric<TVendedor_ZM4>.New(Self);

    Result := FVendedor_ZM4;
end;

function TController.ProdutoGrupoTributacao_ZM6: iControllerEntity<TProdutoGrupoTributacao_ZM6>;
begin
    if not Assigned(FProdutoGrupoTributacao_ZM6) then
        FProdutoGrupoTributacao_ZM6 := TControllerGeneric<TProdutoGrupoTributacao_ZM6>.New(Self);

    Result := FProdutoGrupoTributacao_ZM6;
end;

function TController.ProdutoRegraComissaAplicada_ZM7: iControllerEntity<TProdutoRegraComissaAplicada_ZM7>;
begin
    if not Assigned(FProdutoRegraComissaAplicada_ZM7) then
        FProdutoRegraComissaAplicada_ZM7 := TControllerGeneric<TProdutoRegraComissaAplicada_ZM7>.New(Self);

    Result := FProdutoRegraComissaAplicada_ZM7;
end;

function TController.EmpresaFilial_SIATD: iControllerEntity<TEmpresaFilial_SIATD>;
begin
    if not Assigned(FEmpresaFilial_SIATD) then
        FEmpresaFilial_SIATD := TControllerGeneric<TEmpresaFilial_SIATD>.New(Self);

    Result := FEmpresaFilial_SIATD;
end;


// function TController.UsuarioSIATD: iControllerEntity<TUsuarioSIATD>;
// begin
// if not Assigned(FUsuarioSIATD) then
// FUsuarioSIATD := TControllerGeneric<TUsuarioSIATD>.New(Self);
//
// Result := FUsuarioSIATD;
// end;

// function TController.UsuarioALcadaSIATD: iControllerEntity<TUsuarioALcadaSIATD>;
// begin
// if not Assigned(FUsuarioALcadaSIATD) then
// FUsuarioALcadaSIATD := TControllerGeneric<TUsuarioALcadaSIATD>.New(Self);
//
// Result := FUsuarioALcadaSIATD;
// end;

// function TController.UsuarioFiliaisAcessoSIATD: iControllerEntity<TUsuarioFilialAcessoSIATD>;
// begin
// if not Assigned(FUsuarioFiliaisAcessoSIATD) then
// FUsuarioFiliaisAcessoSIATD := TControllerGeneric<TUsuarioFilialAcessoSIATD>.New(Self);
//
// Result := FUsuarioFiliaisAcessoSIATD;
// end;

// function TController.FilialSIATD: iControllerEntity<TFilialSIATD>;
// begin
// if not Assigned(FFilialSIATD) then
// FFilialSIATD := TControllerGeneric<TFilialSIATD>.New(Self);
//
// Result := FFilialSIATD;
// end;

// function TController.TipoDeEntregaSIATD: iControllerEntity<TTipoDeEntrega>;
// begin
// if not Assigned(FTipoDeEntregaSIATD) then
// FTipoDeEntregaSIATD := TControllerGeneric<TTipoDeEntrega>.New(Self);
//
// Result := FTipoDeEntregaSIATD;
// end;

// function TController.Selfcolor_Grupo: iControllerEntity<TSelfcolor_Grupo>;
// begin
// if not Assigned(FSelfcolor_Grupo) then
// FSelfcolor_Grupo := TControllerGeneric<TSelfcolor_Grupo>.New(Self);
//
// Result := FSelfcolor_Grupo;
// end;

// function TController.Selfcolor_Cores: iControllerEntity<TSelfcolor_Cores>;
// begin
// if not Assigned(FSelfcolor_Cores) then
// FSelfcolor_Cores := TControllerGeneric<TSelfcolor_Cores>.New(Self);
//
// Result := FSelfcolor_Cores;
// end;

// function TController.Selfcolor_Produtos: iControllerEntity<TSelfcolor_Produtos>;
// begin
// if not Assigned(FSelfcolor_Produtos) then
// FSelfcolor_Produtos := TControllerGeneric<TSelfcolor_Produtos>.New(Self);
//
// Result := FSelfcolor_Produtos;
// end;

// function TController.Selfcolor_Embalagens: iControllerEntity<TSelfcolor_Embalagens>;
// begin
// if not Assigned(FSelfcolor_Embalagens) then
// FSelfcolor_Embalagens := TControllerGeneric<TSelfcolor_Embalagens>.New(Self);
//
// Result := FSelfcolor_Embalagens;
// end;

// function TController.SherwinWilliams_Colecao: iControllerEntity<TSherwinWilliams_Colecao>;
// begin
// if not Assigned(FSherwinWilliams_Colecao) then
// FSherwinWilliams_Colecao := TControllerGeneric<TSherwinWilliams_Colecao>.New(Self);
//
// Result := FSherwinWilliams_Colecao;
// end;
//
// function TController.SherwinWilliams_Formulas: iControllerEntity<TSistemaTintometrico_Formulas>;
// begin
// if not Assigned(FSherwinWilliams_Formulas) then
// FSherwinWilliams_Formulas := TControllerGeneric<TSistemaTintometrico_Formulas>.New(Self);
//
// Result := FSherwinWilliams_Formulas;
// end;
//
// function TController.SherwinWilliams_Embalagens: iControllerEntity<TSherwinWilliams_Embalagens>;
// begin
// if not Assigned(FSherwinWilliams_Embalagens) then
// FSherwinWilliams_Embalagens := TControllerGeneric<TSherwinWilliams_Embalagens>.New(Self);
//
// Result := FSherwinWilliams_Embalagens;
// end;
//
// function TController.SherwinWilliams_Bases: iControllerEntity<TSherwinWilliams_Bases>;
// begin
// if not Assigned(FSherwinWilliams_Bases) then
// FSherwinWilliams_Bases := TControllerGeneric<TSherwinWilliams_Bases>.New(Self);
//
// Result := FSherwinWilliams_Bases;
// end;
//
// function TController.SherwinWilliams_Produtos: iControllerEntity<TSherwinWilliams_Produtos>;
// begin
// if not Assigned(FSherwinWilliams_Produtos) then
// FSherwinWilliams_Produtos := TControllerGeneric<TSherwinWilliams_Produtos>.New(Self);
//
// Result := FSherwinWilliams_Produtos;
// end;
//
// function TController.SherwinWilliams_Cores: iControllerEntity<TSherwinWilliams_Cores>;
// begin
// if not Assigned(FSherwinWilliams_Cores) then
// FSherwinWilliams_Cores := TControllerGeneric<TSherwinWilliams_Cores>.New(Self);
//
// Result := FSherwinWilliams_Cores;
// end;

// function TController.CondicaoDePagamentoSIATD: iControllerEntity<TCondicaoDePagamentoSIATD>;
// begin
// if not Assigned(FCondicaoDePagamentoSIATD) then
// FCondicaoDePagamentoSIATD := TControllerGeneric<TCondicaoDePagamentoSIATD>.New(Self);
//
// Result := FCondicaoDePagamentoSIATD;
// end;

// function TController.TabelaCalculoTaxasJurosSIATD: iControllerEntity<TTabelaCalculoTaxasJuros>;
// begin
// if not Assigned(FTabelaCalculoTaxasJurosSIATD) then
// FTabelaCalculoTaxasJurosSIATD := TControllerGeneric<TTabelaCalculoTaxasJuros>.New(Self);
//
// Result := FTabelaCalculoTaxasJurosSIATD;
// end;
//
// function TController.OrcamentoListarSIATD: iControllerEntity<TOrcamentoListar>;
// begin
// if not Assigned(FOrcamentoListarSIATD) then
// FOrcamentoListarSIATD := TControllerGeneric<TOrcamentoListar>.New(Self);
//
// Result := FOrcamentoListarSIATD;
// end;
//
function TController.OrcamentoCabecalhoSZ3: iControllerEntity<TOrcamentoCabecalhoSZ3>;
begin
    if not Assigned(FOrcamentoCabecalhoSZ3) then
        FOrcamentoCabecalhoSZ3 := TControllerGeneric<TOrcamentoCabecalhoSZ3>.New(Self);

    Result := FOrcamentoCabecalhoSZ3;
end;

//
// function TController.OrcamentoItem: iControllerEntity<TOrcamentoItemSZ6>;
// begin
// if not Assigned(FOrcamentoItem) then
// FOrcamentoItem := TControllerGeneric<TOrcamentoItemSZ6>.New(Self);
//
// Result := FOrcamentoItem;
// end;
//
// function TController.OrcamentoPagamento: iControllerEntity<TOrcamentoPagamentoSZ9>;
// begin
// if not Assigned(FOrcamentoPagamento) then
// FOrcamentoPagamento := TControllerGeneric<TOrcamentoPagamentoSZ9>.New(Self);
//
// Result := FOrcamentoPagamento;
// end;
//
// function TController.ProdutoBloqueios: iControllerEntity<TProdutoBloqueios>;
// begin
// if not Assigned(FProdutoBloqueios) then
// FProdutoBloqueios := TControllerGeneric<TProdutoBloqueios>.New(Self);
//
// Result := FProdutoBloqueios;
// end;
//
// function TController.HistoricoLiberacaoSIATD: iControllerEntity<THistoricoLiberacao>;
// begin
// if not Assigned(FHistoricoLiberacaoSIATD) then
// FHistoricoLiberacaoSIATD := TControllerGeneric<THistoricoLiberacao>.New(Self);
//
// Result := FHistoricoLiberacaoSIATD;
// end;
//
// function TController.TokenLiberacao: iControllerEntity<TTokenLiberacao>;
// begin
// if not Assigned(FTokenLiberacao) then
// FTokenLiberacao := TControllerGeneric<TTokenLiberacao>.New(Self);
//
// Result := FTokenLiberacao;
// end;
//
// function TController.ClienteLimiteCreditoLog: iControllerEntity<TClienteLimiteCreditoLog>;
// begin
// if not Assigned(FClienteLimiteCreditoLog) then
// FClienteLimiteCreditoLog := TControllerGeneric<TClienteLimiteCreditoLog>.New(Self);
//
// Result := FClienteLimiteCreditoLog;
// end;
//
function TController.LinkPag_DadosZMF: iControllerEntity<TLinkPag_DadosZMF>;
begin
    if not Assigned(FLinkPag_DadosZMF) then
        FLinkPag_DadosZMF := TControllerGeneric<TLinkPag_DadosZMF>.New(Self);

    Result := FLinkPag_DadosZMF;
end;

{ TControllerGeneric<T> }

constructor TControllerGeneric<T>.Create(Parent: iController);
begin
    FParent := Parent;
    FModel := TDAOGeneric<T>.New;

    if FModel.DAO.SQL.Empresa.Trim.IsEmpty = False then
        FModel.DAO.SQL.Where(FModel.DAO.SQL.Empresa + ' = ' + QuotedStr(dmSistemas.EmpresaCodigo));
end;

destructor TControllerGeneric<T>.Destroy;
begin
    FParent := nil;
    FModel := nil;
    inherited;
end;
//
// function TControllerGeneric<T>.&End: iController;
// begin
// Result := FParent;
// end;

class function TControllerGeneric<T>.New(Parent: iController): iControllerEntity<T>;
begin
    Result := Self.Create(Parent);
end;

function TControllerGeneric<T>.This: iDAOGeneric<T>;
begin
    Result := FModel;
end;

end.
