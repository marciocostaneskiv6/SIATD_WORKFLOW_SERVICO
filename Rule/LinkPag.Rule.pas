unit LinkPag.Rule;

interface

uses
    REST.Types,
    Vcl.Forms,
    Datasnap.DBClient,
    System.Generics.Collections,
    Entity.LinkPagDados_SIATD_ZMF,
    clsEnumeradores;

type
    iLinkPag_Rule = interface
        ['{05407EBD-2CEE-4FF6-8DDF-3F52CDBE40F3}']

//        function Criar(pSistema: TLinkPagFornecedores; pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String; var pRespPadrao: ISIATDRespostaPadrao): Boolean;
        function ConsultarTransacao(pOrcamentoFilial, pOrcamentoNumero: String): Boolean;
//        function CancelarLink(pSistema: TLinkPagFornecedores; pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String): Boolean;

//        function ConsultarDadosZMF(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String; var pDataSet: TClientDataSet): Boolean;
        function CancelarEnvioOrcamentoTOTVS(pOrcamentoFilial, pOrcamentoNumero: String): Boolean;

//        function WhatsAppReenviar(pSistema: TLinkPagFornecedores; pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String): Boolean;
    end;

    TLinkPag_Rule = class(TInterfacedObject, iLinkPag_Rule)
        private
//            function AbreTelaDadosLink(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String; pLinkPag_DadosZMF: TLinkPag_DadosZMF): Boolean;
//            function LiberarOrcamentoParaFaturar(pUsuarioLogado: String; pLinkPag_DadosZMF: TLinkPag_DadosZMF): Boolean;
        public
            constructor Create;
            destructor Destroy; override;

            class function New: iLinkPag_Rule;
            // Funções da SoftwareExpress
//            function Criar(pSistema: TLinkPagFornecedores; pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String): Boolean;
            function ConsultarTransacao(pOrcamentoFilial, pOrcamentoNumero: String): Boolean;

//            function CancelarLink(pSistema: TLinkPagFornecedores; pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String): Boolean;

            // Funções do SIATD e Protheus/TOTVS
//            function ConsultarDadosZMF(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String; var pDataSet: TClientDataSet): Boolean;
            function CancelarEnvioOrcamentoTOTVS(pOrcamentoFilial, pOrcamentoNumero: String): Boolean;

//            function WhatsAppReenviar(pSistema: TLinkPagFornecedores; pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String): Boolean;
    end;

implementation

uses
    clsFuncoes,
    SimpleRTTI,
    System.SysUtils,
    System.JSON,
    System.StrUtils, LinkPagSIATDRest_Dao, uCore;

{ TLinkPag_Rule }

//function TLinkPag_Rule.AbreTelaDadosLink(pOrcamentoFilial: string; pOrcamentoNumero: string; pUusarioLogado: string; pLinkPag_DadosZMF: TLinkPag_DadosZMF;
//    var pRespPadrao: ISIATDRespostaPadrao): Boolean;
//var
//    oTabelaZMF: TDTabela;
//    oLinkPag_DadosZMF_Lista: TLinkPag_DadosZMF_Lista;
//    i: Integer;
//    oLinkPag_DadosZMF: TLinkPag_DadosZMF;
//begin
//    Result := False;
//    oTabelaZMF := nil;
//    oLinkPag_DadosZMF_Lista := nil;
//    oLinkPag_DadosZMF := pLinkPag_DadosZMF;
//    try
//        try
//            if oLinkPag_DadosZMF = nil then
//            begin
//                if TDaoLinkPag_DadosZMF.New.Get('', pOrcamentoFilial, pOrcamentoNumero, oLinkPag_DadosZMF_Lista, eStatusResposta, pRespPadrao) = False then
//                    Exit;
//
//                if oLinkPag_DadosZMF_Lista = nil then
//                begin
//                    pRespPadrao.AddMenErro('Não existe dados para abrir tela de dados do Link Pagamento!');
//                    Exit;
//                end;
//
//                oLinkPag_DadosZMF := oLinkPag_DadosZMF_Lista[0];
//            end;
//
//            oTabelaZMF := TDTabelasDicionario.ZMF;
//            if TSimpleRTTI<TLinkPag_DadosZMF>.New(oLinkPag_DadosZMF).EntityToTDTabela(oLinkPag_DadosZMF, oTabelaZMF, pRespPadrao) = False then
//                Exit;
//
//            Application.CreateForm(TfLinkPagamentoOrcamentoVSLinkDados, fLinkPagamentoOrcamentoVSLinkDados);
//            fLinkPagamentoOrcamentoVSLinkDados.Tabela := oTabelaZMF;
//            fLinkPagamentoOrcamentoVSLinkDados.lbl_MensagemAPI.Caption := '';
//            fLinkPagamentoOrcamentoVSLinkDados._vUsuarioDigitouSenha := pUusarioLogado;
//            fLinkPagamentoOrcamentoVSLinkDados._vOrcamentoFilial := pOrcamentoFilial;
//            fLinkPagamentoOrcamentoVSLinkDados._vOrcamentoNumero := pOrcamentoNumero;
//            fLinkPagamentoOrcamentoVSLinkDados.ShowModal;
//            fLinkPagamentoOrcamentoVSLinkDados.Free;
//
//            Result := true;
//        except
//            on E: Exception do
//            begin
//                pRespPadrao.AddMenErro('Erro ao abrir tela de dados do Link Pagamento!');
//            end;
//        end;
//    finally
//        try
//            if oTabelaZMF <> nil then
//                FreeAndNil(oTabelaZMF);
//        except
//        end;
//
//        try
//            if oLinkPag_DadosZMF_Lista <> nil then
//            begin
//                for i := 0 to High(oLinkPag_DadosZMF_Lista) do
//                    FreeAndNil(oLinkPag_DadosZMF_Lista[i]);
//
//                oLinkPag_DadosZMF_Lista := nil;
//            end;
//        except
//        end;
//
//        try
//            if oLinkPag_DadosZMF <> nil then
//                FreeAndNil(oLinkPag_DadosZMF);
//        except
//        end;
//    end;
//end;

//function TLinkPag_Rule.CancelarEnvioOrcamentoTOTVS(pFilial: string; pNumeroOrcamentoSIATD: string; pUsuarioSIATD: string): Boolean;
//var
//    iOrcDao: iDaoOrcamentoBackEnd;
//    oOrc: TOrcamentoListar;
//    oDaoZ80: TDaoControleIntegracaoZ80TOTVS;
//    oZ80: TControleIntegracaoZ80TOTVS;
//begin
//    Result := False;
//    oOrc := nil;
//    oDaoZ80 := nil;
//    oZ80 := nil;
//    try
//        try
//            iOrcDao := TDaoOrcamentoBackEnd.New;
//
//            if iOrcDao.Listar('', pFilial, pNumeroOrcamentoSIATD, '', '', '', '', '', '', eStatusResposta, pRespPadrao) = False then
//                Exit;
//
//            iOrcDao.AsObjectListar(oOrc);
//
//            if (oOrc = nil) then
//            begin
//                pRespPadrao.AddMenErro(Self.ClassName);
//                pRespPadrao.AddMenErro('Erro ao consultar orçamento: ' + pFilial + ' ' + pNumeroOrcamentoSIATD);
//                Exit;
//            end;
//
//            if (oOrc.filialCodigo.IsEmpty) then
//            begin
//                pRespPadrao.AddMenErro(Self.ClassName);
//                pRespPadrao.AddMenErro('Erro ao consultar orçamento: ' + pFilial + ' ' + pNumeroOrcamentoSIATD);
//                Exit;
//            end;
//
//            if oOrc.orcamentoStatus <> soLiberadoAguardandoPagamento.ToString then
//            begin
//                pRespPadrao.AddMenErro(Self.ClassName);
//                pRespPadrao.AddMenErro('Status do orçamento não permitido para cancelar link de pagamento: ' + pFilial + ' ' + pNumeroOrcamentoSIATD + ' Status: ' + oOrc.orcamentoStatus);
//                Exit;
//            end;
//
//            oDaoZ80 := TDaoControleIntegracaoZ80TOTVS.Create;
//            if oDaoZ80.Get_XML(pFilial, pNumeroOrcamentoSIATD, pUsuarioSIATD, eStatusResposta, pRespPadrao) = False then
//                Exit;
//
//            oDaoZ80.AsObject(oZ80);
//
//            if oZ80 = nil then
//            begin
//                pRespPadrao.AddMenErro(Self.ClassName);
//                pRespPadrao.AddMenErro('Envio para o TOTVS não encontrado para o orçamento: ' + pFilial + ' ' + pNumeroOrcamentoSIATD + ' Status: ' + oOrc.orcamentoStatus);
//                Exit;
//            end;
//
//            if oZ80.statusProtheus <> 'CT' then
//            begin
//                pRespPadrao.AddMenErro(Self.ClassName);
//                pRespPadrao.AddMenErro('Status do envio do orçamento no TOTVS, não permitido para cancelar link de pagamento: ' + pFilial + ' ' + pNumeroOrcamentoSIATD + ' Status: ' +
//                    oOrc.orcamentoStatus + '  Status Z80_TOTVS: ' + oZ80.orcSZ3Protheus);
//                Exit;
//            end;
//
//            try
//                if oDaoZ80 <> nil then
//                    FreeAndNil(oDaoZ80);
//            except
//                on E: Exception do
//            end;
//
//            oDaoZ80 := TDaoControleIntegracaoZ80TOTVS.Create;
//            if not oDaoZ80.PutTOTVS_Xml(pFilial, pNumeroOrcamentoSIATD, 'RY', pUsuarioSIATD, eStatusResposta, pRespPadrao) then
//            begin
//                pRespPadrao.AddMenErro(Self.ClassName);
//                pRespPadrao.AddMenErro('Erro ao alterar Status Z80_TOTVS: ' + pFilial + ' ' + pNumeroOrcamentoSIATD);
//                Exit;
//            end;
//
//            if not oDaoZ80.PutSIATD_XML(pFilial, pNumeroOrcamentoSIATD, 'TX', pUsuarioSIATD, eStatusResposta, pRespPadrao) then
//            begin
//                pRespPadrao.AddMenErro('Erro ao alterar Status Z80_SIATD: ' + pFilial + ' ' + pNumeroOrcamentoSIATD);
//                Exit;
//            end;
//
//            if not iOrcDao.OrcamentoAlterarStatus(pFilial, pNumeroOrcamentoSIATD, pUsuarioSIATD, pUsuarioSIATD, 0, sobNaoFazerNada, oOrc.orcamentoStatus.Trim, soOrcado, pRespPadrao) then
//            begin
//                pRespPadrao.AddMenErro('Erro ao alterar Status do orçamento: ' + pFilial + ' ' + pNumeroOrcamentoSIATD);
//                Exit;
//            end;
//            Result := true;
//        except
//            on E: Exception do
//            begin
//                pRespPadrao.AddMenErro(E.Message);
//            end;
//        end;
//    finally
//        try
//            if oDaoZ80 <> nil then
//                FreeAndNil(oDaoZ80);
//        except
//            on E: Exception do
//        end;
//
//        try
//            if oOrc <> nil then
//                FreeAndNil(oOrc);
//        except
//            on E: Exception do
//        end;
//
//        try
//            if oZ80 <> nil then
//                FreeAndNil(oZ80);
//        except
//            on E: Exception do
//        end;
//    end;
//end;

//function TLinkPag_Rule.CancelarLink(pSistema: TLinkPagFornecedores; pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String): Boolean;
//var
//    iDao_SoftwareExpress: iDaoSoftwareExpress;
//    oLinkDadosZMF_Lista: TLinkPag_DadosZMF_Lista;
//    i: Integer;
//begin
//    Result := False;
//    iDao_SoftwareExpress := nil;
//    oLinkDadosZMF_Lista := nil;
//    try
//        try
//            // USA A API SIATDRest
//            if TFuncoes.PegaParametro('', 'LINK_USAAPISIATDREST', 'N') = 'S' then
//            begin
//                if TLinkPagSIATDRest_Dao.New.Cancelar(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado) = False then
//                    Exit;
//            end
//            else
//            if pSistema = linkPag_SoftwareExpress then
//            begin
//                // Verifica se já existe um link
//                if TDaoLinkPag_DadosZMF.New.Get('', pOrcamentoFilial, pOrcamentoNumero, oLinkDadosZMF_Lista, eStatusResposta, pRespPadrao) = False then
//                    Exit;
//
//                if oLinkDadosZMF_Lista = nil then
//                begin
//                    pRespPadrao.AddMenErro('Orçamento: ' + pOrcamentoFilial + ' - ' + pOrcamentoNumero + ' não encontrado dados do Link de pagamento!');
//                    Exit;
//                end;
//
//                try
//                    if oLinkDadosZMF_Lista <> nil then
//                    begin
//                        for i := 0 to High(oLinkDadosZMF_Lista) do
//                            FreeAndNil(oLinkDadosZMF_Lista[i]);
//                        oLinkDadosZMF_Lista := nil;
//                    end;
//                except
//                end;
//
//                // Consulta transação do Link
//                iDao_SoftwareExpress := TDaoSoftwareExpress.New;
//                if iDao_SoftwareExpress.ConsultarTransacao(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, oLinkDadosZMF_Lista, pRespPadrao) = False then
//                    Exit;
//
//                if oLinkDadosZMF_Lista = nil then
//                begin
//                    if TDaoLinkPag_DadosZMF.New.Get('', pOrcamentoFilial, pOrcamentoNumero, oLinkDadosZMF_Lista, eStatusResposta, pRespPadrao) = False then
//                        Exit;
//                end;
//
//                if (oLinkDadosZMF_Lista[0].status.Trim = 'AGU') OR (oLinkDadosZMF_Lista[0].status.Trim = 'NOV') // AGU	Aguardando Usuário	Transação aguardando ação do usuário.
//                then
//                begin
//                    if iDao_SoftwareExpress.CancelaLinkPagamento(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, pRespPadrao) = False then
//                        Exit;
//                end;
//
//                Result := true;
//            end;
//        except
//            on E: Exception do
//            begin
//                pRespPadrao.AddMenErro('Erro ao cancelar link de pagamento: ' + TEnumeradorFuncoes.EnumToString<TLinkPagFornecedores>(pSistema) + '!');
//                pRespPadrao.AddMenErro(E.Message);
//            end;
//        end;
//    finally
//        try
//            if oLinkDadosZMF_Lista <> nil then
//            begin
//                for i := 0 to High(oLinkDadosZMF_Lista) do
//                    FreeAndNil(oLinkDadosZMF_Lista[i]);
//                oLinkDadosZMF_Lista := nil;
//            end;
//        except
//        end;
//    end;
//end;

//function TLinkPag_Rule.ConsultarDadosZMF(pOrcamentoFilial: string; pOrcamentoNumero: string; pUusarioLogado: string; var pDataSet: TClientDataSet): Boolean;
//begin
//    Result := False;
//    try
//        try
//            if not TDaoLinkPag_DadosZMF.New.Get('', pOrcamentoFilial, pOrcamentoNumero, pDataSet, eStatusResposta, pRespPadrao) then
//                Exit;
//
//            Result := true;
//        except
//            on E: Exception do
//            begin
//                pRespPadrao.AddMenErro('Erro ao ' + Self.ClassName);
//                pRespPadrao.AddMenErro(E.Message);
//            end;
//        end;
//    finally
//
//    end;
//end;

function TLinkPag_Rule.CancelarEnvioOrcamentoTOTVS(pOrcamentoFilial,
  pOrcamentoNumero: String): Boolean;
begin
    Result := False;
    try
        try
            // USA A API SIATDRest
            if TFuncoes.ParametroValor('', 'LINK_USAAPISIATDREST', 'N') = 'S' then
            begin
                if TLinkPagSIATDRest_Dao.New.cancelar(pOrcamentoFilial, pOrcamentoNumero) = False then
                    Exit;
            end;

            Result := true;
        except
            on E: Exception do
            begin
                LogWrite('Erro ao consultar link de pagamento: ' + pOrcamentoFilial + ' - ' + pOrcamentoNumero + '!');
                LogWrite(E.Message);
            end;
        end;
    finally
    end;
end;

function TLinkPag_Rule.ConsultarTransacao(pOrcamentoFilial, pOrcamentoNumero: String): Boolean;
begin
    Result := False;
    try
        try
            // USA A API SIATDRest
            if TFuncoes.ParametroValor('', 'LINK_USAAPISIATDREST', 'N') = 'S' then
            begin
                if TLinkPagSIATDRest_Dao.New.consultar(pOrcamentoFilial, pOrcamentoNumero) = False then
                    Exit;
            end;

            Result := true;
        except
            on E: Exception do
            begin
                LogWrite('Erro ao consultar link de pagamento: ' + pOrcamentoFilial + ' - ' + pOrcamentoNumero + '!');
                LogWrite(E.Message);
            end;
        end;
    finally
    end;
end;

constructor TLinkPag_Rule.Create;
begin
end;

//function TLinkPag_Rule.Criar(pSistema: TLinkPagFornecedores; pOrcamentoFilial: string; pOrcamentoNumero, pUusarioLogado: string): Boolean;
//var
//    iDao_SoftwareExpress: iDaoSoftwareExpress;
//    oLinkDadosZMF_Lista: TLinkPag_DadosZMF_Lista;
//    i: Integer;
//    ODaoOmniChat: iDaoOmniChat;
//    cQuery: string;
//begin
//    Result := False;
//    iDao_SoftwareExpress := nil;
//    oLinkDadosZMF_Lista := nil;
//    try
//        try
//            // Verifica se já existe um link
//            if TDaoLinkPag_DadosZMF.New.Get('', pOrcamentoFilial, pOrcamentoNumero, oLinkDadosZMF_Lista, eStatusResposta, pRespPadrao) = False then
//                Exit;
//
//            if oLinkDadosZMF_Lista <> nil then
//            begin
//                // RX - Link Gerado,
//                // TX - Processando Workflow,
//                // RW - Liberado Operadora,
//                // RY - Liberado Faturamento,
//                // EX - Excluído Protheus,
//                // CO - Cancelado Operadora,
//                // OK - Venda Faturada Protheus,
//                // ER - Erro Sistema
//                // NE - Negado operadora
//
//                // Pode Criar um novo link
//                if (oLinkDadosZMF_Lista[0].situa.Trim = 'EX') // EX - Excluído Protheus,
//                    or (oLinkDadosZMF_Lista[0].situa.Trim = 'CO') // CO - Cancelado Operadora,
//                    or (oLinkDadosZMF_Lista[0].situa.Trim = 'NE') // NE - Negado operadora
//                    or (oLinkDadosZMF_Lista[0].situa.Trim = 'ER') // NE - Negado operadora
//                then
//                begin
////                    cQuery := 'UPDATE ZMF010 SET D_E_L_E_T_ = ' + QuotedStr('*') + ', R_E_C_D_E_L_ = R_E_C_N_O_ ';
////                    cQuery := cQuery + ', ZMF_USERID = ' + QuotedStr(pUusarioLogado);
////                    cQuery := cQuery + ' WHERE ZMF_FILIAL = ' + QuotedStr(oLinkDadosZMF_Lista[0].filial.Trim);
////                    cQuery := cQuery + ' AND ZMF_ORCSIA = ' + QuotedStr(oLinkDadosZMF_Lista[0].orcamentoNumero.Trim);
////                    cQuery := cQuery + ' AND D_E_L_E_T_= ' + QuotedStr('');
////
////                    TDConexao.Executar(cQuery);
//                end
//                else
//                begin
//                    if AbreTelaDadosLink(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, oLinkDadosZMF_Lista[0], pRespPadrao) = False then
//                        Exit;
//
//                    Result := true;
//                    Exit;
//                end;
//            end;
//
//            // USA A API SIATDRest
//            if TFuncoes.PegaParametro('', 'LINK_USAAPISIATDREST', 'N') = 'S' then
//            begin
//                if TLinkPagSIATDRest_Dao.New.criar(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado) = False then
//                    Exit;
//            end
//            else if pSistema = linkPag_SoftwareExpress then
//            begin
//
//                if oLinkDadosZMF_Lista <> nil then
//                begin
//                    // RX - Link Gerado,
//                    // TX - Processando Workflow,
//                    // RW - Liberado Operadora,
//                    // RY - Liberado Faturamento,
//                    // EX - Excluído Protheus,
//                    // CO - Cancelado Operadora,
//                    // OK - Venda Faturada Protheus,
//                    // ER - Erro Sistema
//                    // NE - Negado operadora
//
//                    // Pode Criar um novo link
//                    if (oLinkDadosZMF_Lista[0].situa.Trim = 'EX') // EX - Excluído Protheus,
//                        or (oLinkDadosZMF_Lista[0].situa.Trim = 'CO') // CO - Cancelado Operadora,
//                        or (oLinkDadosZMF_Lista[0].situa.Trim = 'NE') // NE - Negado operadora
//                        or (oLinkDadosZMF_Lista[0].situa.Trim = 'ER') // NE - Negado operadora
//                    then
//                    begin
//                        cQuery := 'UPDATE ZMF010 SET D_E_L_E_T_ = ' + QuotedStr('*') + ', R_E_C_D_E_L_ = R_E_C_N_O_ ';
//                        cQuery := cQuery + ', ZMF_USERID = ' + QuotedStr(pUusarioLogado);
//                        cQuery := cQuery + ' WHERE ZMF_FILIAL = ' + QuotedStr(oLinkDadosZMF_Lista[0].filial.Trim);
//                        cQuery := cQuery + ' AND ZMF_ORCSIA = ' + QuotedStr(oLinkDadosZMF_Lista[0].orcamentoNumero.Trim);
//                        cQuery := cQuery + ' AND D_E_L_E_T_= ' + QuotedStr('');
//
//                        TDConexao.Executar(cQuery);
//                    end
//                    else
//                    begin
//                        if AbreTelaDadosLink(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, oLinkDadosZMF_Lista[0], pRespPadrao) = False then
//                            Exit;
//
//                        Result := true;
//                        Exit;
//                    end;
//                end;
//
//                // Criando o Link
//                iDao_SoftwareExpress := TDaoSoftwareExpress.New;
//                if iDao_SoftwareExpress.CriarLinkPagamento(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, pRespPadrao) = False then
//                    Exit;
//
//                try
//                    if oLinkDadosZMF_Lista <> nil then
//                    begin
//                        for i := 0 to High(oLinkDadosZMF_Lista) do
//                            FreeAndNil(oLinkDadosZMF_Lista[i]);
//
//                        oLinkDadosZMF_Lista := nil;
//                    end;
//                except
//                end;
//
//                // Pega os dados do linh atualizado
//                if TDaoLinkPag_DadosZMF.New.Get('', pOrcamentoFilial, pOrcamentoNumero, oLinkDadosZMF_Lista, eStatusResposta, pRespPadrao) = False then
//                    Exit;
//
//                ODaoOmniChat := TDaoOmniChat.New;
//
//                if ODaoOmniChat.EnviarWhatsApp(oLinkDadosZMF_Lista[0].celularDdi.Trim + oLinkDadosZMF_Lista[0].celularDdd.Trim + oLinkDadosZMF_Lista[0].celular.Trim //
//                    , oLinkDadosZMF_Lista[0].clienteNome //
//                    , oLinkDadosZMF_Lista[0].filial //
//                    , oLinkDadosZMF_Lista[0].orcamentoNumero //
//                    , oLinkDadosZMF_Lista[0].url //
//                    , pRespPadrao) = False then
//                begin
//                    LogWrite('Erro ao enviar WhatsApp para o cliente: ' + oLinkDadosZMF_Lista[0].celularDdi.Trim + ' ' + oLinkDadosZMF_Lista[0].celularDdd.Trim +
//                        oLinkDadosZMF_Lista[0].celular.Trim);
//                    Exit;
//                end;
//            end;
//
//            if AbreTelaDadosLink(pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado, nil, pRespPadrao) = False then
//                Exit;
//
//            Result := true;
//        except
//            on E: Exception do
//            begin
//                LogWrite('Erro ao criar link de pagamento: ' + TEnumeradorFuncoes.EnumToString<TLinkPagFornecedores>(pSistema) + '!');
//                LogWrite(E.Message);
//            end;
//        end;
//    finally
//        try
//            if oLinkDadosZMF_Lista <> nil then
//            begin
//                for i := 0 to High(oLinkDadosZMF_Lista) do
//                    FreeAndNil(oLinkDadosZMF_Lista[i]);
//                oLinkDadosZMF_Lista := nil;
//            end;
//        except
//        end;
//    end;
//end;

destructor TLinkPag_Rule.Destroy;
begin
    inherited;
end;

//function TLinkPag_Rule.LiberarOrcamentoParaFaturar(pUsuarioLogado: String; pLinkPag_DadosZMF: TLinkPag_DadosZMF): Boolean;
//var
//    cAutorizacao: String;
//    oAutorizacao: TJSONObject;
//    oDaoControleIntegracaoZ80TOTVS: TDaoControleIntegracaoZ80TOTVS;
//    iOrcDao: iDaoOrcamentoBackEnd;
//    cZ80_TOTVS: String;
//begin
//    Result := False;
//    oAutorizacao := nil;
//    oDaoControleIntegracaoZ80TOTVS := nil;
//    try
//        try
//
//            if pLinkPag_DadosZMF = nil then
//            begin
//                LogWrite('Sem informações para liberar o orçamento para faturar no caixa!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.filial.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Filial em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.orcamentoNumero.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Número do orçameto em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.formaPagamento.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Forma de pagamento em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.cartId.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Id do cartão em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.parcelas <= 0 then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Parcelas em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.acquirer_id.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Adquirente em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.authorizer_id.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Bandeira em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.host_usn.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('NSU em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.authorization_number.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Autorização em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.esitef_usn.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Documento em branco!!');
//                Exit;
//            end;
//
//            if pLinkPag_DadosZMF.authorizer_date.Trim.IsEmpty then
//            begin
//                LogWrite('Erro ao liberar o orçamento para faturar no caixa!');
//                LogWrite('Data de autorização em branco!!');
//                Exit;
//            end;
//
//            cAutorizacao := '{';
//            cAutorizacao := cAutorizacao + '"filial": "' + pLinkPag_DadosZMF.filial + '",';
//            cAutorizacao := cAutorizacao + '"numeroOrcamentoSIATD": "' + pLinkPag_DadosZMF.orcamentoNumero + '",';
//            cAutorizacao := cAutorizacao + '"pagamento":';
//            cAutorizacao := cAutorizacao + '[';
//            cAutorizacao := cAutorizacao + '{';
//            cAutorizacao := cAutorizacao + '"forma": "' + pLinkPag_DadosZMF.formaPagamento + '",'; // ZMF_FORMA
//            cAutorizacao := cAutorizacao + '"cartId": "' + pLinkPag_DadosZMF.cartId + '",'; // ZMF_CARTID
//            cAutorizacao := cAutorizacao + '"parcelas": "' + IntToStr(pLinkPag_DadosZMF.parcelas) + '",'; // ZMF_QTPAR
//            cAutorizacao := cAutorizacao + '"adquirente": "' + pLinkPag_DadosZMF.acquirer_id + '",'; // 00125   // ZMF_CODADQ
//            cAutorizacao := cAutorizacao + '"codbandeira": "' + pLinkPag_DadosZMF.authorizer_id + '",'; // VISA MASTER...  // ZMF_CODTRA
//            cAutorizacao := cAutorizacao + '"nsu": "' + pLinkPag_DadosZMF.host_usn + '",'; // ZMF_HOST
//            cAutorizacao := cAutorizacao + '"autorizacao": "' + pLinkPag_DadosZMF.authorization_number + '",'; // ZMF_NUMAUT
//            cAutorizacao := cAutorizacao + '"documento": "' + pLinkPag_DadosZMF.esitef_usn + '",'; // ZMF_ESITEF
//            cAutorizacao := cAutorizacao + '"data": "' + TFuncoes.DataFormatar(TFuncoes.TextoCopiar(pLinkPag_DadosZMF.authorizer_date, 1, 'T'), df_DataParaString) + '",';
//            cAutorizacao := cAutorizacao + '"hora": "' + TFuncoes.TextoCopiar(pLinkPag_DadosZMF.authorizer_date, 2, 'T') + '"';
//            cAutorizacao := cAutorizacao + '}';
//            cAutorizacao := cAutorizacao + ']';
//            cAutorizacao := cAutorizacao + '}';
//
//            oAutorizacao := TJSONObject.ParseJSONValue(cAutorizacao) as TJSONObject;
//
//            if oAutorizacao = nil then
//            begin
//                LogWrite('Erro ao liberar orçamento para faturar no caixa!');
//                Exit;
//            end;
//
//            cAutorizacao := oAutorizacao.Format();
//
//            oDaoControleIntegracaoZ80TOTVS := TDaoControleIntegracaoZ80TOTVS.Create;
//
//            // Pegando status Z80_TOTVS
//            if oDaoControleIntegracaoZ80TOTVS.PegaStatusTOTVS(pLinkPag_DadosZMF.filial.Trim, pLinkPag_DadosZMF.orcamentoNumero.Trim, pUsuarioLogado, cZ80_TOTVS, eStatusResposta, pRespPadrao) = False
//            then
//                Exit;
//
//            if cZ80_TOTVS.Trim <> 'CT' then
//            begin
//                if cZ80_TOTVS.Trim <> 'RY' then
//                begin
//                    LogWrite('Status da integração do Prothues/TOTVS não permitido para liberação!');
//                    LogWrite('Z80_TOTVS: ' + cZ80_TOTVS);
//                    Exit;
//                end;
//            end;
//
//            if cZ80_TOTVS.Trim = 'CT' then
//            begin
//                if oDaoControleIntegracaoZ80TOTVS.LiberaOrcamentoParaFaturar(pLinkPag_DadosZMF.filial, pLinkPag_DadosZMF.orcamentoNumero, pUsuarioLogado, cAutorizacao, pRespPadrao) = False then
//                    Exit;
//            end;
//
//            iOrcDao := TDaoOrcamentoBackEnd.New;
//            if not iOrcDao.OrcamentoAlterarStatus(pLinkPag_DadosZMF.filial, pLinkPag_DadosZMF.orcamentoNumero, pUsuarioLogado, pUsuarioLogado, 0, sobNaoFazerNada, '',
//                soCartaoTodimoLiberadoFaturarTOTVS, pRespPadrao) then
//            begin
//                LogWrite('Erro ao alterar Status do orçamento: ' + pLinkPag_DadosZMF.filial + ' ' + pLinkPag_DadosZMF.orcamentoNumero);
//                Exit;
//            end;
//
//            Result := true;
//        except
//            on E: Exception do
//            begin
//                LogWrite('TLinkPag_Rule.LiberarOrcamentoParaFaturar');
//                LogWrite('Erro ao Liberar orçamento para faturar no caixa!');
//                LogWrite(E.Message);
//            end;
//        end;
//    finally
//        try
//            if oAutorizacao <> nil then
//                FreeAndNil(oAutorizacao);
//        except
//            on E: Exception do
//        end;
//
//        try
//            if oDaoControleIntegracaoZ80TOTVS <> nil then
//                FreeAndNil(oDaoControleIntegracaoZ80TOTVS);
//        except
//            on E: Exception do
//        end;
//    end;
//end;

class function TLinkPag_Rule.New: iLinkPag_Rule;
begin
    Result := Self.Create;
end;

//function TLinkPag_Rule.WhatsAppReenviar(pSistema: TLinkPagFornecedores; pOrcamentoFilial, pOrcamentoNumero, pUusarioLogado: String): Boolean;
//var
//    iDao_SoftwareExpress: iDaoSoftwareExpress;
//    oLinkDadosZMF_Lista: TLinkPag_DadosZMF_Lista;
//    i: Integer;
//    ODaoOmniChat: iDaoOmniChat;
//    cQuery: string;
//    cds: TClientDataSet;
//    cClienteCodigo: string;
//    cClienteLoja: string;
//    cClienteNome: string;
//    cClienteCGC: string;
//    cClienteDDI: string;
//    cClienteDDD: string;
//    cClienteTEL: string;
//    cClienteCel: string;
//    cClienteEmail: string;
//    cCelularFull: string;
//    cMensagemPergunta: string;
//    nValorLinkPag: Currency;
//begin
//    Result := False;
//    iDao_SoftwareExpress := nil;
//    oLinkDadosZMF_Lista := nil;
//    cds := nil;
//    try
//        try
//            if pSistema = linkPag_SoftwareExpress then
//            begin
//                // Verifica se já existe um link
//                if TDaoLinkPag_DadosZMF.New.Get('', pOrcamentoFilial, pOrcamentoNumero, oLinkDadosZMF_Lista, eStatusResposta, pRespPadrao) = False then
//                    Exit;
//
//                if oLinkDadosZMF_Lista[0].situa.Trim <> 'RX' then
//                begin
//                    LogWrite('Link de pagamento em uso, Status: ' + oLinkDadosZMF_Lista[0].status.Trim);
//                    Exit;
//                end;
//
//                if pOrcamentoFilial.Trim.IsEmpty then
//                begin
//                    LogWrite('Erro ao Reenviar WhatsApp: Filial do orçamento branco!');
//                    Exit;
//                end;
//
//                if pOrcamentoNumero.Trim.IsEmpty then
//                begin
//                    LogWrite('Erro ao Reenviar WhatsApp: Número do orçamento branco!');
//                    Exit;
//                end;
//
//                // Pega os dados do orçameto para gerar o link
//                cQuery := 'SELECT SZ3.Z3_CLIENTE';
//                cQuery := cQuery + ', SZ3.Z3_LOJA';
//                cQuery := cQuery + ', (isnull(sum(SZ9.Z9_VALOR), 0) * 100) AS Z9_VALOR';
//                cQuery := cQuery + ', (isnull(sum(SZ9.Z9_VALOR), 0)) AS nZ9_VALOR';
//                cQuery := cQuery + ', SZ9.Z9_FORMA';
//                cQuery := cQuery + ', SZ9.Z9_CARTID';
//                cQuery := cQuery + ', COUNT(SZ9.Z9_FORMA) AS PARCELAS';
//                cQuery := cQuery + ' FROM ' + TFuncoes.PegaTabela('SZ3') + ' AS SZ3 WITH(NOLOCK)';
//                cQuery := cQuery + ' INNER JOIN ' + TFuncoes.PegaTabela('SZ9') + ' SZ9 WITH(NOLOCK)';
//                cQuery := cQuery + ' ON SZ9.Z9_FILIAL = SZ3.Z3_FILIAL';
//                cQuery := cQuery + ' AND SZ9.Z9_NUM = SZ3.Z3_NUM';
//                cQuery := cQuery + ' AND SZ9.Z9_FORMA IN (' + TFuncoes.PegaFormasPagamentoComRestricao(true) + ')';
//                cQuery := cQuery + ' AND SZ9.D_E_L_E_T_ = SZ3.D_E_L_E_T_';
//                cQuery := cQuery + ' WHERE SZ3.Z3_FILIAL = ' + QuotedStr(pOrcamentoFilial);
//                cQuery := cQuery + ' AND SZ3.Z3_NUM = ' + QuotedStr(pOrcamentoNumero);
//                cQuery := cQuery + ' AND SZ3.D_E_L_E_T_ = ' + QuotedStr('');
//                cQuery := cQuery + ' GROUP BY SZ3.Z3_CLIENTE , SZ3.Z3_LOJA, SZ3.Z3_ORCLIB, SZ9.Z9_FORMA, SZ9.Z9_CARTID';
//
//                cds := TDConexao.Consultar(cQuery);
//
//                if cds = nil then
//                begin
//                    LogWrite('Erro ao Reenviar WhatsApp: Orçamento sem permissão para gerar link de pagamento!');
//                    Exit;
//                end;
//
//                // Valida se o orçamento existe se tem a condição para link
//                if (cds.RecordCount <= 0) or (cds.FieldByName('Z9_VALOR').AsCurrency <= 0) then
//                begin
//                    LogWrite('Erro ao Reenviar WhatsApp: Orçamento sem permissão para gerar link de pagamento!');
//                    Exit;
//                end;
//
//                cClienteCodigo := cds.FieldByName('Z3_CLIENTE').AsString.Trim;
//                cClienteLoja := cds.FieldByName('Z3_LOJA').AsString.Trim;
//                nValorLinkPag := cds.FieldByName('nZ9_VALOR').AsCurrency;
//
//                try
//                    if cds <> nil then
//                        FreeAndNil(cds);
//                except
//                    cds := nil;
//                end;
//
//                // Pega os dados do cadastro de cliente
//                cds := TDPesquisa.ClienteDadosSA1(cClienteCodigo, cClienteLoja, '', '', nil, '', true, False);
//
//                if cds = nil then
//                begin
//                    LogWrite('Erro ao Reenviar WhatsApp: Cadastro do cliente não encontrado' + TFuncoes.EnterSimples + 'Código: ' + cClienteCodigo + ' Loja: ' + cClienteLoja);
//                    Exit;
//                end;
//
//                if (cds.RecordCount <= 0) or (cds.FieldByName('A1_COD').AsString.Trim.IsEmpty) then
//                begin
//                    LogWrite('Erro ao Reenviar WhatsApp: Cadastro do cliente não encontrado' + TFuncoes.EnterSimples + 'Código: ' + cClienteCodigo + ' Loja: ' + cClienteLoja);
//                    Exit;
//                end;
//
//                cClienteNome := cds.FieldByName('A1_NOME').AsString.Trim;
//                cClienteCGC := cds.FieldByName('A1_CGC').AsString.Trim;
//                cClienteDDI := RightStr(cds.FieldByName('A1_DDI').AsString.Trim, 2);
//                cClienteDDD := cds.FieldByName('A1_DDD').AsString.Trim;
//                cClienteTEL := cds.FieldByName('A1_TEL').AsString.Trim;
//                cClienteCel := cds.FieldByName('A1_CELULAR').AsString.Trim;
//                cClienteEmail := cds.FieldByName('A1_EMAIL').AsString.Trim;
//
//                if cClienteCel.Trim.IsEmpty then
//                    cClienteCel := cClienteTEL;
//
//                if cClienteDDI.Trim.IsEmpty then
//                    cClienteDDI := '55';
//
//                cCelularFull := cClienteDDI + cClienteDDD.Trim + cClienteCel.Trim;
//
//                if (cClienteCel.Trim.IsEmpty) or (cClienteCel.Trim.Length <> 9) or (cCelularFull.Trim.Length <> 13) then
//                begin
//                    LogWrite('Erro ao Reenviar WhatsApp: Celular inválido (' + cCelularFull + '), corrija o cadastro do cliente');
//                    LogWrite('Número do celular de ser composto por: DDi (55 Brasil) + DDD (Cód.Area 65 MT) + Número do Celular (9 dígitos)');
//                    LogWrite('Exemplo 5565999994444');
//                    Exit;
//                end;
//
//                cMensagemPergunta := 'Confirma gerar o link de pagamento?';
//                cMensagemPergunta := cMensagemPergunta + TFuncoes.Enter + 'Filial:    ' + pOrcamentoFilial;
//                cMensagemPergunta := cMensagemPergunta + TFuncoes.Enter(1) + 'Orçamento: ' + pOrcamentoNumero;
//                cMensagemPergunta := cMensagemPergunta + TFuncoes.Enter(1) + 'Cliente:   ' + cClienteNome;
//                cMensagemPergunta := cMensagemPergunta + TFuncoes.Enter(1) + 'CPF/CGC:   ' + cClienteCGC;
//                cMensagemPergunta := cMensagemPergunta + TFuncoes.Enter(1) + 'DDi:       ' + cClienteDDI;
//                cMensagemPergunta := cMensagemPergunta + TFuncoes.Enter(1) + 'DDd:       ' + cClienteDDD;
//                cMensagemPergunta := cMensagemPergunta + TFuncoes.Enter(1) + 'Celuar:    ' + cClienteCel;
//                cMensagemPergunta := cMensagemPergunta + TFuncoes.Enter(1) + 'Valor:     ' + TFuncoes.FormataNumeros(nValorLinkPag, 2);
//
//                if TFuncoes.MensagemPergunta(cMensagemPergunta) = False then
//                begin
//                    LogWrite('Usuário não confirmou gerar o link');
//                    Exit;
//                end;
//
//                // Caso houve alteração do cadastro
//                if (oLinkDadosZMF_Lista[0].clienteNome.Trim <> cClienteNome.Trim) or (oLinkDadosZMF_Lista[0].clienteEmail.Trim <> cClienteEmail.Trim) or
//                    (oLinkDadosZMF_Lista[0].celularDdi.Trim <> cClienteDDI.Trim) or (oLinkDadosZMF_Lista[0].celularDdd.Trim <> cClienteDDD.Trim) or
//                    (oLinkDadosZMF_Lista[0].celular.Trim <> cClienteCel.Trim) then
//                begin
//                    oLinkDadosZMF_Lista[0].clienteNome := cClienteNome;
//                    oLinkDadosZMF_Lista[0].clienteEmail := cClienteEmail;
//                    oLinkDadosZMF_Lista[0].celularDdi := cClienteDDI;
//                    oLinkDadosZMF_Lista[0].celularDdd := cClienteDDD;
//                    oLinkDadosZMF_Lista[0].celular := cClienteCel;
//                    oLinkDadosZMF_Lista[0].userId := pUusarioLogado;
//
//                    if TDaoLinkPag_DadosZMF.New.Put(oLinkDadosZMF_Lista, nil, eStatusResposta, pRespPadrao) = False then
//                        Exit;
//                end;
//
//                ODaoOmniChat := TDaoOmniChat.New;
//
//                if ODaoOmniChat.EnviarWhatsApp(oLinkDadosZMF_Lista[0].celularDdi.Trim + oLinkDadosZMF_Lista[0].celularDdd.Trim + oLinkDadosZMF_Lista[0].celular.Trim //
//                    , oLinkDadosZMF_Lista[0].clienteNome //
//                    , oLinkDadosZMF_Lista[0].filial //
//                    , oLinkDadosZMF_Lista[0].orcamentoNumero //
//                    , oLinkDadosZMF_Lista[0].url //
//                    , pRespPadrao) = False then
//                begin
//                    LogWrite('Erro ao enviar WhatsApp para o cliente: ' + oLinkDadosZMF_Lista[0].celularDdi.Trim + ' ' + oLinkDadosZMF_Lista[0].celularDdd.Trim +
//                        oLinkDadosZMF_Lista[0].celular.Trim);
//                    Exit;
//                end;
//            end;
//
//            Result := true;
//        except
//            on E: Exception do
//            begin
//                LogWrite('Erro ao Reenviar WhatsApp!');
//                LogWrite(E.Message);
//            end;
//        end;
//    finally
//        try
//            if oLinkDadosZMF_Lista <> nil then
//            begin
//                for i := 0 to High(oLinkDadosZMF_Lista) do
//                    FreeAndNil(oLinkDadosZMF_Lista[i]);
//                oLinkDadosZMF_Lista := nil;
//            end;
//        except
//        end;
//
//        try
//            if cds <> nil then
//                FreeAndNil(cds);
//        except
//        end;
//    end;
//end;

end.
