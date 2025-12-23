unit Entity.LinkPagDados_SIATD_ZMF;

interface

uses
    SimpleAttributes,
    System.Generics.Collections,
    Data.DBXJSONReflect;

type

    // ZMF	-- DADOS DO PAGAMENTO
    [Tabela('ZMF', 'ZMF', ''), OrderByTable('ZMF_FILIAL;ZMF_ORCSIA')]
    TLinkPag_DadosZMF = class
        private
            Fid: Integer;
            Fdelet: String;
            FidDelete: Integer;
            Ffilial: string;
            ForcamentoNumero: String;
            FformaPagamento: String;
            FcartId: String;
            Fparcelas: Integer;
            FclienteNome: String;
            FclienteEmail: String;
            FcelularDdi: String;
            FcelularDdd: String;
            Fcelular: String;
            ForcamentoValorLink: Currency;
            Fnit: String;
            Furl: String;
            FresponseCode: Integer;
            Fdescription: string;
            Fsitef_usn: string;
            Fesitef_usn: String;
            Fhost_usn: string;
            Fauthorizer_code: string;
            Fauthorizer_message: string;
            Fstatus: string;
            Forder_id: String;
            Fcustomer_receipt: String;
            Fmerchant_receipt: string;
            Fauthorizer_id: string;
            Facquirer_id: String;
            Facquirer_name: String;
            Fauthorizer_date: string;
            Fauthorization_number: String;
            Famount: Integer;
            Fpayment_type: String;
            Fissuer: string;
            Fauthorizer_merchant_id: String;
            Fterminal_id: String;
            Fpayment_date: String;
            Finstallments: Integer;
            Fmerchant_usn: String;
            Ftid: String;
            Feci: String;
            Fxid: String;
            Fbalance: String;
            Fsitua: string;
            FuserId: String;
            FdataInclusao: String;
            Fnsuesitef: String;
            FcodigoAdquirenteTodimo: String;
            FbandeiraTodimo: String;
            procedure Setid(const Value: Integer);
            procedure Setdelet(const Value: String);
            procedure SetidDelete(const Value: Integer);
            procedure Setfilial(const Value: string);
            procedure SetorcamentoNumero(const Value: String);
            procedure SetclienteNome(const Value: String);
            procedure SetclienteEmail(const Value: String);
            procedure SetcelularDdi(const Value: String);
            procedure SetcelularDdd(const Value: String);
            procedure Setcelular(const Value: String);
            procedure SetorcamentoValorLink(const Value: Currency);
            procedure Setnit(const Value: String);
            procedure Seturl(const Value: String);
            procedure SetresponseCode(const Value: Integer);
            procedure Setdescription(const Value: string);
            procedure Setsitef_usn(const Value: string);
            procedure Setesitef_usn(const Value: String);
            procedure Sethost_usn(const Value: string);
            procedure Setauthorizer_code(const Value: string);
            procedure Setauthorizer_message(const Value: string);
            procedure Setstatus(const Value: string);
            procedure Setorder_id(const Value: String);
            procedure Setcustomer_receipt(const Value: String);
            procedure Setmerchant_receipt(const Value: string);
            procedure Setauthorizer_id(const Value: string);
            procedure Setacquirer_id(const Value: String);
            procedure Setacquirer_name(const Value: String);
            procedure Setauthorizer_date(const Value: string);
            procedure Setauthorization_number(const Value: String);
            procedure Setamount(const Value: Integer);
            procedure Setpayment_type(const Value: String);
            procedure Setissuer(const Value: string);
            procedure Setauthorizer_merchant_id(const Value: String);
            procedure Setterminal_id(const Value: String);
            procedure Setpayment_date(const Value: String);
            procedure Setinstallments(const Value: Integer);
            procedure Setmerchant_usn(const Value: String);
            procedure Settid(const Value: String);
            procedure Seteci(const Value: String);
            procedure Setxid(const Value: String);
            procedure Setbalance(const Value: String);
            procedure Setsitua(const Value: string);
            procedure SetuserId(const Value: String);
            procedure SetdataInclusao(const Value: String);
            procedure Setnsuesitef(const Value: String);
            procedure SetcartId(const Value: String);
            procedure SetformaPagamento(const Value: String);
            procedure Setparcelas(const Value: Integer);
            procedure SetbandeiraTodimo(const Value: String);
            procedure SetcodigoAdquirenteTodimo(const Value: String);

        public
            constructor Create();
            destructor Destroy; override;

            // [JSONMarshalled(False)]

            // Campo id
            [Campo('R_E_C_N_O_', '', 'Id', ''), PK, AutoInc, NumberOnly]
            property id: Integer read Fid write Setid;

            // Campo delete flag TOTVS/Protheus
            [Campo('D_E_L_E_T_', '', 'Deletado', ''), FormatAtt(1), DeleteCampo]
            property delet: String read Fdelet write Setdelet;

            // Campo Id Delete TOTVS/Protheus
            [Campo('R_E_C_D_E_L_', '', 'Id Del', ''), NumberOnly]
            property idDelete: Integer read FidDelete write SetidDelete;

            // CODIGO DA FILIAL QUE GEROU O LINK
            [Campo('ZMF_FILIAL', '', 'Filial', ''), FormatAtt(2), NotNull]
            property filial: string read Ffilial write Setfilial;

            // NUMERO DO ORCAMENTO
            [Campo('ZMF_ORCSIA', '', 'Num.Orçamento', ''), FormatAtt(6), NotNull]
            property orcamentoNumero: String read ForcamentoNumero write SetorcamentoNumero;

            // Forma de pagamento do orcamento
            [Campo('ZMF_FORMA', '', 'Forma de Pagamento', ''), FormatAtt(3), NotNull]
            property formaPagamento: String read FformaPagamento write SetformaPagamento;

            // Quantidade de parcelas forma de pagamento do orcamento
            [Campo('ZMF_QTPAR', '', 'Quantidade de Parcelas', ''), FormatAtt(8, 0), NumberOnly, NotNull]
            property parcelas: Integer read Fparcelas write Setparcelas;

            // Id do cartão forma de pagamento do orcamento
            [Campo('ZMF_CARTID', '', 'Cart Id', ''), FormatAtt(2), NotNull]
            property cartId: String read FcartId write SetcartId;

            // NOME DO CLIENTE
            [Campo('ZMF_CLNOME', '', 'Nome do Cliente', ''), FormatAtt(200), NotNull]
            property clienteNome: String read FclienteNome write SetclienteNome;

            // EMAIL DO CLIENTE
            [Campo('ZMF_CLMAIL', '', 'E-mail do Cliente', ''), FormatAtt(300)]
            property clienteEmail: String read FclienteEmail write SetclienteEmail;

            // CODIGO DDI "PAIS"
            [Campo('ZMF_DDI', '', 'DDI', '55'), FormatAtt(2), NotNull]
            property celularDdi: String read FcelularDdi write SetcelularDdi;

            // CODIGO DDD
            [Campo('ZMF_DDD', '', 'DDD', ''), FormatAtt(3), NotNull]
            property celularDdd: String read FcelularDdd write SetcelularDdd;

            // NUMERO DO CELULAR ENVIO WHATS
            [Campo('ZMF_CELULAR', '', 'Celular', ''), FormatAtt(15), NotNull]
            property celular: String read Fcelular write Setcelular;

            // VALOR DO LINK GERADO
            [Campo('ZMF_VLRORC', '', 'Valor orçamento', ''), FormatAtt(15, 2), NumberOnly, NotNull]
            property orcamentoValorLink: Currency read ForcamentoValorLink write SetorcamentoValorLink;

            // DATA INCLUSAO ZMF
            [Campo('ZMF_DATA', '', 'Data', 'DataAtual'), FormatAtt(8, 0), DataTOTVS, NotNull]
            property dataInclusao: String read FdataInclusao write SetdataInclusao;

            // -- RESPOSTA AO CRIAR A TRANSACAO "LINK"
            // nit	Identificador da transação no Carat	= 64 A
            [Campo('ZMF_CLINK', '', 'Identificador da transação no Carat', ''), FormatAtt(100), NotNull]
            property nit: String read Fnit write Setnit;

            // url	URL de redirecionamento para iniciar o pagamento.	< 256 A
            [Campo('ZMF_LINKPG', '', 'URL de redirecionamento para iniciar o pagamento', ''), FormatAtt(2000), NotNull]
            property url: String read Furl write Seturl;

            // responseCode	Código de resposta do Carat. Qualquer código diferente de 0(zero) significa falha. Saiba mais.	< 5 N
            [Campo('ZMF_CODRES', '', 'Código de resposta do Carat', ''), FormatAtt(10)]
            property responseCode: Integer read FresponseCode write SetresponseCode;

            // description	Descrição da resposta	< 1024 A
            [Campo('ZMF_DESRES', '', 'Descrição da resposta', ''), FormatAtt(2000), NotNull]
            property description: string read Fdescription write Setdescription;

            // nsuesitef	NSU (Número Sequencial Único) da transação no Carat	= 15 A
            [Campo('ZMF_NSUTRA', '', 'NSU da transação no Carat', ''), FormatAtt(15)]
            property nsuesitef: String read Fnsuesitef write Setnsuesitef;

            [Campo('ZMF_TDADQ', '', 'Codigo Adquirente TD', ''), FormatAtt(15)]
            property codigoAdquirenteTodimo: String read FcodigoAdquirenteTodimo write SetcodigoAdquirenteTodimo;

            [Campo('ZMF_TDBAND', '', 'Bandeira Todimo', ''), FormatAtt(50)]
            property bandeiraTodimo: String read FbandeiraTodimo write SetbandeiraTodimo;

            // -- payment
            // sitef_usn	Número sequencial único da transação de pagamento no SiTef.	= 6 N
            [Campo('ZMF_SITEF', '', 'NSU da transação no SiTef', ''), FormatAtt(6)]
            property sitef_usn: string read Fsitef_usn write Setsitef_usn;

            // esitef_usn	Número sequencial único da transação de pagamento no Carat.	= 15 N
            [Campo('ZMF_ESITEF', '', 'NSU da transação no Carat.', ''), FormatAtt(15)]
            property esitef_usn: String read Fesitef_usn write Setesitef_usn;

            // host_usn	NSU da autorizadora.	< 15 AN
            [Campo('ZMF_HOST', '', 'NSU da autorizadora', ''), FormatAtt(15)]
            property host_usn: string read Fhost_usn write Sethost_usn;

            // authorizer_code	Código de resposta do autorizador.	< 10 AN
            [Campo('ZMF_CODAUT', '', 'Código de resposta do autorizador', ''), FormatAtt(10)]
            property authorizer_code: string read Fauthorizer_code write Setauthorizer_code;

            // authorizer_message	Mensagem de resposta do autorizador.	< 500 AN
            [Campo('ZMF_MENAUT', '', 'Mensagem de resposta do autorizador', ''), FormatAtt(500)]
            property authorizer_message: string read Fauthorizer_message write Setauthorizer_message;

            // status	Status da transação de pagamento no Carat. Saiba mais.	= 3 AN
            // NOV	Nova	Transação recém-criada.
            // INV	Inválida	Transação não foi criada com sucesso, provavelmente a loja enviou algum parâmetro incorreto, e não foi possível inicializar a transação corretamente.
            // PPC	Pendente de confirmação	Pagamento pendente de confirmação.
            // PPN	Desfeita	Pagamento pendente não confirmado (cancelado).
            // PEN	Aguardando pagamento	Transação aguardando resposta da instituição financeira.
            // CON	Efetuada	Transação confirmada pela instituição financeira.
            // NEG	Negada	Transação negada pela instituição financeira.
            // ERR	Erro ao efetuar pagamento	Erro na comunicação com a autorizadora. Tente novamente.
            // BLQ	Bloqueada	Transação bloqueada após múltiplas tentativas de consulta de cartão.
            // EXP	Expirada	A transação expirou devido ao prazo de validade do NIT.
            // EST	Estornada	Pagamento estornado.
            // AGU	Aguardando Usuário	Transação aguardando ação do usuário.
            // ABA	Abandonada	Transação expirou devido a tempo excessivo sem atualização por parte do usuário.
            // CAN	Cancelada	Transação cancelada pelo usuário/comprador.
            // RET	Retentativa	Transação negada pela instituição financeira, porém agendada para retentativa.
            [Campo('ZMF_STATUS', '', 'Status da transação no Carat', ''), FormatAtt(3)]
            property status: string read Fstatus write Setstatus;

            // order_id	Código de pedido enviado pela loja na criação da transação.	< 40 AN  ( ZMF_FILIAL + ZMF_ORCSIA )
            [Campo('ZMF_IDPED', '', 'Código de pedido enviado pela loja na criação da transação', ''), FormatAtt(40)]
            property order_id: String read Forder_id write Setorder_id;

            // customer_receipt	Cupom (via cliente). < 4000 AN
            [Campo('ZMF_CUPOMC', '', 'Cupom (via cliente)', ''), FormatAtt(4000)]
            property customer_receipt: String read Fcustomer_receipt write Setcustomer_receipt;

            // merchant_receipt	Cupom (via estabelecimento).	< 4000 AN
            [Campo('ZMF_CUPOML', '', 'Cupom (via estabelecimento)', ''), FormatAtt(4000)]
            property merchant_receipt: string read Fmerchant_receipt write Setmerchant_receipt;

            // authorizer_id	Código da autorizadora utilizada na transação.	< 4 N  (e-mail do Rogerio esse campo é o codigo da bandeira)
            [Campo('ZMF_CODTRA', '', 'Código da bandeira', ''), FormatAtt(10)]
            property authorizer_id: string read Fauthorizer_id write Setauthorizer_id;

            // acquirer_id	Código do adquirente utilizado na transação.	< 4 N
            [Campo('ZMF_CODADQ', '', 'Código do adquirente utilizado na transação', ''), FormatAtt(10)]
            property acquirer_id: String read Facquirer_id write Setacquirer_id;

            // acquirer_name	Nome do adquirente utilizado na transação.	< 100 AN
            [Campo('ZMF_NAMADQ', '', 'Nome do adquirente', ''), FormatAtt(100)]
            property acquirer_name: String read Facquirer_name write Setacquirer_name;

            // authorizer_date	Data de efetivação do pagamento retornada pelo autorizador no formato DD/MM/AAAA'T'HH:mm. Exemplo: 13/07/2017T16:03	= 16 D
            [Campo('ZMF_DTAUT', '', 'Data de efetivação do pagamento', ''), FormatAtt(20)]
            property authorizer_date: string read Fauthorizer_date write Setauthorizer_date;

            // authorization_number	Número de autorização.	< 6 AN
            [Campo('ZMF_NUMAUT', '', 'Número de autorização', ''), FormatAtt(6)]
            property authorization_number: String read Fauthorization_number write Setauthorization_number;

            // amount	Valor dos pagamentos agendados especificado pela loja (em centavos) na criação da transação.	< 12 N
            [Campo('ZMF_VALOR', '', 'Valor (em centavos) na criação da transação', ''), FormatAtt(9), NumberOnly]
            property amount: Integer read Famount write Setamount;

            // payment_type	Tipo do pagamento da autorizadora escolhida: B = boleto, C = crédito, D = débito, P = cartão crédito Private Label puro, T = tranferência bancária, G = cartão gift, O = outros meios de pagamentos, W = Boleto NR via Web Service	= 1 AN
            [Campo('ZMF_TIPPAG', '', 'Tipo do pagamento da autorizadora', ''), FormatAtt(1)]
            property payment_type: String read Fpayment_type write Setpayment_type;

            // issuer	Código da bandeira retornado pelo autorizador.	< 5 AN
            [Campo('ZMF_BANDEI', '', 'Código da bandeira', ''), FormatAtt(5)]
            property issuer: string read Fissuer write Setissuer;

            // authorizer_merchant_id	Código de afiliação do lojista na autorizadora.	< 100 AN
            [Campo('ZMF_CODLOJ', '', 'Código de afiliação do lojista na autorizadora', ''), FormatAtt(100)]
            property authorizer_merchant_id: String read Fauthorizer_merchant_id write Setauthorizer_merchant_id;

            // terminal_id	Código do terminal utilizada na transação	< 8 AN
            [Campo('ZMF_CODTER', '', 'Código do terminal utilizada na transação', ''), FormatAtt(10)]
            property terminal_id: String read Fterminal_id write Setterminal_id;

            // payment_date	Data de efetivação do pagamento no Carat no formato DD/MM/AAAA'T'HH:mm. Exemplo: 13/07/2017T16:03	= 16 D
            [Campo('ZMF_DTPAG', '', 'Data de efetivação do pagamento no Carat', ''), FormatAtt(20)]
            property payment_date: String read Fpayment_date write Setpayment_date;

            // installments	Número de parcelas a ser utilizado nos pagamentos agendados.	< 2 N
            [Campo('ZMF_PARCEL', '', 'Número de parcelas', ''), FormatAtt(8), NumberOnly]
            property installments: Integer read Finstallments write Setinstallments;

            // merchant_usn	Número sequencial único enviado pela loja na criação da transação.	< 12 N
            [Campo('ZMF_NSULJ', 'NSU enviado pela loja na criação da transação', '', ''), FormatAtt(12)]
            property merchant_usn: String read Fmerchant_usn write Setmerchant_usn;

            // tid	ID da transação no adquirente. Este campo só é retornado em transações com adquirentes externos ao SiTef.	< 40 AN
            [Campo('ZMF_IDTRAN', '', 'D da transação no adquirente', ''), FormatAtt(40)]
            property tid: String read Ftid write Settid;

            // eci	Eletronic Commerce Indicator (indicador do nível de segurança da transação do pagamento).	< 3 AN
            [Campo('ZMF_ECI', '', 'Eletronic Commerce Indicator', ''), FormatAtt(3)]
            property eci: String read Feci write Seteci;

            // xid	Campo XID retornado em autenticações 3DS ou certos adquirentes.	< 40 AN
            [Campo('ZMF_XID', '', 'Campo XID retornado em autenticações 3DS', ''), FormatAtt(40)]
            property xid: String read Fxid write Setxid;

            // balance	Saldo disponível após pagamentos com cartões tipo Gift.	< 12 N
            [Campo('ZMF_BALANC', '', 'Saldo disponível após pagamentos', ''), FormatAtt(12)]
            property balance: String read Fbalance write Setbalance;

            // STATUS DO SIATD
            // RX - Link Gerado,
            // TX - Processando Workflow,
            // RW - Liberado Operadora,
            // RY - Liberado Faturamento,
            // EX - Excluído Protheus,
            // CO - Cancelado Operadora,
            // OK - Venda Faturada Protheus,
            // ER - Erro Sistema
            // NE - Negado operadora
            [Campo('ZMF_SITUA', '', 'Situa', ''), FormatAtt(2)]
            property situa: string read Fsitua write Setsitua;

            [Campo('ZMF_USERID', '', 'Usuario Sistema', ''), FormatAtt(50)]
            property userId: String read FuserId write SetuserId;

            function ValidarCampos(): Boolean;

            procedure CamposLista(var pListaCamposNaoAlterados: TList<string>);
    end;

implementation

uses
    SimpleRTTI, System.SysUtils, SimpleInterface, dmSistema, uCore;

{ TLinkPag_DadosZMF }

procedure TLinkPag_DadosZMF.CamposLista(var pListaCamposNaoAlterados: TList<string>);
begin
    TSimpleRTTI<TLinkPag_DadosZMF>.New(Self).PegaListaDeCampos(pListaCamposNaoAlterados);
end;

constructor TLinkPag_DadosZMF.Create();
begin
    TSimpleRTTI<TLinkPag_DadosZMF>.New(Self).CarregarValorPadrao(Self);
end;

destructor TLinkPag_DadosZMF.Destroy;
begin

    inherited;
end;

procedure TLinkPag_DadosZMF.Setacquirer_id(const Value: String);
begin
    Facquirer_id := Value;
end;

procedure TLinkPag_DadosZMF.Setacquirer_name(const Value: String);
begin
    Facquirer_name := Value;
end;

procedure TLinkPag_DadosZMF.Setamount(const Value: Integer);
begin
    Famount := Value;
end;

procedure TLinkPag_DadosZMF.Setauthorization_number(const Value: String);
begin
    Fauthorization_number := Value;
end;

procedure TLinkPag_DadosZMF.Setauthorizer_code(const Value: string);
begin
    Fauthorizer_code := Value;
end;

procedure TLinkPag_DadosZMF.Setauthorizer_date(const Value: string);
begin
    Fauthorizer_date := Value;
end;

procedure TLinkPag_DadosZMF.Setauthorizer_id(const Value: string);
begin
    Fauthorizer_id := Value;
end;

procedure TLinkPag_DadosZMF.Setauthorizer_merchant_id(const Value: String);
begin
    Fauthorizer_merchant_id := Value;
end;

procedure TLinkPag_DadosZMF.Setauthorizer_message(const Value: string);
begin
    Fauthorizer_message := Value;
end;

procedure TLinkPag_DadosZMF.Setbalance(const Value: String);
begin
    Fbalance := Value;
end;

procedure TLinkPag_DadosZMF.SetbandeiraTodimo(const Value: String);
begin
    FbandeiraTodimo := Value;
end;

procedure TLinkPag_DadosZMF.SetcartId(const Value: String);
begin
    FcartId := Value;
end;

procedure TLinkPag_DadosZMF.Setcelular(const Value: String);
begin
    Fcelular := Value;
end;

procedure TLinkPag_DadosZMF.SetcelularDdd(const Value: String);
begin
    FcelularDdd := Value;
end;

procedure TLinkPag_DadosZMF.SetcelularDdi(const Value: String);
begin
    FcelularDdi := Value;
end;

procedure TLinkPag_DadosZMF.SetclienteEmail(const Value: String);
begin
    FclienteEmail := Value;
end;

procedure TLinkPag_DadosZMF.SetclienteNome(const Value: String);
begin
    FclienteNome := Value;
end;

procedure TLinkPag_DadosZMF.SetcodigoAdquirenteTodimo(const Value: String);
begin
    FcodigoAdquirenteTodimo := Value;
end;

procedure TLinkPag_DadosZMF.Setcustomer_receipt(const Value: String);
begin
    Fcustomer_receipt := Value;
end;

procedure TLinkPag_DadosZMF.SetdataInclusao(const Value: String);
begin
    FdataInclusao := Value;
end;

procedure TLinkPag_DadosZMF.Setdelet(const Value: String);
begin
    Fdelet := Value;
end;

procedure TLinkPag_DadosZMF.Setdescription(const Value: string);
begin
    Fdescription := Value;
end;

procedure TLinkPag_DadosZMF.Seteci(const Value: String);
begin
    Feci := Value;
end;

procedure TLinkPag_DadosZMF.Setesitef_usn(const Value: String);
begin
    Fesitef_usn := Value;
end;

procedure TLinkPag_DadosZMF.Setfilial(const Value: string);
begin
    Ffilial := Value;
end;

procedure TLinkPag_DadosZMF.SetformaPagamento(const Value: String);
begin
    FformaPagamento := Value;
end;

procedure TLinkPag_DadosZMF.Sethost_usn(const Value: string);
begin
    Fhost_usn := Value;
end;

procedure TLinkPag_DadosZMF.Setid(const Value: Integer);
begin
    Fid := Value;
end;

procedure TLinkPag_DadosZMF.SetidDelete(const Value: Integer);
begin
    FidDelete := Value;
end;

procedure TLinkPag_DadosZMF.Setinstallments(const Value: Integer);
begin
    Finstallments := Value;
end;

procedure TLinkPag_DadosZMF.Setissuer(const Value: string);
begin
    Fissuer := Value;
end;

procedure TLinkPag_DadosZMF.Setmerchant_receipt(const Value: string);
begin
    Fmerchant_receipt := Value;
end;

procedure TLinkPag_DadosZMF.Setmerchant_usn(const Value: String);
begin
    Fmerchant_usn := Value;
end;

procedure TLinkPag_DadosZMF.Setnit(const Value: String);
begin
    Fnit := Value;
end;

procedure TLinkPag_DadosZMF.Setnsuesitef(const Value: String);
begin
    Fnsuesitef := Value;
end;

procedure TLinkPag_DadosZMF.SetorcamentoNumero(const Value: String);
begin
    ForcamentoNumero := Value;
end;

procedure TLinkPag_DadosZMF.SetorcamentoValorLink(const Value: Currency);
begin
    ForcamentoValorLink := Value;
end;

procedure TLinkPag_DadosZMF.Setorder_id(const Value: String);
begin
    Forder_id := Value;
end;

procedure TLinkPag_DadosZMF.Setparcelas(const Value: Integer);
begin
    Fparcelas := Value;
end;

procedure TLinkPag_DadosZMF.Setpayment_date(const Value: String);
begin
    Fpayment_date := Value;
end;

procedure TLinkPag_DadosZMF.Setpayment_type(const Value: String);
begin
    Fpayment_type := Value;
end;

procedure TLinkPag_DadosZMF.SetresponseCode(const Value: Integer);
begin
    FresponseCode := Value;
end;

procedure TLinkPag_DadosZMF.Setsitef_usn(const Value: string);
begin
    Fsitef_usn := Value;
end;

procedure TLinkPag_DadosZMF.Setsitua(const Value: string);
begin
    Fsitua := Value;
end;

procedure TLinkPag_DadosZMF.Setstatus(const Value: string);
begin
    Fstatus := Value;
end;

procedure TLinkPag_DadosZMF.Setterminal_id(const Value: String);
begin
    Fterminal_id := Value;
end;

procedure TLinkPag_DadosZMF.Settid(const Value: String);
begin
    Ftid := Value;
end;

procedure TLinkPag_DadosZMF.Seturl(const Value: String);
begin
    Furl := Value;
end;

procedure TLinkPag_DadosZMF.SetuserId(const Value: String);
begin
    FuserId := Value;
end;

procedure TLinkPag_DadosZMF.Setxid(const Value: String);
begin
    Fxid := Value;
end;

function TLinkPag_DadosZMF.ValidarCampos(): Boolean;
var
    iRtti: iSimpleRTTI<TLinkPag_DadosZMF>;
begin
    Result := False;
    try
        try
            iRtti := TSimpleRTTI<TLinkPag_DadosZMF>.New(Self);
            if not iRtti.ValidarCampo() then
                Exit;

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.ValidarCampos - Erro ao validar campos!');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        // if (Result = False) and (pStatusResposta <> trErroInterno) then
        // pStatusResposta := trErroDeSolicitacao;
    end;

end;

end.
