unit clsEnumeradores;

interface

uses
    System.TypInfo, Data.DB, Vcl.StdCtrls;

type
    TExec = procedure of object;

type
    { Array }
    TDArrayString = array of string;
    TDArray = array of array of string;

    TBooleanFieldType = (bfUnknown, bfBoolean, bfInteger);
    TDataSetFieldType = (dfUnknown, dfJSONObject, dfJSONArray);

    { }
    TCriptografa = (crCriptografar, crDescriptografar);

    { Tabelas/Campos }
    TTiposCamposComponente = (tcEdit, tcEditSemBorda, tcEditMask, tcEditMaskSemBorda, tcCombo, tcGrid, tcCheckbox, tcNenhum);
    TTiposMascaras = (tmData, tmNumerico, tmCpfCgc, tmCep, tmCelularSemDDD, tmCelularComDDD, tmNenhum, tmDestaque);
    TTipoTabela = (ttCabecalho, ttItem, ttSubItem);
    TTiposCampo = (tcString, tcInteger, tcNumerico);
    TTabelaModo = (tmExclusivo, tmCompartilhado, tmExclusivoMostraFiliais, tmCompartilhadoPreencheFilial);
    TPrimaryKey = (pkPrimaryKey, pkNoPrimaryKey, pkFiltro);
    TCampoObrigatorio = (coObrigatorio, coNaoObrigatorio);
    TCampoSomenteLeitura = (csSomenteLeitura, csEditavel);
    TAbaCadastro = (acCadastro, acAba2, acAba3, acAba4, acAba5, acNenhuma, acAbaSub4_1, acAbaSub4_2, acAbaSub4_3, acAbaSub4_4, acAbaSub4_5);
    TSistemaLegado = (slSIATD, slTOTVS);
    TCampoContexto = (ccCampoReal, ccCampoVirtual);
    TCampoAcessibilidade = (caVisivel, caInvisivel);
    TValidaValor = (vvValidarValor, vvNaoValidar);

    { Filtros }
    // TTipoPesquisa = (tpNormal, tpDe_Ate, tpContem);
    TOperadores = (opIgual, opDe_Ate, opContem, opContemUpperCampo, opDifernte);

    { Datas }
    TDataFormatos = (df_StringParaData, df_StringParaDataFormatada, df_DataParaString, df_DataSemBarras, df_DataParaDataFormatada, df_TiraBarras, df_DataParaStringComTracoAAAA_MM_DD,
        df_DataStringParaDataMMDDAAAA_Formatada, df_DataMMDDAAAA_ParaData);
    TDJsonMostrarColunasTabelaDic = (jm_MostrarTodasColunas, jm_NaoMostrarTodasColunas);

    { Impressora }
    TImpTipoImpressao = (DISCO, DIRETO, DLL);

    TImpPorta = (COM1, COM2, COM3, COM4, COM5, COM6, COM7, COM8, COM9, LPT1, LPT2, USB, ETHERNET);
    TImpresoraFabricante = (BEMATECH, DARUMA, EPSON, ZEBRA, NAODEFINIDO);
    TEnumBematech_Tipo_Impressora = (BemaTipo_USB, BemaTipo_RS232, BemaTipo_TCP_IP, BemaTipo_Bluetooth, BemaTipo_Android);

    TGuilhotina = (gParcial, gTotal);
    TTipoLetra = (tlComprimido, tlNormal, tlElite);

    { Banco }
    TWithNolock = (ComWithNolock, SemWithNolock);

    { Sistema }
    TTipoFilial = (tfNenhum, tfFilialLoja, tfFilialCD);
    TSenhaTipoValidacao = (stSemValidacao, stAlfaNumerico, stAlfaNum_e_Simbolo, stAlfaNum_e_Simbolo_e_Maiuscula_e_Minuscula);
    TTipo_Limite_Credito = (pAlteracao_Cadastro, pLiberacao_Venda);
    TTipoOperacaoFiscal = (Venda, DevolucaoDeVenda, TransferenciaParaRevenda);

    TRotinaTipoSistema = (rts_SomenteRotinasMobile, rts_TodasRotinas);
    TUsuarioTipo = (ut_Usuario, ut_Grupo, ut_Todos);

    { Telas }
    TOperacaoTela = (otIncluir, otExcluir, otAlterar, otVisualisar, otSelecionar, otNenhum, otConsultar);
    TTipoManutencao = (tmLimparCamposCadastro, tmPegarValor, tmPegaValorOriginal, tmAtualizarValor, tmFoco, tmSalvar, tmEnableCampo, tmValidaCombo, tmPegaValorSalvar, tmCarregarComponente,
        tmCampoVisible);
    TOperacaoManutencao = (omPopular, omManutencao, omAtualizarValorOriginal);
    TTipoManutencaoPesquisqa = (tmpPegarValor, tmpAtualizarValor);
    TPosicaoBotao = (pbSim, pbNao);

    { Vendas }
    TTipoToken = (TDE, LimiteCedito, NaoValidarTipo);
    TTipoGrupo = (tgVendas, tgGerente, tgAdministrador, tgGerente_ou_Administrador);
    TEnum_Z3_ORCLIB = (soOrcado, soLiberado, soLiberadoAguardandoPagamento, soEnviado, soBloqueado, soFaturado, soCartaoTodimoBloquear, soCartaoTodimoOrcado, soCartaoTodimoLiberado,
        soCartaoTodimoEnviado, soCartaoTodimoLiberadoFaturarTOTVS, soCartaoTodimoFaturado, soFaturadoSIATD, soStatusEmBranco);
    TStatusOrcamentoBloquearDesbloquear = (sobBloquearOrcamento, sobDesbloquearOrcamento, sobNaoFazerNada);
    TTipoUsuario = (tuVendedor, tuGerente, tuSupervisor, tuRegional, tuDiretor, tuNenhum);
    TRupturaOrigem = (roOrcamento, roPesquisa);
    TTipoPesquisaProdutoOrc = (poProduto, poPesquisaUpSelling, poPesquisaDownSelling, poPesquisaSimilar, poPesquisaCrossSelling, poNenhum, poCodigoProdutoComIN);
    TOrcamentoTipoPesquisa = (otpSelecionar, otpOrcamento, otpLiberar, otpDesbloquear);
    TTipoPA = (ComissaoAplicada, Produto);
    TTipoRateio = (trDescontos, trDespesas, trJuros);
    TTipoDoItem = (TINenhum, TIItemFilho, TIItemPai);
    TValidacaoOrcamento = (voLimparCondicaoPagamento, voNaoLimparCondicaoPagamento, voAtualizarItensOrcamento, voNaoAtualizarItensOrcamento);
    TEnum_Z80_SIATD = (zsEnviarRX, zsBloquearTX, zsVoltaOrcadoCO, zsNulo);
    TEnum_Z80_TOTVS = (ztAguardandoIntegrarRX, ztIntegradoRY, ztIntegrandoTX, ztAguardandoPagamentoCT, ztEmUsoCaixaCX, ztFaturadoOK, ztCaixaCancelouOperacaoCO, ztErroIntegracaoER, ztDeletadoTotvsDE,
        ztErroReservarEstoqueRE, ztNulo);
    TEnum_MBT_TPJURO = (MBT_Simples, MBT_Compros, MBT_Price);

    { LinkPagamento }
    TLinkPagFornecedores = (linkPag_SoftwareExpress);

    TEnumHelperZ3_ORCLIB = record helper for TEnum_Z3_ORCLIB
        function ToString: string;
        function ToDescricao: string;
        function ToEnum(EnumValor: String): TEnum_Z3_ORCLIB;
    end;

    TEnumHelperZ80_SIATD = record helper for TEnum_Z80_SIATD
        function ToString: string;
        function ToDescricao: string;
        function ToEnum(EnumValor: String): TEnum_Z80_SIATD;
    end;

    TEnumHelperZ80_TOTVS = record helper for TEnum_Z80_TOTVS
        function ToString: string;
        function ToDescricao: string;
        function ToEnum(EnumValor: String): TEnum_Z80_TOTVS;
    end;

    TEnumHelperMBT_TPJURO = record helper for TEnum_MBT_TPJURO
        function ToString: string;
        function ToDescricao: string;
        function ToEnum(EnumValor: String): TEnum_MBT_TPJURO;
    end;

const
    // O que vai ser gravado no banco
    te_Z3_ORCLIB: array [TEnum_Z3_ORCLIB] of string = ('2-ORC', '1-LIB', '1-LRP', '1-ENV', '4-BLO', 'FAT', '2-BCT', '2-CTD', '1-CTD', '1-CTE', 'FATCT', 'CTFAT', '4-FAT', '');
    // Conversao para string
    te_Z3_ORCLIBDescr: array [TEnum_Z3_ORCLIB] of string = ('Orcado', 'Liberado', 'LiberadoAguardandoPagamento', 'Enviado', 'Bloqueado', 'Faturado', 'CartaoTodimoBloquear', 'CartaoTodimoOrcado',
        'CartaoTodimoLiberado', 'CartaoTodimoEnviado', 'CartaoTodimoLiberadoFaturarTOTVS', 'CartaoTodimoFaturado', 'FaturadoSIATD', 'statusEmBranco');

    te_Z80_SIATD: array [TEnum_Z80_SIATD] of string = ('RX', 'TX', 'CO', '');
    te_Z80_SIATDDescr: array [TEnum_Z80_SIATD] of string = ('Enviado', 'Bloqueado para uso', 'Volta Orcado', 'Nulo');

    te_Z80_TOTVS: array [TEnum_Z80_TOTVS] of string = ('RX', 'RY', 'TX', 'CT', 'CX', 'OK', 'CO', 'ER', 'DE', 'RE', '');
    te_Z80_TOTVSDescr: array [TEnum_Z80_TOTVS] of string = ('ztAguardandoIntegrarRX', 'ztIntegradoRY', 'ztIntegrandoTX', 'ztAguardandoPagamentoCT', 'ztEmUsoCaixaCX', 'ztFaturadoOK',
        'ztCaixaCancelouOperacaoCO', 'ztErroIntegracaoER', 'ztDeletadoTotvsDE', 'ztErroReservarEstoqueRE', 'Nulo');

    te_MBT_TPJURO: array [TEnum_MBT_TPJURO] of string = ('1', '2', '3');
    te_MBT_TPJURODescr: array [TEnum_MBT_TPJURO] of string = ('Simples', 'Composto', 'Price');

    // teZMF_SITUA: array [TEnum_ZMF_SITUA] of string = ('RX', 'TX', 'RW', 'RY', 'EX', 'CO', 'OK', 'ER', 'NE', '');
    // teZMF_SITUADescr: array [TEnum_ZMF_SITUA] of string = ('RX - Link Gerado', 'TX - Processando Workflow', 'RW - Liberado Operadora', 'RY - Liberado Faturamento', 'EX - Excluído Protheus', 'CO - Cancelado operadora', 'OK - Venda Faturada Protheus', 'ER - Erro Sistema', 'NE - Negado operadora',
    // 'Inválido');

    // teZMF_STATUS: array [TEnum_ZMF_STATUS] of string = ('NOV', 'INV', 'PPC', 'PPN', 'PEN', 'CON', 'NEG', 'ERR', 'BLQ', 'EXP', 'EST', 'AGU', 'ABA', 'CAN', 'RET');
    // teZMF_STATUSDescr: array [TEnum_ZMF_STATUS] of string = ('Nova', 'Inválida', 'Pendente de confirmação', 'Desfeita', 'Aguardando pagamento', 'Efetuada', 'Negada', 'Erro ao efetuar pagamento', 'Bloqueada', 'Expirada', 'Estornada', 'Aguardando Usuário', 'Abandonada', 'Cancelada', 'Retentativa');

type
    TEnumeradorFuncoes = class
        public
            class function EnumToInt<T>(const EnumValue: T): Integer;
            class function EnumToString<T>(EnumValor: T): String;
            class function StringToEnum<T>(EnumValor: String): T;
            class function ConverteOperacaoTelaParaString(Operacao: TOperacaoTela): String;
            class function ConverteStringParaOperacaoTela(Operacao: string): TOperacaoTela;
            class function Converter_TipoSIATD_para_TFieldType(tipoCampo: String): TFieldType;
            class function Converter_AbaCadastro_para_TAbaCadastro(pAba: string): TAbaCadastro;
            class function Converter_TipoUsuario_para_String_Grava_Banco(TipoUsuario: TTipoUsuario): string;
            class function Converter_TipoUsuario_para_String(TipoUsuario: TTipoUsuario): string;
            class function Converter_TStatusOrcamento_String(pStatusOrcamentoZ3_ORCLIB: TEnum_Z3_ORCLIB): string;
            class function Converter_String_Para_TStatusOrcamento(pStatusOrcamentoZ3_ORCLIB: String): TEnum_Z3_ORCLIB;
            class procedure PopulateListEnum<T>(combo: TComboBox);
    end;

implementation

uses
    System.SysUtils;

{ TEnumeradorFuncoes }

class function TEnumeradorFuncoes.ConverteOperacaoTelaParaString(Operacao: TOperacaoTela): String;
begin
    if Operacao = otIncluir then
        Result := 'Incluir'
    else if Operacao = otAlterar then
        Result := 'Alterar'
    else if Operacao = otExcluir then
        Result := 'Excluir'
    else if Operacao = otVisualisar then
        Result := 'Visualisar'
    else if Operacao = otSelecionar then
        Result := 'Selecionar'
    else if Operacao = otConsultar then
        Result := 'Consultar'
    else
        Result := '';
end;

class function TEnumeradorFuncoes.Converter_AbaCadastro_para_TAbaCadastro(pAba: string): TAbaCadastro;
begin
    Result := acNenhuma;
    if pAba = 'ABA1' then
        Result := acCadastro
    else if pAba = 'ABA2' then
        Result := acAba2
    else if pAba = 'ABA3' then
        Result := acAba3
    else if pAba = 'ABA4' then
        Result := acAba4;
end;

class function TEnumeradorFuncoes.Converter_String_Para_TStatusOrcamento(pStatusOrcamentoZ3_ORCLIB: String): TEnum_Z3_ORCLIB;
begin
    Result := soOrcado;

    if pStatusOrcamentoZ3_ORCLIB = '2-ORC' then
        Result := soOrcado
    else if pStatusOrcamentoZ3_ORCLIB = '1-LIB' then
        Result := soLiberado
    else if pStatusOrcamentoZ3_ORCLIB = '1-LRP' then
        Result := soLiberadoAguardandoPagamento // Liberado com restrição de pagamento "Aguardando confirmação do pagamento"
    else if pStatusOrcamentoZ3_ORCLIB = '1-ENV' then
        Result := soEnviado
    else if pStatusOrcamentoZ3_ORCLIB = '4-BLO' then
        Result := soBloqueado
    else if pStatusOrcamentoZ3_ORCLIB = 'FAT' then
        Result := soFaturado
    else if pStatusOrcamentoZ3_ORCLIB = '2-BCT' then
        Result := soCartaoTodimoBloquear // Cetelem Bloquea
    else if pStatusOrcamentoZ3_ORCLIB = '2-CTD' then
        Result := soCartaoTodimoOrcado // Cetelem Orçado
    else if pStatusOrcamentoZ3_ORCLIB = '1-CTD' then
        Result := soCartaoTodimoLiberado // Cetelem Liberado
    else if pStatusOrcamentoZ3_ORCLIB = '1-CTE' then
        Result := soCartaoTodimoEnviado // Cetelem Enviado
    else if pStatusOrcamentoZ3_ORCLIB = 'FATCT' then
        Result := soCartaoTodimoLiberadoFaturarTOTVS // Cetelem Faturar TOTVS
    else if pStatusOrcamentoZ3_ORCLIB = 'CTFAT' then
        Result := soCartaoTodimoFaturado; // Cetelem Faturado TOTVS
end;

class function TEnumeradorFuncoes.Converter_TipoSIATD_para_TFieldType(tipoCampo: String): TFieldType;
begin
    if tipoCampo = 'varchar' then
        Result := ftString
    else if tipoCampo = 'int' then
        Result := ftInteger
    else if tipoCampo = 'boolean' then
        Result := ftBoolean
    else if tipoCampo = 'float' then
        Result := ftFloat
    else if tipoCampo = 'currency' then
        Result := ftCurrency
    else if tipoCampo = 'autoinc' then
        Result := ftAutoInc
    else if tipoCampo = 'blob' then
        Result := ftBlob
    else
        Result := ftString;
end;

class function TEnumeradorFuncoes.Converter_TipoUsuario_para_String(TipoUsuario: TTipoUsuario): string;
begin
    Result := EnumToString<TTipoUsuario>(TipoUsuario);
end;

class function TEnumeradorFuncoes.Converter_TipoUsuario_para_String_Grava_Banco(TipoUsuario: TTipoUsuario): string;
begin
    case TipoUsuario of
        tuVendedor:
            Result := 'V';
        tuGerente:
            Result := 'G';
        tuSupervisor:
            Result := 'S';
        tuRegional:
            Result := 'R';
        tuDiretor:
            Result := 'D';
        tuNenhum:
            Result := '';
    end;
end;

class function TEnumeradorFuncoes.Converter_TStatusOrcamento_String(pStatusOrcamentoZ3_ORCLIB: TEnum_Z3_ORCLIB): string;
begin
    try
        Result := '';
        case pStatusOrcamentoZ3_ORCLIB of
            soOrcado:
                Result := '2-ORC';
            soLiberado:
                Result := '1-LIB';
            soLiberadoAguardandoPagamento:
                Result := '1-LRP'; // Liberado com Restricao no Pagamento "Aguardando confirmacao de pagamento"
            soEnviado:
                Result := '1-ENV';
            soBloqueado:
                Result := '4-BLO';
            soFaturado:
                Result := 'FAT';
            soCartaoTodimoBloquear:
                Result := '2-BCT'; // Cetelem Bloquea
            soCartaoTodimoOrcado:
                Result := '2-CTD'; // Cetelem Orçado
            soCartaoTodimoLiberado:
                Result := '1-CTD'; // Cetelem Liberado
            soCartaoTodimoEnviado:
                Result := '1-CTE'; // Cetelem Enviado
            soCartaoTodimoLiberadoFaturarTOTVS:
                Result := 'FATCT'; // Cetelem Faturar TOTVS
            soCartaoTodimoFaturado:
                Result := 'CTFAT'; // Cetelem Faturado TOTVS
        end;
    except
        on E: Exception do
            raise Exception.Create('Erro ao converter TEnumeradorFuncoes.Converter_TStatusOrcamento_String ' + E.message);
    end;
end;

class function TEnumeradorFuncoes.ConverteStringParaOperacaoTela(Operacao: string): TOperacaoTela;
begin
    if Operacao = 'Incluir' then
        Result := otIncluir
    else if Operacao = 'Alterar' then
        Result := otAlterar
    else if Operacao = 'Excluir' then
        Result := otExcluir
    else if Operacao = 'Visualisar' then
        Result := otVisualisar
    else if Operacao = 'Selecionar' then
        Result := otSelecionar
    else if Operacao = 'Consultar' then
        Result := otConsultar
    else
        Result := otNenhum;
end;

class function TEnumeradorFuncoes.EnumToInt<T>(const EnumValue: T): Integer;
begin
    Result := 0;
    Move(EnumValue, Result, sizeOf(EnumValue));
end;

class function TEnumeradorFuncoes.EnumToString<T>(EnumValor: T): String;
begin
    Result := GetEnumName(TypeInfo(T), EnumToInt(EnumValor));
end;

class procedure TEnumeradorFuncoes.PopulateListEnum<T>(combo: TComboBox);
var
    i: Integer;
    StrTexto: String;
    Enum: Integer;
begin
    i := 0;
    combo.Clear;
    try
        repeat
            StrTexto := trim(GetEnumName(TypeInfo(T), i));
            Enum := GetEnumValue(TypeInfo(T), StrTexto);
            combo.Items.Add(StrTexto);
            inc(i);
        until Enum < 0;
        combo.Items.Delete(pred(combo.Items.Count));
        combo.ItemIndex := combo.Items.Count - 1;
    except
        raise EConvertError.Create('O Parâmetro passado não corresponde a um Tipo ENUM');
    end;
end;

class function TEnumeradorFuncoes.StringToEnum<T>(EnumValor: String): T;
var
    P: PTypeInfo;
begin
    P := PTypeInfo(TypeInfo(T));
    case P^.Kind of
        tkEnumeration:
            case GetTypeData(P)^.OrdType of
                otSByte, otUByte:
                    PByte(@Result)^ := GetEnumValue(P, EnumValor);
                otSWord, otUWord:
                    PWord(@Result)^ := GetEnumValue(P, EnumValor);
                otSLong, otULong:
                    PCardinal(@Result)^ := GetEnumValue(P, EnumValor);
            end;
    else
        raise Exception.Create('Não é um enumarado!');
    end;
end;

{ TEnumHelperZ3_ORCLIB }

function TEnumHelperZ3_ORCLIB.ToDescricao: string;
begin
    Result := te_Z3_ORCLIBDescr[Self];
end;

function TEnumHelperZ3_ORCLIB.ToEnum(EnumValor: String): TEnum_Z3_ORCLIB;
var
    i: Integer;
begin
    Self := soOrcado;
    Result := soOrcado;
    for i := Ord(Low(TEnum_Z3_ORCLIB)) to Ord(High(TEnum_Z3_ORCLIB)) do
    begin
        if (TEnum_Z3_ORCLIB(i).ToString.trim = EnumValor.trim) or (TEnum_Z3_ORCLIB(i).ToDescricao.trim = EnumValor.trim) then
        begin
            Self := TEnum_Z3_ORCLIB(i);
            Result := TEnum_Z3_ORCLIB(i);
            Exit;
        end;
    end;
end;

function TEnumHelperZ3_ORCLIB.ToString: string;
begin
    Result := te_Z3_ORCLIB[Self];
end;

// { TEnumHelperZMF_SITUA }
//
// function TEnumHelperZMF_SITUA.ToDescricao: string;
// begin
// Result := teZMF_SITUADescr[Self];
// end;
//
// procedure TEnumHelperZMF_SITUA.ToEnum(EnumValor: String);
// var
// i: Integer;
// begin
// Self := invalido;
// for i := Ord(Low(TEnum_ZMF_SITUA)) to Ord(High(TEnum_ZMF_SITUA)) do
// begin
// if (TEnum_ZMF_SITUA(i).ToString = EnumValor) or (TEnum_ZMF_SITUA(i).ToDescricao = EnumValor) then
// begin
// Self := TEnum_ZMF_SITUA(i);
// end;
// end;
// end;
//
// function TEnumHelperZMF_SITUA.ToString: string;
// begin
// Result := teZMF_SITUA[Self];
// end;

{ TEnumHelperZMF_STATUS }

// function TEnumHelperZMF_STATUS.ToDescricao: string;
// begin
// Result := teZMF_STATUSDescr[Self];
// end;
//
// procedure TEnumHelperZMF_STATUS.ToEnum(EnumValor: String);
// var
// i: Integer;
// begin
// Self := ERR;
//
// if EnumValor.Trim.Length <= 3 then
// EnumValor := EnumValor.Trim;
// for i := Ord(Low(TEnum_ZMF_STATUS)) to Ord(High(TEnum_ZMF_STATUS)) do
// begin
// if (TEnum_ZMF_STATUS(i).ToString = EnumValor) or (TEnum_ZMF_STATUS(i).ToDescricao = EnumValor) then
// begin
// Self := TEnum_ZMF_STATUS(i);
// end;
// end;
// end;
//
// function TEnumHelperZMF_STATUS.ToString: string;
// begin
// Result := teZMF_STATUS[Self];
// end;

{ TEnumHelperZ80_SIATD }

function TEnumHelperZ80_SIATD.ToDescricao: string;
begin
    Result := te_Z80_SIATDDescr[Self];
end;

function TEnumHelperZ80_SIATD.ToEnum(EnumValor: String): TEnum_Z80_SIATD;
var
    i: Integer;
begin
    Self := zsEnviarRX;
    Result := zsEnviarRX;
    for i := Ord(Low(TEnum_Z80_SIATD)) to Ord(High(TEnum_Z80_SIATD)) do
    begin
        if (TEnum_Z80_SIATD(i).ToString.trim = EnumValor.trim) or (TEnum_Z80_SIATD(i).ToDescricao.trim = EnumValor.trim) then
        begin
            Self := TEnum_Z80_SIATD(i);
            Result := TEnum_Z80_SIATD(i);
            Exit;
        end;
    end;
end;

function TEnumHelperZ80_SIATD.ToString: string;
begin
    Result := te_Z80_SIATD[Self];
end;

function TEnumHelperZ80_TOTVS.ToDescricao: string;
begin
    Result := te_Z80_TOTVSDescr[Self];
end;

function TEnumHelperZ80_TOTVS.ToEnum(EnumValor: String): TEnum_Z80_TOTVS;
var
    i: Integer;
begin
    Self := ztNulo;
    Result := ztNulo;
    for i := Ord(Low(TEnum_Z80_TOTVS)) to Ord(High(TEnum_Z80_TOTVS)) do
    begin
        if (TEnum_Z80_TOTVS(i).ToString.trim = EnumValor.trim) or (TEnum_Z80_TOTVS(i).ToDescricao.trim = EnumValor.trim) then
        begin
            Self := TEnum_Z80_TOTVS(i);
            Result := TEnum_Z80_TOTVS(i);
            Exit;
        end;
    end;
end;

function TEnumHelperZ80_TOTVS.ToString: string;
begin
    Result := te_Z80_TOTVS[Self];
end;

{ TEnumHelperMBT_TPJURO }

function TEnumHelperMBT_TPJURO.ToDescricao: string;
begin
    Result := te_MBT_TPJURODescr[Self];
end;

function TEnumHelperMBT_TPJURO.ToEnum(EnumValor: String): TEnum_MBT_TPJURO;
var
    i: Integer;
begin
    Self := MBT_Simples;
    Result := MBT_Simples;
    for i := Ord(Low(TEnum_MBT_TPJURO)) to Ord(High(TEnum_MBT_TPJURO)) do
    begin
        if (TEnum_MBT_TPJURO(i).ToString.trim = EnumValor.trim) or (TEnum_MBT_TPJURO(i).ToDescricao.trim = EnumValor.trim) then
        begin
            Self := TEnum_MBT_TPJURO(i);
            Result := TEnum_MBT_TPJURO(i);
            Exit;
        end;
    end;
end;

function TEnumHelperMBT_TPJURO.ToString: string;
begin
    Result := te_MBT_TPJURO[Self];
end;

end.
