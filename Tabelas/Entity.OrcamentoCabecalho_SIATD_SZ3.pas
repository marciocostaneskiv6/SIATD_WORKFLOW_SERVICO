unit Entity.OrcamentoCabecalho_SIATD_SZ3;

interface

uses
    SimpleAttributes,
    Data.DBXJSONReflect,
    System.SysUtils,
    System.Generics.Collections,
    REST.Json.Types,
    clsFuncoes;

type

    // {$RTTI EXPLICIT FIELDS([vcPrivate])}
    [Tabela('SZ3', 'SZ3', ''), OrderByTable('Z3_FILIAL;Z3_NUM')]
    TOrcamentoCabecalhoSZ3 = class
        private
            FR_E_C_N_O_: Integer;
            FD_E_L_E_T_: String;
            FZ3_FILIAL: String;
            FZ3_NUM: String;
            FZ3_EMISSAO: String;
            FZ3_HORA: String;
            FZ3_CLIENTE: String;
            FZ3_LOJA: String;
            FZ3_TDNOMCL: String;
            FZ3_TIPOCLI: String;
            FZ3_VEND: String;
            FZ3_NOMVDO: String;
            FZ3_ORCLIB: String;
            FZ3_VLRLIQ: Currency;
            FZ3_DTCAD: String;
            FZ3_TIPOVEN: String;
            FZ3_PARCELA: Integer;
            FZ3_USERID: String;
            FZ3_AUTSENH: String;
            FZ3_SIATD: String;
            // FtabelaDePreco: String;
            FZ3_CONDPG: String;
            FZ3_TDPMED: Currency;
            FZ3_DINHEIR: Currency;
            FZ3_CHEQUES: Currency;
            FZ3_CARTAO: Currency;
            FZ3_VLRDEBI: Currency;
            FZ3_FINANC: Currency;
            FZ3_OUTROS: Currency;
            FZ3_ENTRADA: Currency;
            FZ3_VALBRUT: Currency;
            FZ3_VALMERC: Currency;
            FZ3_VLRTOT: Currency;
            FZ3_DESPESA: Currency;
            FZ3_DESCONT: Currency;
            FZ3_DESCNF: Currency;
            FZ3_TIPODES: String;
            FZ3_TDUSO: String;
            FZ3_ENCNEG: String;
            FZ3_ENCNEGM: String;
            FZ3_MENCNEG: String;
            FZ3_ORCTOV: String;
            FZ3_TOKEN: String;
            FZ3_TOKENMotivo: String;
            FZ3_CLIENT: String;
            FZ3_LOJENT: String;
            FZ3_ESTE: String;
            FZ3_MUNE: String;
            FZ3_BAIRROE: String;
            FZ3_CEPE: String;
            FZ3_ENDENT: String;
            FZ3_XCODBAI: String;
            FZ3_OBS1: String;
            FZ3_DTLIM: String;
            FZ3_CONTATO: String;
            FZ3_FONE: String;
            FZ3_TIPFRET: String;
            FZ3_CODTRAN: String;
            FZ3_VOLUME: Currency;
            FZ3_ESPECIE: String;
            FZ3_ORCLBA: string;
            FZ3_USERBLQ: string;
            FZ3_USERTOV: string;
            FZ3_DATABLQ: string;
            FZ3_ENDENTR: string;
            FZ3_ENTREG: string;
            FZ3_OPERACA: string;
            FZ3_IMPRIME: string;
            FZ3_VENDTEF: string;
            FZ3_SITUA: string;
            FZ3_VERSAO: string;
            // FZ3_VLRJUR: Currency;
            // FZ3_CODMNEG: string;
            FZ3_FLGPMC: String;

            procedure SetR_E_C_N_O_(const Value: Integer);
            procedure SetD_E_L_E_T_(const Value: String);
            procedure SetZ3_FILIAL(const Value: String);
            procedure SeTZ3_NUM(const Value: String);
            procedure SetZ3_EMISSAO(const Value: String);
            procedure SetZ3_HORA(const Value: String);
            procedure SetZ3_CLIENTE(const Value: String);
            procedure SetZ3_LOJA(const Value: String);
            procedure SetZ3_TDNOMCL(const Value: String);
            procedure SetZ3_TIPOCLI(const Value: String);
            procedure SetZ3_VEND(const Value: String);
            procedure SetZ3_NOMVDO(const Value: String);
            procedure SetZ3_ORCLIB(const Value: String);
            procedure SetZ3_VLRLIQ(const Value: Currency);
            procedure SetZ3_DTCAD(const Value: String);
            procedure SetZ3_TIPOVEN(const Value: String);
            procedure SetZ3_PARCELA(const Value: Integer);
            procedure SetZ3_USERID(const Value: String);
            procedure SetZ3_AUTSENH(const Value: String);
            procedure SetZ3_SIATD(const Value: String);
            // procedure SettabelaDePreco(const Value: String);
            procedure SetZ3_CONDPG(const Value: String);
            procedure SetZ3_TDPMED(const Value: Currency);
            procedure SetZ3_DINHEIR(const Value: Currency);
            procedure SetZ3_CHEQUES(const Value: Currency);
            procedure SetZ3_CARTAO(const Value: Currency);
            procedure SetZ3_VLRDEBI(const Value: Currency);
            procedure SetZ3_FINANC(const Value: Currency);
            procedure SetZ3_OUTROS(const Value: Currency);
            procedure SetZ3_ENTRADA(const Value: Currency);
            procedure SetZ3_VALBRUT(const Value: Currency);
            procedure SetZ3_VALMERC(const Value: Currency);
            procedure SetZ3_VLRTOT(const Value: Currency);
            procedure SetZ3_DESPESA(const Value: Currency);
            procedure SetZ3_DESCONT(const Value: Currency);
            procedure SetZ3_DESCNF(const Value: Currency);
            procedure SetZ3_TIPODES(const Value: String);
            procedure SetZ3_TDUSO(const Value: String);
            procedure SetZ3_ENCNEG(const Value: String);
            procedure SetZ3_ENCNEGM(const Value: String);
            procedure SetZ3_MENCNEG(const Value: String);
            procedure SeTZ3_ORCTOV(const Value: String);
            procedure SetZ3_TOKEN(const Value: String);
            procedure SetZ3_TOKENMotivo(const Value: String);
            procedure SetZ3_CLIENT(const Value: String);
            procedure SetZ3_LOJENT(const Value: String);
            procedure SetZ3_ESTE(const Value: String);
            procedure SetZ3_MUNE(const Value: String);
            procedure SetZ3_BAIRROE(const Value: String);
            procedure SetZ3_CEPE(const Value: String);
            procedure SetZ3_ENDENT(const Value: String);
            procedure SetZ3_XCODBAI(const Value: String);
            procedure SetZ3_OBS1(const Value: String);
            procedure SetZ3_DTLIM(const Value: String);
            procedure SetZ3_CONTATO(const Value: String);
            procedure SetZ3_FONE(const Value: String);
            procedure SetZ3_TIPFRET(const Value: String);
            procedure SetZ3_CODTRAN(const Value: String);
            procedure SetZ3_VOLUME(const Value: Currency);
            procedure SetZ3_ESPECIE(const Value: String);
            procedure SetZ3_ORCLBA(const Value: string);
            procedure SetZ3_USERBLQ(const Value: string);
            procedure SetZ3_USERTOV(const Value: string);
            procedure SetZ3_DATABLQ(const Value: string);
            procedure SetZ3_ENDENTR(const Value: string);
            procedure SetZ3_ENTREG(const Value: string);
            procedure SetZ3_OPERACA(const Value: string);
            procedure SetZ3_IMPRIME(const Value: string);
            procedure SetZ3_VENDTEF(const Value: string);
            procedure SetZ3_SITUA(const Value: string);
            procedure SetZ3_VERSAO(const Value: string);
            // procedure SetZ3_CODMNEG(const Value: string);
            // procedure SetZ3_VLRJUR(const Value: Currency);
            procedure SetZ3_FLGPMC(const Value: String);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('R_E_C_N_O_', '', 'Id', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: Integer read FR_E_C_N_O_ write SetR_E_C_N_O_;

            [Campo('D_E_L_E_T_', '', 'Deletado', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: String read FD_E_L_E_T_ write SetD_E_L_E_T_;

            { Dados Principal }
            [Campo('Z3_FILIAL', '', 'Filial', ''), FormatAtt(2), NotNull, NotRepeat]
            property Z3_FILIAL: String read FZ3_FILIAL write SetZ3_FILIAL;

            [Campo('Z3_NUM', '', 'Orçamento', ''), FormatAtt(6), NotRepeat]
            property Z3_NUM: String read FZ3_NUM write SeTZ3_NUM;

            [Campo('Z3_EMISSAO', '', 'Dt.Gravação', 'DataAtual'), FormatAtt(8), NotNull, DataTOTVS]
            property Z3_EMISSAO: String read FZ3_EMISSAO write SetZ3_EMISSAO;

            [Campo('Z3_HORA', '', 'Hora', 'HoraAtual'), FormatAtt(8), NotNull]
            property Z3_HORA: String read FZ3_HORA write SetZ3_HORA;

            [Campo('Z3_CLIENTE', '', 'Cliente', ''), FormatAtt(6), NotNull]
            property Z3_CLIENTE: String read FZ3_CLIENTE write SetZ3_CLIENTE;

            [Campo('Z3_LOJA', '', 'Cliente Loja', ''), FormatAtt(2), NotNull]
            property Z3_LOJA: String read FZ3_LOJA write SetZ3_LOJA;

            [Campo('Z3_TDNOMCL', '', 'Cliente Nome', ''), FormatAtt(30), NotNull]
            property Z3_TDNOMCL: String read FZ3_TDNOMCL write SetZ3_TDNOMCL;

            [Campo('Z3_TIPOCLI', '', 'Cliente Tipo', ''), FormatAtt(1), NotNull]
            property Z3_TIPOCLI: String read FZ3_TIPOCLI write SetZ3_TIPOCLI;

            [Campo('Z3_VEND', '', 'Vendedor', ''), FormatAtt(6), NotNull]
            property Z3_VEND: String read FZ3_VEND write SetZ3_VEND;

            [Campo('Z3_NOMVDO', '', 'Vendedor Nome', ''), FormatAtt(15), NotNull]
            property Z3_NOMVDO: String read FZ3_NOMVDO write SetZ3_NOMVDO;

            [Campo('Z3_ORCLIB',
                '2-ORC=Orcado|1-LIB=Liberado|1-LRP=LiberaComRestricaoPagamento|1-ENV=Enviado|4-BLO=Bloqueado|FAT=Faturado|2-BCT=CartaoTodimoBloquear|2-CTD=CartaoTodimoOrcado|1-CTD=CartaoTodimoLiberado|1-CTE=CartaoTodimoEnviado|FATCT=CartaoTodimoLiberadoFaturarTOTVS|CTFAT=CartaoTodimoFaturado|4-FAT=FaturadoSIATD',
                'Status', '1-LIB'), FormatAtt(5), NotNull]
            property Z3_ORCLIB: String read FZ3_ORCLIB write SetZ3_ORCLIB;

            [Campo('Z3_VLRLIQ', '', 'Valor Liquido', ''), FormatAtt(15, 2), NotNull, NumberOnly]
            property Z3_VLRLIQ: Currency read FZ3_VLRLIQ write SetZ3_VLRLIQ;

            [Campo('Z3_DTCAD', '', 'Dt.Inclusão', 'DataAtual'), FormatAtt(8), NotNull, DataTOTVS]
            property Z3_DTCAD: String read FZ3_DTCAD write SetZ3_DTCAD;

            [Campo('Z3_TIPOVEN', '', 'Tipo Venda', 'VI'), FormatAtt(2), NotNull]
            property Z3_TIPOVEN: String read FZ3_TIPOVEN write SetZ3_TIPOVEN;

            [Campo('Z3_PARCELA', '', 'Parcelas', ''), FormatAtt(10), NumberOnly]
            property Z3_PARCELA: Integer read FZ3_PARCELA write SetZ3_PARCELA;

            [Campo('Z3_USERID', '', 'Usuário', ''), FormatAtt(50), NotNull]
            property Z3_USERID: String read FZ3_USERID write SetZ3_USERID;

            [Campo('Z3_AUTSENH', '', 'Usuário Liberação', ''), FormatAtt(30)]
            property Z3_AUTSENH: String read FZ3_AUTSENH write SetZ3_AUTSENH;

            // 'SIATD', 'TOTVS', 'Mobile', 'Web', 'NaoInformado'
            [Campo('Z3_SIATD', 'S=SIATD|T=TOTVS-Prothues|M=Mobile|W=Web', 'Sistema', 'M'), FormatAtt(1), NotNull]
            property Z3_SIATD: String read FZ3_SIATD write SetZ3_SIATD;

            // Totalizadores
            [Campo('Z3_CONDPG', '', 'Condição Pagamento', 'CN'), FormatAtt(3)]
            property Z3_CONDPG: String read FZ3_CONDPG write SetZ3_CONDPG;

            [Campo('Z3_TDPMED', '', 'Prazo Médio', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_TDPMED: Currency read FZ3_TDPMED write SetZ3_TDPMED;

            [Campo('Z3_DINHEIR', '', 'Valor Dinheiro', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_DINHEIR: Currency read FZ3_DINHEIR write SetZ3_DINHEIR;

            [Campo('Z3_CHEQUES', '', 'Valor Cheque', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_CHEQUES: Currency read FZ3_CHEQUES write SetZ3_CHEQUES;

            [Campo('Z3_CARTAO', '', 'Valor Cartão', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_CARTAO: Currency read FZ3_CARTAO write SetZ3_CARTAO;

            [Campo('Z3_VLRDEBI', '', 'Valor Debito', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_VLRDEBI: Currency read FZ3_VLRDEBI write SetZ3_VLRDEBI;

            [Campo('Z3_FINANC', '', 'Valor Financiamento', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_FINANC: Currency read FZ3_FINANC write SetZ3_FINANC;

            [Campo('Z3_OUTROS', '', 'Valor Outros', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_OUTROS: Currency read FZ3_OUTROS write SetZ3_OUTROS;

            [Campo('Z3_ENTRADA', '', 'Valor entrada', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_ENTRADA: Currency read FZ3_ENTRADA write SetZ3_ENTRADA;

            [Campo('Z3_VALBRUT', '', 'Valor Bruto', ''), FormatAtt(15, 2), NumberOnly, NotNull]
            property Z3_VALBRUT: Currency read FZ3_VALBRUT write SetZ3_VALBRUT;

            [Campo('Z3_VALMERC', '', 'Valor Produtos', ''), FormatAtt(15, 2), NumberOnly, NotNull]
            property Z3_VALMERC: Currency read FZ3_VALMERC write SetZ3_VALMERC;

            [Campo('Z3_VLRTOT', '', 'Valor Total', ''), FormatAtt(15, 2), NumberOnly, NotNull]
            property Z3_VLRTOT: Currency read FZ3_VLRTOT write SetZ3_VLRTOT;

            [Campo('Z3_DESPESA', '', 'Valor Despesas', ''), FormatAtt(15, 2), NumberOnly, ReadOnlySomenteLeitura]
            property Z3_DESPESA: Currency read FZ3_DESPESA write SetZ3_DESPESA;

            [Campo('Z3_DESCONT', '', 'Valor Desconto', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_DESCONT: Currency read FZ3_DESCONT write SetZ3_DESCONT;

            [Campo('Z3_DESCNF', '', '% Desconto', ''), FormatAtt(15, 2), NumberOnly]
            property Z3_DESCNF: Currency read FZ3_DESCNF write SetZ3_DESCNF;

            // 1 Com desconto / '' sem desconto
            [Campo('Z3_TIPODES', '', 'Tipo desconto', ''), FormatAtt(2)]
            property Z3_TIPODES: String read FZ3_TIPODES write SetZ3_TIPODES;

            // Regras do negócio
            // '1-Interno', '2-Pesquisa', '3-Negociacao');
            [Campo('Z3_TDUSO', '1=Interno|2=Pesquisa|3=Negociação', 'Uso', '3'), FormatAtt(1), NotNull]
            property Z3_TDUSO: String read FZ3_TDUSO write SetZ3_TDUSO;

            [Campo('Z3_ENCNEG', 'S=Sim|N=Não| =Vazio', 'Negociação Encerrada', 'N'), FormatAtt(1)]
            property Z3_ENCNEG: String read FZ3_ENCNEG write SetZ3_ENCNEG;

            // '1-Preco', '2-Credito', '3-Estoque', '4-Outros', ' -SemMotivo'
            [Campo('Z3_ENCNEGM', '1=Preço|2=Crédito|3=Estoque|4=Outros| =Vazio', 'Negociação Encerrada Motivo', ''), FormatAtt(1)]
            property Z3_ENCNEGM: String read FZ3_ENCNEGM write SetZ3_ENCNEGM;

            [Campo('Z3_MENCNEG', '', 'Negociação Encerrada Mensagem', ''), FormatAtt(120)]
            property Z3_MENCNEG: String read FZ3_MENCNEG write SetZ3_MENCNEG;

            [Campo('Z3_ORCTOV', '', 'Orçameto TOTVS', ''), FormatAtt(6)]
            property Z3_ORCTOV: String read FZ3_ORCTOV write SeTZ3_ORCTOV;

            [Campo('Z3_TOKEN', '', 'Token', ''), FormatAtt(6)]
            property Z3_TOKEN: String read FZ3_TOKEN write SetZ3_TOKEN;

            [Campo('Z3_TOKENMotivo', '', 'Token Motivo', ''), FormatAtt(100), CampoVirtual('')]
            property Z3_TOKENMotivo: String read FZ3_TOKENMotivo write SetZ3_TOKENMotivo;

            // Dados Entrega
            [Campo('Z3_CLIENT', '', 'Cliente Entrega', ''), FormatAtt(6)]
            property Z3_CLIENT: String read FZ3_CLIENT write SetZ3_CLIENT;

            [Campo('Z3_LOJENT', '', 'Cliente Entrega Loja', ''), FormatAtt(2)]
            property Z3_LOJENT: String read FZ3_LOJENT write SetZ3_LOJENT;

            [Campo('Z3_ESTE', '', 'Estado Entrega', ''), FormatAtt(2), NotNull]
            property Z3_ESTE: String read FZ3_ESTE write SetZ3_ESTE;

            [Campo('Z3_MUNE', '', 'Município de Entrega', ''), FormatAtt(60), NotNull]
            property Z3_MUNE: String read FZ3_MUNE write SetZ3_MUNE;

            [Campo('Z3_BAIRROE', '', 'Bairro de Entrega', ''), FormatAtt(40), NotNull]
            property Z3_BAIRROE: String read FZ3_BAIRROE write SetZ3_BAIRROE;

            [Campo('Z3_CEPE', '', 'CEP de Entrega', ''), FormatAtt(8), NotNull]
            property Z3_CEPE: String read FZ3_CEPE write SetZ3_CEPE;

            [Campo('Z3_ENDENT', '', 'Logradouro de Entrega', ''), FormatAtt(60), NotNull]
            property Z3_ENDENT: String read FZ3_ENDENT write SetZ3_ENDENT;

            [Campo('Z3_XCODBAI', '', 'Código Bairro Entrega', ''), FormatAtt(8), NotNull]
            property Z3_XCODBAI: String read FZ3_XCODBAI write SetZ3_XCODBAI;

            [Campo('Z3_OBS1', '', 'Observação1', ''), FormatAtt(74)]
            property Z3_OBS1: String read FZ3_OBS1 write SetZ3_OBS1;

            [Campo('Z3_DTLIM', '', 'Dt.validade orçamento', ''), FormatAtt(8), NotNull, DataTOTVS]
            property Z3_DTLIM: String read FZ3_DTLIM write SetZ3_DTLIM;

            [Campo('Z3_CONTATO', '', 'Contato', ''), FormatAtt(60)]
            property Z3_CONTATO: String read FZ3_CONTATO write SetZ3_CONTATO;

            [Campo('Z3_FONE', '', 'Contato Nome', ''), FormatAtt(15)]
            property Z3_FONE: String read FZ3_FONE write SetZ3_FONE;

            // '1-Emitente', '2-Destinatario', '4-TransporteProprioDestinatario', '9-SemFrete'
            [Campo('Z3_TIPFRET', '1=Emitente|2=Destinatario|4=Transporte Proprio Destinatario|9=Sem Frete', 'Tipo de frete', '9'), FormatAtt(1), NotNull]
            property Z3_TIPFRET: String read FZ3_TIPFRET write SetZ3_TIPFRET;

            [Campo('Z3_CODTRAN', '', 'Transportadora', ''), FormatAtt(6)]
            property Z3_CODTRAN: String read FZ3_CODTRAN write SetZ3_CODTRAN;

            [Campo('Z3_VOLUME', '', 'Volume', ''), FormatAtt(15, 2), NumberOnly, NotNull]
            property Z3_VOLUME: Currency read FZ3_VOLUME write SetZ3_VOLUME;

            [Campo('Z3_ESPECIE', '', 'Especie Volume', ''), FormatAtt(15), NotNull]
            property Z3_ESPECIE: String read FZ3_ESPECIE write SetZ3_ESPECIE;

            // Cadastro de obras
            // '1-Construcao', '2-ReformaOuAmpliacao', '3-ConsertosReparos', '4-Decoracao', ' '
            // [Campo('Z3_MOTIVO', '1=Construcao|2=Reforma Ou Ampliacao|3=Consertos Reparos|4=Decoração| =Vazio', 'Obra Motivo', ''), FormatAtt(1)]
            // property obraMotivo: String read FobraMotivo write SetobraMotivo;

            // [Campo('Z3_CODOBR', '', 'Obra código', ''), FormatAtt(6)]
            // property obraCodigo: string read FobraCodigo write SetobraCodigo;

            // '1-EstruturalAlvenaria', '2-Revestimento', '3-Acabamento', '4-Pintura', '5-Iluminacao', '6-MoveisDecoracao'
            // [Campo('Z3_ETAPA', '1=Estrutural Alvenaria|2=Revestimento|3=Acabamento|4=Pintura|5-Iluminação|6=Móveis Decoração| =Vazio', 'Obra etapa', ''), FormatAtt(1)]
            // property obraEtapa: String read FobraEtapa write SetobraEtapa;

            // Bloqueio do Orçamento
            [Campo('Z3_ORCLBA', '', 'Status anterior', ''), FormatAtt(5)]
            property Z3_ORCLBA: string read FZ3_ORCLBA write SetZ3_ORCLBA;

            [Campo('Z3_USERBLQ', '', 'Usuário Bloqueio', ''), FormatAtt(50)]
            property Z3_USERBLQ: string read FZ3_USERBLQ write SetZ3_USERBLQ;

            [Campo('Z3_USERTOV', '', 'Usuário Bloqueio TOTVS', ''), FormatAtt(50)]
            property Z3_USERTOV: string read FZ3_USERTOV write SetZ3_USERTOV;

            [Campo('Z3_DATABLQ', '', 'Dt.Bloqueio', ''), FormatAtt(8), DataTOTVS]
            property Z3_DATABLQ: string read FZ3_DATABLQ write SetZ3_DATABLQ;

            // Legado
            [Campo('Z3_ENDENTR', '', 'Legado Endereço', ''), FormatAtt(160), NotNull]
            property Z3_ENDENTR: string read FZ3_ENDENTR write SetZ3_ENDENTR;

            [Campo('Z3_ENTREG', '', 'Legado Entregue', 'N'), FormatAtt(1), NotNull]
            property Z3_ENTREG: string read FZ3_ENTREG write SetZ3_ENTREG;

            [Campo('Z3_OPERACA', '', 'Legado Operação', 'O'), FormatAtt(1), NotNull]
            property Z3_OPERACA: string read FZ3_OPERACA write SetZ3_OPERACA;

            [Campo('Z3_IMPRIME', '', 'Legado Imprime', '2N'), FormatAtt(10), NotNull]
            property Z3_IMPRIME: string read FZ3_IMPRIME write SetZ3_IMPRIME;

            [Campo('Z3_VENDTEF', '', 'Legado Venda TEF', 'N'), FormatAtt(1), NotNull]
            property Z3_VENDTEF: string read FZ3_VENDTEF write SetZ3_VENDTEF;

            [Campo('Z3_SITUA', '', 'Integracao Workflow', ''), FormatAtt(1)]
            property Z3_SITUA: string read FZ3_SITUA write SetZ3_SITUA;

            [Campo('Z3_VERSAO', '', 'Versão sistema', ''), FormatAtt(20)]
            property Z3_VERSAO: string read FZ3_VERSAO write SetZ3_VERSAO;

            // Multi Negociacao Juros
            // [Campo('Z3_CODMNEG', '', 'Codigo da MultiNegociacao', ''), FormatAtt(3)]
            // property Z3_CODMNEG: string read FZ3_CODMNEG write SetZ3_CODMNEG;

            // [Campo('Z3_VLRJUR', '', 'Valor de juros', ''), FormatAtt(15, 2), NumberOnly]
            // property Z3_VLRJUR: Currency read FZ3_VLRJUR write SetZ3_VLRJUR;

            [Campo('Z3_FLGPMC', 'S=Sim|N=Não', 'Manipular Preço?', 'N'), FormatAtt(1), NotNull]
            property Z3_FLGPMC: String read FZ3_FLGPMC write SetZ3_FLGPMC;
    end;

type
    TOrcamentoCabecalhoSZ3Lista = array of TOrcamentoCabecalhoSZ3;

implementation

uses
    SimpleRTTI;

{ TOrcamentoCabecalhoSZ3 }

constructor TOrcamentoCabecalhoSZ3.Create();
begin
    TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(Self).CarregarValorPadrao(Self);
    // begin
    // try
    // try
    // // _AjustarCamposComDicionario
    // FZ3_ORCLIB := '4-BLO';
    // FZ3_TIPOVEN := 'VI'; // Venda integrada
    // FtabelaDePreco := 'T7';
    // FZ3_CONDPG := 'CN';
    // FZ3_SIATD := 'M'; // Mobile;
    // FZ3_TDUSO := '3'; // Negociacao;
    // FZ3_ENCNEG := 'N';
    // FZ3_TIPFRET := '9'; // SemFrete;
    // FobraMotivo := '';
    // FobraEtapa := '';
    // FZ3_ENTREG := '1';
    // FZ3_OPERACA := 'O';
    // FZ3_IMPRIME := '2N';
    // FZ3_VENDTEF := 'N';
    // except
    // end;
    // finally
    //
    // end;
end;

destructor TOrcamentoCabecalhoSZ3.Destroy;
begin
    inherited;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_CLIENTE(const Value: String);
begin
    FZ3_CLIENTE := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_LOJA(const Value: String);
begin
    FZ3_LOJA := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TDNOMCL(const Value: String);
begin
    FZ3_TDNOMCL := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TIPOCLI(const Value: String);
begin
    FZ3_TIPOCLI := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_CONDPG(const Value: String);
begin
    FZ3_CONDPG := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_DATABLQ(const Value: string);
begin
    FZ3_DATABLQ := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_EMISSAO(const Value: String);
begin
    FZ3_EMISSAO := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_DTCAD(const Value: String);
begin
    FZ3_DTCAD := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_DTLIM(const Value: String);
begin
    FZ3_DTLIM := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetD_E_L_E_T_(const Value: String);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_DESCNF(const Value: Currency);
begin
    FZ3_DESCNF := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TIPODES(const Value: String);
begin
    FZ3_TIPODES := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_DESCONT(const Value: Currency);
begin
    FZ3_DESCONT := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_BAIRROE(const Value: String);
begin
    FZ3_BAIRROE := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_CEPE(const Value: String);
begin
    FZ3_CEPE := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_CLIENT(const Value: String);
begin
    FZ3_CLIENT := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_LOJENT(const Value: String);
begin
    FZ3_LOJENT := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_XCODBAI(const Value: String);
begin
    FZ3_XCODBAI := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_CONTATO(const Value: String);
begin
    FZ3_CONTATO := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_FONE(const Value: String);
begin
    FZ3_FONE := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ENDENTR(const Value: string);
begin
    FZ3_ENDENTR := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ESPECIE(const Value: String);
begin
    FZ3_ESPECIE := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ESTE(const Value: String);
begin
    FZ3_ESTE := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ENDENT(const Value: String);
begin
    FZ3_ENDENT := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_MUNE(const Value: String);
begin
    FZ3_MUNE := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_OBS1(const Value: String);
begin
    FZ3_OBS1 := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TIPFRET(const Value: String);
begin
    FZ3_TIPFRET := Value;
end;

// procedure TOrcamentoCabecalhoSZ3.SetZ3_CODMNEG(const Value: string);
// begin
// FZ3_CODMNEG := Value;
// end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_CODTRAN(const Value: String);
begin
    FZ3_CODTRAN := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VOLUME(const Value: Currency);
begin
    FZ3_VOLUME := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ENTREG(const Value: string);
begin
    FZ3_ENTREG := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_FILIAL(const Value: String);
begin
    FZ3_FILIAL := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_HORA(const Value: String);
begin
    FZ3_HORA := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetR_E_C_N_O_(const Value: Integer);
begin
    FR_E_C_N_O_ := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_IMPRIME(const Value: string);
begin
    FZ3_IMPRIME := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ENCNEG(const Value: String);
begin
    FZ3_ENCNEG := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_MENCNEG(const Value: String);
begin
    FZ3_MENCNEG := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ENCNEGM(const Value: String);
begin
    FZ3_ENCNEGM := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_OPERACA(const Value: string);
begin
    FZ3_OPERACA := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SeTZ3_NUM(const Value: String);
begin
    FZ3_NUM := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SeTZ3_ORCTOV(const Value: String);
begin
    FZ3_ORCTOV := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ORCLIB(const Value: String);
begin
    FZ3_ORCLIB := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ORCLBA(const Value: string);
begin
    FZ3_ORCLBA := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TDPMED(const Value: Currency);
begin
    FZ3_TDPMED := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_PARCELA(const Value: Integer);
begin
    FZ3_PARCELA := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_SIATD(const Value: String);
begin
    FZ3_SIATD := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_SITUA(const Value: string);
begin
    FZ3_SITUA := Value;
end;

// procedure TOrcamentoCabecalhoSZ3.SettabelaDePreco(const Value: String);
// begin
// FtabelaDePreco := Value;
// end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TIPOVEN(const Value: String);
begin
    FZ3_TIPOVEN := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TOKEN(const Value: String);
begin
    FZ3_TOKEN := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TOKENMotivo(const Value: String);
begin
    FZ3_TOKENMotivo := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_TDUSO(const Value: String);
begin
    FZ3_TDUSO := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_USERBLQ(const Value: string);
begin
    FZ3_USERBLQ := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_USERTOV(const Value: string);
begin
    FZ3_USERTOV := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_AUTSENH(const Value: String);
begin
    FZ3_AUTSENH := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_USERID(const Value: String);
begin
    FZ3_USERID := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VALBRUT(const Value: Currency);
begin
    FZ3_VALBRUT := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_ENTRADA(const Value: Currency);
begin
    FZ3_ENTRADA := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_DESPESA(const Value: Currency);
begin
    FZ3_DESPESA := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VALMERC(const Value: Currency);
begin
    FZ3_VALMERC := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_CARTAO(const Value: Currency);
begin
    FZ3_CARTAO := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VLRDEBI(const Value: Currency);
begin
    FZ3_VLRDEBI := Value;
end;

// procedure TOrcamentoCabecalhoSZ3.SetZ3_VLRJUR(const Value: Currency);
// begin
// FZ3_VLRJUR := Value;
// end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_CHEQUES(const Value: Currency);
begin
    FZ3_CHEQUES := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_DINHEIR(const Value: Currency);
begin
    FZ3_DINHEIR := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_FINANC(const Value: Currency);
begin
    FZ3_FINANC := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_FLGPMC(const Value: String);
begin
    FZ3_FLGPMC := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_OUTROS(const Value: Currency);
begin
    FZ3_OUTROS := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VLRLIQ(const Value: Currency);
begin
    FZ3_VLRLIQ := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VLRTOT(const Value: Currency);
begin
    FZ3_VLRTOT := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VENDTEF(const Value: string);
begin
    FZ3_VENDTEF := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VEND(const Value: String);
begin
    FZ3_VEND := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_NOMVDO(const Value: String);
begin
    FZ3_NOMVDO := Value;
end;

procedure TOrcamentoCabecalhoSZ3.SetZ3_VERSAO(const Value: string);
begin
    FZ3_VERSAO := Value;
end;

{ TEnumHelperZ3_ORCLIB }

// function TEnumHelperZ3_ORCLIB.ToDescricao: string;
// begin
// Result := te_Z3_ORCLIBDescr[Self];
// end;
//
// function TEnumHelperZ3_ORCLIB.ToEnum(EnumValor: String): TEnum_Z3_ORCLIB;
// var
// i: Integer;
// begin
// Self := Orcado;
// Result := Orcado;
// for i := Ord(Low(TEnum_Z3_ORCLIB)) to Ord(High(TEnum_Z3_ORCLIB)) do
// begin
// if (TEnum_Z3_ORCLIB(i).ToString.Trim = EnumValor.Trim) or (TEnum_Z3_ORCLIB(i).ToDescricao.Trim = EnumValor.Trim) then
// begin
// Self := TEnum_Z3_ORCLIB(i);
// Result := TEnum_Z3_ORCLIB(i);
// Exit;
// end;
// end;
// end;
//
// function TEnumHelperZ3_ORCLIB.ToString: string;
// begin
// Result := te_Z3_ORCLIB[Self];
// end;

end.
