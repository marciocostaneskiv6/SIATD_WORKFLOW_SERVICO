unit Workflow.Rule;

interface

uses System.Generics.Collections,
    Winapi.Windows,
    System.SysUtils,
    Entity.Workflow.Tarefas,
    Data.DB;

type
    iWorkflow_Rule = interface
        ['{A30F22DE-460F-4673-96E0-8F5C9E049B7D}']
        procedure ExecutarWorkflow();
        function SemafaroReiniciar(): Boolean;
    end;

    TWorkflow_Rule = class(TInterfacedObject, iWorkflow_Rule)
        private
            function SemafaroPodeExecutar(var poTarefaLista: TObjectList<TWorkflowTarefa>): Boolean;

            procedure ExecutaEnvioEmail();
            procedure ExecutaIntegracaoTotvs(pDataBase: String);
            procedure ExecutaLinkPagamento();
            procedure ExecutaProximoDia(pDataBase: String);

            // Rotinas para rodar no proximo dia
            function SIATDWF_Proximo_Dia(): Boolean;
            function SIATDWFExisteTarefa(pFilial, pTarefa: String): Boolean;
            function SIATDWFInsereTarefa(pFilial, pTarefa, pDescTarefa, pData, pHoraInicio, pHoraFim, pPeriodo, pVerificacao: String): Boolean;
            function SIATDWFPegaData(pFilial, pTarefa: String; pPegaDataReal: Boolean = False): String;
            function SIATDWFAlteraData(pFilial, pTarefa, pData: String): Boolean;
            function SIATDWF_Proximo_Dia_Atualiza_Data(pDataBase: String): Boolean;

            // Integracao com o Totvs/Protheus Cadastros
            procedure Integracao_TOTVS_Cadastros;
            function Integracao_TOTVS_Cliente_SA1_ZM1(Recnos: String): Boolean;
            function Integracao_TOTVS_Produto_SB1_ZM0(Recnos: String): Boolean;
            function Integracao_TOTVS_Cliente_Atividade_SZE_ZM2(Recnos: String): Boolean;
            function Integracao_TOTVS_Funcionario_SRA_ZM3(Recnos: String): Boolean;
            function Integracao_TOTVS_Vendedor_SA3_ZM4(Recnos: String): Boolean;
            function Integracao_TOTVS_Produto_GrupoTributacao_ZLJ_ZM6(Recnos: String): Boolean;
            function Integracao_TOTVS_Produto_RegraComissaoAplicadaItem_Z87_ZM7(Recnos, pTipoManutencao: String): Boolean;
            function Integracao_Atualizar_Registros_Alterados(pRecno: String): Boolean;

            procedure Integracao_TOTVS_Orcamentos_Faturados_Do_Dia(pDataBase: String);
            function Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(pRecno, pFilial, pOrcSIATD: String): Boolean;
            function Integracao_TOTVS_Orcamentos_Faturados_Dia_Anterior(pDataBase: String): Boolean;

            // Link de Pagamento
            procedure LinkPag_ConsultarTransacao;

            //
            procedure ValidarUsuarioDemitido;
            procedure BloquearUsuario(pEmpresaCodigo, pUserId, pNome, pMatricula: String);
        public
            constructor Create;
            destructor Destroy; override;

            class function New: iWorkflow_Rule;

            procedure ExecutarWorkflow();
            function SemafaroReiniciar(): Boolean;
    end;

implementation

uses
    uCore,
    clsFuncoes,
    Model.DaoGeneric,
    dmSistema,
    Dao.Workflow,
    Entity.Email.FilaEnvio,
    Dao.Email.FilaEnvio,
    Lib.Email,
    clsEnumeradores,
    Entity.IntegracaoTOTVS_ZM8,
    Dao.TOTVS.Xml,
    Entity.ClienteTOTVS_SA1_Xml,
    Entity.ClienteSIATD_ZM1,
    Dao.Cliente_ZM1,
    SimpleRTTI,
    uServico,
    Entity.ProdutoTOTVS_SB1_Xml,
    Entity.ProdutoSIATD_ZM0,
    Dao.Produto_ZM0,
    Entity.ClienteAtividadeSIATD_ZM2,
    Entity.ClienteAtividadeTOTVS_SZE_Xml,
    Dao.Cliente_Atividade_ZM2,
    Dao.Funcionario_ZM3,
    Entity.FuncionarioSIATD_ZM3,
    Entity.FuncionarioTOTVS_SRA_Xml,
    Dao.Vendedor_ZM4,
    Entity.VendedorSIATD_ZM4,
    Entity.VendedorTOTVS_SA3_Xml,
    Dao.Produto_GrupoTributacao_ZM6,
    Dao.Produto_RegraComissaoAplicada_ZM7,
    Entity.ProdutoComissaoAplicadaTOTVS_Z87_Xml,
    Entity.ProdutoGrupoTributacaoSIATD_ZM6,
    Entity.ProdutoGrupoTributacaoTOTVS_ZLJ_Xml,
    Entity.ProdutoRegraComissaoAplicadaSIATD_ZM7,
    Dao.EmpresaFilial_SIATDEMPRESA, Entity.EmpresaFilial_SIATD,
    Dao.Orcamento_ControleIntegracao_TOTVS_Z80, Dao.OrcamentoCabecalho_SIATD_SZ3,
    Entity.OrcamentoControleIntegracao_TOTVS_Z80,
    Entity.OrcamentoCabecalho_SIATD_SZ3, Dao.LinkPagDados_SIATD_ZMF,
    Entity.LinkPagDados_SIATD_ZMF, LinkPag.Rule, UsuarioAfastamente_TOTVS_Dao,
    UsuarioAfastamente_TOTVS_Entity, Lib.uEmailOffice365, IdMessage, IdGlobal, IdText;

{ TWorkflow_Rule }

procedure TWorkflow_Rule.BloquearUsuario(pEmpresaCodigo, pUserId, pNome, pMatricula: String);
var
    cQuery: string;
begin
    cQuery := 'UPDATE SIATD10USER SET BLOQUEADO = ''S'', IDWINDOWS = ' + QuotedStr(dmSistemas.UsuarioLogado);
    cQuery := cQuery + ' WHERE EMPRESA = ' + QuotedStr(pEmpresaCodigo.trim);
    cQuery := cQuery + ' AND USERID = ' + QuotedStr(pUserId.trim);
    cQuery := cQuery + ' AND D_E_L_E_T_ = ' + QuotedStr('');

    TDAOGenericSimple.New.Update(cQuery);

    cQuery := 'UPDATE Z93' + TFuncoes.EmpresaCodigo + '0 SET D_E_L_E_T_ = ''*'', Z93_MAILPT = ' + QuotedStr(dmSistemas.UsuarioLogado);
    cQuery := cQuery + ' WHERE Z93_USERID = ' + QuotedStr(pUserId.trim);
    cQuery := cQuery + ' AND D_E_L_E_T_ = ' + QuotedStr('');

    TDAOGenericSimple.New.Update(cQuery);
    LogWrite('    USUARIO: ' + pUserId.trim + '-' + pNome.trim + '-' + pMatricula.trim);
end;

constructor TWorkflow_Rule.Create;
begin

end;

destructor TWorkflow_Rule.Destroy;
begin

    inherited;
end;

procedure TWorkflow_Rule.ExecutaEnvioEmail;
var
    oLista: TObjectList<TEmailFilaEnvioZA2>;
    oCampos: TList<string>;
    Email: TEmailOffice365;
    Msg: TIdMessage;
    HtmlPart: TIdText;
begin
    oLista := nil;
    oCampos := nil;
    try
        try
            if dmSistemas.FConfig.Workflow_EmailExecutar then
            begin
                if FormatDateTime('HH:MM:SS', (dmSistemas.FConfig.Workflow_EmailHoraUltimaExecucao - Time)) >= FormatDateTime('HH:MM:SS', dmSistemas.FConfig.Workflow_EmailIntervalo) then
                begin
                    LogWrite(Self.ClassName + '.ExecutaEnvioEmail - Inicio');

                    if TDaoEmailFilaEnvioZA2.New.Get('', 'P', '', oLista) then
                    begin
                        if oLista <> nil then
                        begin
                            for var i := 0 to oLista.Count - 1 do
                            begin
                                if SIATDWF.FStoped then
                                    Break;
                                try
                                    try
                                        Msg := TIdMessage.Create(nil);

                                        Msg.Clear;

                                        Msg.From.Address := 'mail.workflow@todimo.com.br';
                                        Msg.Recipients.EmailAddresses := oLista.Items[i].ZA2_EMAIL;
                                        Msg.Subject :=  oLista.Items[i].ZA2_ASSUNT;
                                        Msg.Body.Text := '';
                                        Msg.CharSet := 'UTF-8';

                                        Email := TEmailOffice365.Create('mail.workflow@todimo.com.br', '#WF.t0d1m0@');

                                        HtmlPart := TIdText.Create(Msg.MessageParts);
                                        HtmlPart.ContentType := 'text/html; charset=UTF-8';
                                        HtmlPart.Body.Text :=oLista.Items[i].ZA2_CORPO;

                                        Email.Send(Msg);

                                        // if TEmail.New.EmailEnviar(oLista.Items[i].ZA2_EMAIL, //
                                        // oLista.Items[i].ZA2_CC, //
                                        // oLista.Items[i].ZA2_ASSUNT, // Assunto
                                        // oLista.Items[i].ZA2_CORPO, //
                                        // 0) then
                                        begin
                                            oLista.Items[i].ZA2_STATUS := 'E';

                                            oCampos := TList<string>.Create;

                                            oCampos.Add('ZA2_EMAIL');
                                            oCampos.Add('ZA2_CC');
                                            oCampos.Add('ZA2_ASSUNT');
                                            oCampos.Add('ZA2_CORPO');
                                            oCampos.Add('ZA2_TOKEN');
                                            oCampos.Add('ZA2_ORC');
                                            oCampos.Add('ZA2_FILIAL');
                                            oCampos.Add('D_E_L_E_T_');

                                            TDaoEmailFilaEnvioZA2.New.Put(oLista.Items[i], oCampos);

                                            try
                                                if oCampos <> nil then
                                                    FreeAndNil(oCampos);
                                            except
                                            end;
                                        end;

                                    except on E: Exception do
                                        begin
                                            LogWrite('ERRO AO enviar e-mail');
                                            LogWrite(E.Message);
                                        end;
                                    end;
                                finally
                                    Email.Free;
                                    HtmlPart.Free;
                                    Msg.Free;
                                end;
                            end;
                        end;
                    end;

                    Sleep(1000);

                    dmSistemas.FConfig.Workflow_EmailHoraUltimaExecucao := Time;
                    LogWrite(Self.ClassName + '.ExecutaEnvioEmail - Fim');
                end;
            end;
        except
            on E: Exception do
            begin
                LogWrite(Self.ClassName + '.ExecutaEnvioEmail: Erro');
                LogWrite(E.Message);
            end;
        end;
    finally
        try
            if oLista <> nil then
            begin
                FreeAndNil(oLista);
            end;
        except
        end;

        try
            if oCampos <> nil then
                FreeAndNil(oCampos);
        except
        end;
    end;
end;

procedure TWorkflow_Rule.ExecutaIntegracaoTotvs(pDataBase: String);
begin
    try
        try
            if dmSistemas.FConfig.Workflow_IntegracaoTotvsExecutar then
            begin
                // Intetegracoes do dia
                if FormatDateTime('HH:MM:SS', (dmSistemas.FConfig.Workflow_IntegracaoTotvsHoraUltimaExecucao - Time)) >= FormatDateTime('HH:MM:SS', dmSistemas.FConfig.Workflow_IntegracaoTotvsIntervalo)
                then
                begin
                    LogWrite(Self.ClassName + '.ExecutaIntegracaoTotvs - Inicio');

                    Self.Integracao_TOTVS_Cadastros();
                    Sleep(1000);

                    Self.Integracao_TOTVS_Orcamentos_Faturados_Do_Dia(pDataBase);
                    Sleep(1000);

                    dmSistemas.FConfig.Workflow_IntegracaoTotvsHoraUltimaExecucao := Time;
                    LogWrite(Self.ClassName + '.ExecutaIntegracaoTotvs - Fim');
                end;

            end;
        except
            on E: Exception do
            begin
                LogWrite(Self.ClassName + '.ExecutaIntegracaoTotvs: Erro');
                LogWrite(E.Message);
            end;
        end;
    finally

    end;
end;

procedure TWorkflow_Rule.ExecutaLinkPagamento;
begin
    try
        try
            if dmSistemas.FConfig.Workflow_LinkPagamentoExecutar then
            begin
                if FormatDateTime('HH:MM:SS', (dmSistemas.FConfig.Worklfow_LinkPagamentoHoraUltimaExecucao - Time)) >= FormatDateTime('HH:MM:SS', dmSistemas.FConfig.Workflow_LinkPagamentoIntervalo)
                then
                begin
                    LogWrite(Self.ClassName + '.ExecutaLinkPagamento - Inicio');
                    LinkPag_ConsultarTransacao;
                    Sleep(1000);

                    dmSistemas.FConfig.Worklfow_LinkPagamentoHoraUltimaExecucao := Time;
                    LogWrite(Self.ClassName + '.ExecutaLinkPagamento - Fim');
                end;
            end;
        except
            on E: Exception do
            begin
                LogWrite(Self.ClassName + '.ExecutaLinkPagamento: Erro');
                LogWrite(E.Message);
            end;
        end;
    finally

    end;
end;

procedure TWorkflow_Rule.ExecutaProximoDia(pDataBase: String);
begin
    try
        try
            if dmSistemas.FConfig.Workflow_RotinasDiasSeguinte then
            begin
                if SIATDWF_Proximo_Dia() then
                begin
                    LogWrite(Self.ClassName + '.ExecutaProximoDia - Inicio');

                    if Integracao_TOTVS_Orcamentos_Faturados_Dia_Anterior(pDataBase) then
                    begin
                        SIATDWF_Proximo_Dia_Atualiza_Data(pDataBase);
                    end;

                    // ValidarUsuarioDemitido;

                    Sleep(1000);
                    LogWrite(Self.ClassName + '.ExecutaProximoDia - Fim');
                end;
            end;
        except
            on E: Exception do
            begin
                LogWrite(Self.ClassName + '.ExecutaProximoDia: Erro');
                LogWrite(E.Message);
            end;
        end;
    finally

    end;
end;

procedure TWorkflow_Rule.ExecutarWorkflow;
var
    oTarefaLista: TObjectList<TWorkflowTarefa>;
    cDataBase, cDataAntes: String;
begin
    oTarefaLista := nil;
    try
        try
            if Self.SemafaroPodeExecutar(oTarefaLista) then
            begin
                cDataBase := TFuncoes.DataAtual(True);

                try
                    if cDataBase <> dmSistemas.FConfig.LogDataArquivoAtual then
                    begin
                        cDataAntes := dmSistemas.FConfig.LogDataArquivoAtual;
                        dmSistemas.FConfig.LogDataArquivoAtual := cDataBase;
                        // dmSistemas.oLog.DeletarArquivoLog;
                        if cDataAntes <> '' then
                        begin
                            RenomearArquivo;
                            LogManterUltimosLogs;
                        end;
                    end;
                except
                end;

                LogWrite('INICIO DOS PROCESSOS');

                Self.ExecutaEnvioEmail();
                Self.ExecutaIntegracaoTotvs(cDataBase);
                Self.ExecutaLinkPagamento();
                Self.ExecutaProximoDia(cDataBase);

                Sleep(2000);

                oTarefaLista.Items[0].VERIFICACAO := 'FINALIZADO';

                LogWrite(Self.ClassName + ' Liberando semafaro');

                if TDaoWorkflow.New.PutTarefa(oTarefaLista.Items[0], nil) then
                begin
                    LogWrite('Semafaro alterado para = ' + oTarefaLista.Items[0].VERIFICACAO);
                end;
                LogWrite('FIM DOS PROCESSOS');
                LogWrite(' ');
            end;
        except
            on E: Exception do
            begin
                LogWrite(E.Message);
            end;
        end;
    finally
        try
            if oTarefaLista <> nil then
            begin
                FreeAndNil(oTarefaLista);
            end;
        except
        end;
    end;
end;

function TWorkflow_Rule.Integracao_Atualizar_Registros_Alterados(pRecno: String): Boolean;
var
    oZM8: TIntegracaoTOTVS_ZM8;
    oListUpdate: TList<String>;
begin
    Result := False;
    oZM8 := nil;
    oListUpdate := nil;
    try
        try
            oZM8 := TIntegracaoTOTVS_ZM8.Create;

            oZM8.ZM8_SITUA := 'OK';
            oZM8.R_E_C_N_O_ := StrToIntDef(pRecno, 0);

            oListUpdate := TList<string>.Create;

            oListUpdate.Add('ZM8_SITUA');

            if TDaoTotvsXml.New.Alterar(oZM8, oListUpdate) = False then
            begin
                Exit;
            end;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Integracao_Atualizar_Registros_Alterados - ERRO');
                LogWrite(E.Message);

                try
                    if oZM8 <> nil then
                        LogWrite(TSimpleRTTI<TIntegracaoTOTVS_ZM8>.New(oZM8).EntityToString(oZM8));
                except
                    on E: Exception do
                end;

                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oZM8 <> nil then
                FreeAndNil(oZM8);
        except
        end;

        try
            if oListUpdate <> nil then
                FreeAndNil(oListUpdate);
        except
        end;
    end;
end;

procedure TWorkflow_Rule.Integracao_TOTVS_Cadastros;
var
    cRecno, cTipoManutencao: string;
    oZM8: TObjectList<TIntegracaoTOTVS_ZM8>;
begin
    oZM8 := nil;
    try
        try
            LogWrite('INICIA INTEGRACAO CADASTROS COM O TOTVS');

            // TDPesquisa.Integracao_Consultar_Registros_Alterados(cds);
            if TDaoTotvsXml.New.Consultar_Registros_Alterados(oZM8) then
            begin
                if oZM8 <> nil then
                begin
                    if oZM8.Count > 0 then
                    begin
                        for var i := 0 to oZM8.Count - 1 do
                        begin
                            cRecno := oZM8.Items[i].ZM8_RECNO.ToString;
                            cTipoManutencao := oZM8.Items[i].ZM8_TIPO;

                            if SIATDWF.FStoped then
                                Break;

                            if cTipoManutencao = 'D' then
                            begin
                                // delete from no banco
                            end
                            else
                            begin
                                if trim(oZM8.Items[i].ZM8_TABELA) = 'SA1' then
                                begin
                                    if Integracao_TOTVS_Cliente_SA1_ZM1(cRecno) then
                                    begin
                                        Integracao_Atualizar_Registros_Alterados(oZM8.Items[i].R_E_C_N_O_.ToString);
                                    end;
                                end;

                                if trim(oZM8.Items[i].ZM8_TABELA) = 'SB1' then
                                begin
                                    if Integracao_TOTVS_Produto_SB1_ZM0(cRecno) then
                                    begin
                                        Integracao_Atualizar_Registros_Alterados(oZM8.Items[i].R_E_C_N_O_.ToString);
                                    end;
                                end;

                                if trim(oZM8.Items[i].ZM8_TABELA) = 'SZE' then
                                begin
                                    if Integracao_TOTVS_Cliente_Atividade_SZE_ZM2(cRecno) then
                                    begin
                                        Integracao_Atualizar_Registros_Alterados(oZM8.Items[i].R_E_C_N_O_.ToString);
                                    end;
                                end;

                                if trim(oZM8.Items[i].ZM8_TABELA) = 'SRA' then
                                begin
                                    if Integracao_TOTVS_Funcionario_SRA_ZM3(cRecno) then
                                    begin
                                        Integracao_Atualizar_Registros_Alterados(oZM8.Items[i].R_E_C_N_O_.ToString);
                                    end;
                                end;

                                if trim(oZM8.Items[i].ZM8_TABELA) = 'SA3' then
                                begin
                                    if Integracao_TOTVS_Vendedor_SA3_ZM4(cRecno) then
                                    begin
                                        Integracao_Atualizar_Registros_Alterados(oZM8.Items[i].R_E_C_N_O_.ToString);
                                    end;
                                end;

                                if trim(oZM8.Items[i].ZM8_TABELA) = 'ZLJ' then
                                begin
                                    if Integracao_TOTVS_Produto_GrupoTributacao_ZLJ_ZM6(cRecno) then
                                    begin
                                        Integracao_Atualizar_Registros_Alterados(oZM8.Items[i].R_E_C_N_O_.ToString);
                                    end;
                                end;

                                if trim(oZM8.Items[i].ZM8_TABELA) = 'Z87' then
                                begin
                                    if Integracao_TOTVS_Produto_RegraComissaoAplicadaItem_Z87_ZM7(cRecno, cTipoManutencao) then
                                    begin
                                        Integracao_Atualizar_Registros_Alterados(oZM8.Items[i].R_E_C_N_O_.ToString);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('ERRO INTEGRACAO TOTVS');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        LogWrite('FIM INTEGRACAO CADASTROS COM O TOTVS');
        try
            if oZM8 <> nil then
            begin
                FreeAndNil(oZM8);
            end;
        except
        end;
    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Cliente_Atividade_SZE_ZM2(Recnos: String): Boolean;
var
    cValorRecno: String;
    lAchou: Boolean;
    oObj: TObjectList<TClienteAtividade_TOTVS_SZE_Xml>;
    oObjLista: TObjectList<TClienteAtividade_ZM2>;
    iId: Integer;
begin
    Result := False;
    oObj := nil;
    oObjLista := nil;
    try
        try
            if TDaoTotvsXml.New.Consultar_CLiente_Atividade_SZE(oObj, '', '', Recnos, False) then
            begin
                if oObj <> nil then
                begin
                    if oObj.Count > 0 then
                    begin
                        for var i := 0 to oObj.Count - 1 do
                        begin
                            if trim(oObj.Items[i].ZE_CODIGO) = '' then
                            begin
                                Continue;
                            end;

                            lAchou := False;
                            cValorRecno := '';

                            try
                                if oObjLista <> nil then
                                begin
                                    FreeAndNil(oObjLista);
                                end;
                            except
                            end;

                            if TDaoCliente_Atividade_ZM2.New.Get(oObjLista, oObj.Items[i].ZE_FILIAL, oObj.Items[i].ZE_CODIGO, '', False) then
                            begin
                                if oObjLista <> nil then
                                begin
                                    if oObjLista.Count > 0 then
                                    begin
                                        if oObjLista.Items[0].ZM2_COD.trim <> '' then
                                            lAchou := True;
                                        // cValorRecno := cdsZM1.FieldByName(Tabela.CampoRecno).AsString;
                                    end
                                    else
                                        oObjLista.Items[0] := TClienteAtividade_ZM2.Create;
                                end
                                else
                                begin
                                    oObjLista := TObjectList<TClienteAtividade_ZM2>.Create;
                                    oObjLista.Clear;
                                    oObjLista.Add(TClienteAtividade_ZM2.Create);
                                end;
                            end;

                            oObjLista.Items[0].ZM2_FILIAL := oObj.Items[i].ZE_FILIAL;
                            oObjLista.Items[0].ZM2_COD := oObj.Items[i].ZE_CODIGO;
                            oObjLista.Items[0].ZM2_ATIVID := oObj.Items[i].ZE_ATIVIDA;
                            oObjLista.Items[0].D_E_L_E_T_ := oObj.Items[i].D_E_L_E_T_;

                            if lAchou then
                            begin
                                Result := TDaoCliente_Atividade_ZM2.New.Put(oObjLista.Items[0]);
                            end
                            else
                            begin
                                Result := TDaoCliente_Atividade_ZM2.New.Post(oObjLista.Items[0], iId);
                            end;
                            Result := True;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Integracao_TOTVS_Cliente_Atividade_SZE_ZM2');
                LogWrite('Error ao integrar cadastro de atividade SZE - ZM2');
                LogWrite('Recno SZE: ' + Recnos);
                LogWrite(E.Message);
                try
                    if oObjLista <> nil then
                    begin
                        if oObjLista.Items[0] <> nil then
                        begin
                            LogWrite(TSimpleRTTI<TClienteAtividade_ZM2>.New(oObjLista.Items[0]).EntityToString(oObjLista.Items[0]));
                        end;
                    end;
                except
                    on E: Exception do
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oObj <> nil then
            begin
                FreeAndNil(oObj);
            end;
        except
        end;

        try
            if oObjLista <> nil then
            begin
                FreeAndNil(oObjLista);
            end;
        except
        end;
    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Cliente_SA1_ZM1(Recnos: String): Boolean;
var
    cValorRecno: String;
    lAchou: Boolean;
    oSA1: TObjectList<TClienteTOTVS_SA1_Xml>;
    oZM1Lista: TObjectList<TCliente_ZM1>;
    iId: Integer;
begin
    Result := False;
    oSA1 := nil;
    oZM1Lista := nil;
    try
        try
            if TDaoTotvsXml.New.Consultar_CLiente_SA1(oSA1, '', '', '', '', Recnos, False, False) then
            begin
                if oSA1 <> nil then
                begin
                    if oSA1.Count > 0 then
                    begin
                        for var i := 0 to oSA1.Count - 1 do
                        begin
                            if trim(oSA1.Items[i].A1_COD) = '' then
                            begin
                                Continue;
                            end;

                            lAchou := False;
                            cValorRecno := '';

                            try
                                if oZM1Lista <> nil then
                                begin
                                    FreeAndNil(oZM1Lista);
                                end;
                            except
                            end;

                            if TDaoCliente_ZM1.New.Get(oZM1Lista, oSA1.Items[i].A1_FILIAL, oSA1.Items[i].A1_COD, oSA1.Items[i].A1_LOJA, '', False) then
                            begin
                                if oZM1Lista <> nil then
                                begin
                                    if oZM1Lista.Count > 0 then
                                    begin
                                        if oZM1Lista.Items[0].ZM1_COD.trim <> '' then
                                            lAchou := True;
                                        // cValorRecno := cdsZM1.FieldByName(Tabela.CampoRecno).AsString;
                                    end
                                    else
                                        oZM1Lista.Items[0] := TCliente_ZM1.Create;
                                end
                                else
                                begin
                                    oZM1Lista := TObjectList<TCliente_ZM1>.Create;
                                    oZM1Lista.Clear;
                                    oZM1Lista.Add(TCliente_ZM1.Create);
                                end;
                            end;

                            oZM1Lista.Items[0].ZM1_FILIAL := oSA1.Items[i].A1_FILIAL;
                            oZM1Lista.Items[0].ZM1_COD := oSA1.Items[i].A1_COD;
                            oZM1Lista.Items[0].ZM1_LOJA := oSA1.Items[i].A1_LOJA;
                            oZM1Lista.Items[0].ZM1_NOME := oSA1.Items[i].A1_NOME;
                            oZM1Lista.Items[0].ZM1_CGC := oSA1.Items[i].A1_CGC;
                            oZM1Lista.Items[0].D_E_L_E_T_ := oSA1.Items[i].D_E_L_E_T_;

                            if lAchou then
                            begin
                                Result := TDaoCliente_ZM1.New.Put(oZM1Lista.Items[0]);
                            end
                            else
                            begin
                                Result := TDaoCliente_ZM1.New.Post(oZM1Lista.Items[0], iId);
                            end;
                            Result := True;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('TRuleWorkflow.Integracao_TOTVS_Cliente_SA1_ZM1');
                LogWrite('Error ao integrar cadastro de clientes SA1 - ZM1');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oSA1 <> nil then
            begin
                FreeAndNil(oSA1);
            end;
        except
        end;

        try
            if oZM1Lista <> nil then
            begin
                FreeAndNil(oZM1Lista);
            end;
        except
        end;
    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Funcionario_SRA_ZM3(Recnos: String): Boolean;
var
    lAchou: Boolean;
    oObj: TObjectList<TFuncionario_TOTVS_SRA_Xml>;
    oObjLista: TObjectList<TFuncionario_ZM3>;
    iId: Integer;
begin
    Result := False;
    oObj := nil;
    oObjLista := nil;
    try
        try
            if TDaoTotvsXml.New.Consultar_Funcionario_SRA(oObj, '', '', '', Recnos, '', False) then
            begin
                if oObj <> nil then
                begin
                    if oObj.Count > 0 then
                    begin
                        for var i := 0 to oObj.Count - 1 do
                        begin
                            if trim(oObj.Items[i].RA_MAT) = '' then
                            begin
                                Continue;
                            end;

                            lAchou := False;

                            try
                                if oObjLista <> nil then
                                begin
                                    FreeAndNil(oObjLista);
                                end;
                            except
                            end;

                            if TDaoFuncionario_ZM3.New.Get(oObjLista, oObj.Items[i].RA_FILIAL, oObj.Items[i].RA_MAT, '', False) then
                            begin
                                if oObjLista <> nil then
                                begin
                                    if oObjLista.Count > 0 then
                                    begin
                                        if oObjLista.Items[0].ZM3_MAT.trim <> '' then
                                            lAchou := True;
                                    end
                                    else
                                        oObjLista.Items[0] := TFuncionario_ZM3.Create;
                                end
                                else
                                begin
                                    oObjLista := TObjectList<TFuncionario_ZM3>.Create;
                                    oObjLista.Clear;
                                    oObjLista.Add(TFuncionario_ZM3.Create);
                                end;
                            end;

                            oObjLista.Items[0].ZM3_FILIAL := oObj.Items[i].RA_FILIAL;
                            oObjLista.Items[0].ZM3_MAT := oObj.Items[i].RA_MAT;
                            oObjLista.Items[0].ZM3_NOME := oObj.Items[i].RA_NOME;
                            oObjLista.Items[0].ZM3_SITFOL := oObj.Items[i].RA_SITFOLH;
                            oObjLista.Items[0].ZM3_VEND := oObj.Items[i].RA_VEND;
                            oObjLista.Items[0].D_E_L_E_T_ := oObj.Items[i].D_E_L_E_T_;

                            if lAchou then
                            begin
                                Result := TDaoFuncionario_ZM3.New.Put(oObjLista.Items[0]);
                            end
                            else
                            begin
                                Result := TDaoFuncionario_ZM3.New.Post(oObjLista.Items[0], iId);
                            end;
                            Result := True;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Integracao_TOTVS_Funcionario_SRA_ZM3');
                LogWrite('Error ao integrar cadastro de funcionario SRA - ZM3');
                LogWrite('Recno SRA: ' + Recnos);
                LogWrite(E.Message);
                try
                    if oObjLista <> nil then
                    begin
                        if oObjLista.Items[0] <> nil then
                        begin
                            LogWrite(TSimpleRTTI<TFuncionario_ZM3>.New(oObjLista.Items[0]).EntityToString(oObjLista.Items[0]));
                        end;
                    end;
                except
                    on E: Exception do
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oObj <> nil then
            begin
                FreeAndNil(oObj);
            end;
        except
        end;

        try
            if oObjLista <> nil then
            begin
                FreeAndNil(oObjLista);
            end;
        except
        end;
    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Orcamentos_Faturados_Dia_Anterior(pDataBase: String): Boolean;
var
    cFilial, cOrcSIATD, cData, cTarefa: String;
    cStatus_Z80_SIATD: TEnum_Z80_SIATD;
    cStatus_Z80_TOTVS: TEnum_Z80_TOTVS;
    oListaFilial: TObjectList<TEmpresaFilial_SIATD>;
    oListaOrc: TObjectList<TOrcamentoCabecalhoSZ3>;
    cCabMen: String;
begin
    oListaFilial := nil;
    oListaOrc := nil;
    Result := False;
    try
        try

            cCabMen := Self.QualifiedClassName + '.Integracao_TOTVS_Orcamentos_Faturados_Dia_Anterior -> ERRO ';

            LogWriteLinhaInicio;
            LogWrite('INICIO CONSULTA ORCAMENTO FATURADOS DIA ANTERIOR ');
            cTarefa := 'WF_SL1_FAT';

            // Consulta filiais para Loop
            if TDaoEmpresaFilial_SIATD.New.Get(oListaFilial, dmSistemas.EmpresaCodigo, '', True) = False then
                Exit;

            // Loop de filiais
            for var ifil := 0 to oListaFilial.Count - 1 do
            begin
                if oListaFilial.Items[ifil] <> nil then
                begin
                    cFilial := oListaFilial.Items[ifil].FILIAL.trim;

                    if SIATDWF.FStoped then
                        Exit;

                    if cFilial = '00' then
                        Continue;

                    cData := SIATDWFPegaData(cFilial, cTarefa);

                    if cData = '' then
                    begin
                        if SIATDWFExisteTarefa(cFilial, cTarefa) = False then
                        begin
                            cData := TFuncoes.DataAtual(-7);
                            cData := TFuncoes.DataFormatar(cData, df_DataParaString);
                            if SIATDWFInsereTarefa(cFilial, cTarefa, 'TOTVS CONSULTA ORC FAT PARA ATUALIZAR SZ3 SIATD', cData, '', '', '', '') = False then
                                cData := '';
                        end;
                    end;

                    while (cData < pDataBase) and (cData <> '') do
                    begin
                        if not((FormatDateTime('HH:MM:SS', Time) <= '05:00:00') and (FormatDateTime('HH:MM:SS', Time) >= '01:00:00')) and (dmSistemas.FConfig.Workflow_RotinasDiasSeguinteForcar = False)
                        then
                        begin
                            LogWrite(cCabMen);
                            LogWrite('Tempo esgotado, continua proximo dia');
                            Exit;
                        end;

                        LogWrite('   FILIAL: ' + cFilial + ' DATA: ' + cData + ' HORA: ' + TFuncoes.HoraAtual);

                        // cQuery := 'SELECT Z3_FILIAL, Z3_NUM, Z3_ORCLIB, Z3_EMISSAO, R_E_C_N_O_';
                        // cQuery := cQuery + ' FROM SZ3' + TFuncoes.EmpresaCodigo + '0 WITH(NOLOCK)';
                        // cQuery := cQuery + ' WHERE Z3_FILIAL = ' + QuotedStr(cFilial);
                        // cQuery := cQuery + ' AND ((Z3_ORCLIB IN (''1-ENV'',''FATCT'',''1-CTE'')) OR (Z3_ORCTOV <> ''''))'; // ORÇEMTNOS ENVIADOS
                        // cQuery := cQuery + ' AND Z3_EMISSAO = ' + QuotedStr(cData);
                        // cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';
                        // cQuery := cQuery + ' AND Z3_SITUA <> ''I''';
                        // cQuery := cQuery + ' ORDER BY Z3_FILIAL, Z3_EMISSAO, Z3_NUM';

                        TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(nil).FreeLista(oListaOrc);

                        if TDaoOrcamentoCabecalho_SIATD_SZ3.New.Get(oListaOrc, cFilial, '', cData, True // Valida delete
                            , nil // Z3_ORCLIB in
                            , ['Z3_FILIAL', 'Z3_EMISSAO', 'Z3_NUM'] // Order By
                            , ' AND ((Z3_ORCLIB IN (''1-ENV'',''FATCT'',''1-CTE'')) OR (Z3_ORCTOV <> '''')) AND Z3_SITUA <> ' + QuotedStr('I') // Where necessaria
                            ) then
                        begin
                            if oListaOrc <> nil then
                            begin
                                if oListaOrc.Items[0] <> nil then
                                begin
                                    for var o := 0 to oListaOrc.Count - 1 do
                                    begin
                                        if oListaOrc.Items[o] <> nil then
                                        begin
                                            cOrcSIATD := oListaOrc.Items[o].Z3_NUM;

                                            LogWrite('   FILIAL: ' + cFilial + ' DATA: ' + cData + ' ORCAMENTO: ' + cOrcSIATD + ' HORA: ' + TFuncoes.HoraAtual);

                                            if cOrcSIATD <> '' then
                                            begin
                                                if TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoDadosZ80_SL1_Faturado(cFilial, cOrcSIATD) then
                                                begin
                                                    if (cData <> '') and (cData < pDataBase) then
                                                    begin
                                                        if (oListaOrc.Items[o].Z3_ORCLIB = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soEnviado)) //
                                                            or ((oListaOrc.Items[o].Z3_ORCLIB = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soOrcado))) //
                                                            or ((oListaOrc.Items[o].Z3_ORCLIB = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soLiberado))) then
                                                        begin
                                                            if TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoAlterarStatus(cFilial, cOrcSIATD, soFaturado, sobNaoFazerNada) then
                                                            begin
                                                                Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                            end;
                                                        end
                                                        else if (oListaOrc.Items[o].Z3_ORCLIB = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soCartaoTodimoLiberadoFaturarTOTVS)) //
                                                            or (oListaOrc.Items[o].Z3_ORCLIB = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soCartaoTodimoEnviado)) then
                                                        begin
                                                            if TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoAlterarStatus(cFilial, cOrcSIATD, soCartaoTodimoFaturado, sobNaoFazerNada) then
                                                            begin
                                                                Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                            end;
                                                        end
                                                        else
                                                        begin
                                                            if (oListaOrc.Items[o].Z3_ORCLIB <> TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soFaturado)) //
                                                                and ((oListaOrc.Items[o].Z3_ORCLIB <> TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soCartaoTodimoFaturado))) then
                                                            begin
                                                                LogWrite('@@ Erro, orçamento faturado no TOTVS e não validado!');
                                                                LogWrite('@@   INTEGRACAO_Microsiga_AlterarStatus_Z80_SIATD');
                                                                LogWrite('@@   Filial: ' + cFilial + '   Orcamento: ' + cOrcSIATD);
                                                            end
                                                            else
                                                            begin
                                                                Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                            end;
                                                        end;
                                                    end;
                                                end
                                                else
                                                begin
                                                    if (cData <> '') and (cData < pDataBase) //
                                                        and (oListaOrc.Items[o].Z3_ORCLIB <> TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soCartaoTodimoLiberadoFaturarTOTVS)) //
                                                        and (oListaOrc.Items[o].Z3_ORCLIB <> TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soLiberadoAguardandoPagamento)) //
                                                    then
                                                    begin

                                                        if TDaoControleIntegracaoZ80TOTVS.New.PegaStatusSIATD(cFilial, cOrcSIATD, cStatus_Z80_SIATD) = False then
                                                            Exit;

                                                        if TDaoControleIntegracaoZ80TOTVS.New.PegaStatusTOTVS(cFilial, cOrcSIATD, cStatus_Z80_TOTVS) = False then
                                                            Exit;

                                                        if cStatus_Z80_SIATD = zsNulo then
                                                        begin
                                                            Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                            Continue;
                                                        end;

                                                        if cStatus_Z80_TOTVS = ztNulo then
                                                        begin
                                                            Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                            Continue;
                                                        end;

                                                        if (cStatus_Z80_TOTVS <> ztDeletadoTotvsDE) then
                                                        begin
                                                            if TDaoControleIntegracaoZ80TOTVS.New.PutSIATD_Json_Sem_Regra(cFilial, cOrcSIATD, TEnum_Z80_SIATD.zsBloquearTX) = False then
                                                            begin
                                                                LogWrite(cCabMen);
                                                                LogWrite('@@ Erro ao tentar cancelar envio para o TOTVS!');
                                                                LogWrite('@@   INTEGRACAO_Microsiga_AlterarStatus_Z80_SIATD');
                                                                LogWrite('@@   Filial: ' + cFilial + '   Orcamento: ' + cOrcSIATD);
                                                            end
                                                            else if (oListaOrc.Items[o].Z3_ORCLIB = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soCartaoTodimoLiberadoFaturarTOTVS)) //
                                                                or (oListaOrc.Items[o].Z3_ORCLIB = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soCartaoTodimoEnviado)) then
                                                            begin
                                                                if TDaoControleIntegracaoZ80TOTVS.New.PutTOTVS_Json(cFilial, cFilial, ztIntegradoRY) = False then
                                                                begin
                                                                    LogWrite(cCabMen);
                                                                    LogWrite('@@ Erro ao tentar cancelar envio para o TOTVS!');
                                                                    LogWrite('@@   INTEGRACAO_Microsiga_AlterarStatus_Z80_TOTVS');
                                                                    LogWrite('@@   Filial: ' + cFilial + '   Orcamento: ' + cOrcSIATD);
                                                                end
                                                                else
                                                                begin
                                                                    if (oListaOrc.Items[o].Z3_ORCLIB <> TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soOrcado)) then
                                                                        TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoAlterarStatus(cFilial, cOrcSIATD, soOrcado, sobNaoFazerNada);
                                                                    Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                                end;
                                                            end
                                                            else
                                                            begin
                                                                if (oListaOrc.Items[o].Z3_ORCLIB <> TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soOrcado)) then
                                                                    TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoAlterarStatus(cFilial, cOrcSIATD, soOrcado, sobNaoFazerNada);
                                                                Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                            end;
                                                        end
                                                        else if (oListaOrc.Items[o].Z3_ORCLIB <> TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soOrcado)) //
                                                            and ((oListaOrc.Items[o].Z3_ORCLIB <> TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soLiberado))) then
                                                        begin
                                                            if TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoAlterarStatus(cFilial, cOrcSIATD, soOrcado, sobNaoFazerNada) then
                                                            begin
                                                                Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                            end;
                                                        end
                                                        else
                                                        begin
                                                            Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        cData := TFuncoes.DataFormatar(cData, df_StringParaData);
                        cData := TFuncoes.DataSomar(cData, 1);
                        cData := TFuncoes.DataFormatar(cData, df_DataParaString);
                        SIATDWFAlteraData(cFilial, cTarefa, cData);
                    end;
                end;
            end;
            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabMen);
                LogWrite('@@ ERRO NA TAREFA Integracao_TOTVS_Orcamentos_Faturados_Dia_Anterior');
                LogWrite('    ' + E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        LogWrite('FIM CONSULTA ORCAMENTO FATURADOS DIA ANTERIOR ');
        LogWriteLinhaFinal;

        TSimpleRTTI<TEmpresaFilial_SIATD>.New(nil).FreeLista(oListaFilial);
        TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(nil).FreeLista(oListaOrc);
    end;
end;

procedure TWorkflow_Rule.Integracao_TOTVS_Orcamentos_Faturados_Do_Dia(pDataBase: String);
var
    cFilial, cOrcSIATD: String;
    oListaFilial: TObjectList<TEmpresaFilial_SIATD>;
    oListaOrc: TObjectList<TOrcamentoCabecalhoSZ3>;
begin
    oListaFilial := nil;
    oListaOrc := nil;
    try
        LogWrite('INICIO INTEGRACAO ORCAMENTOS FATURADOS DO DIA');
        // cds := nil;
        try
            // Consulta filiais para Loop
            if TDaoEmpresaFilial_SIATD.New.Get(oListaFilial, dmSistemas.EmpresaCodigo, '', True) = False then
                Exit;

            for var f := 0 to oListaFilial.Count - 1 do
            begin
                if oListaFilial.Items[f] <> nil then
                begin
                    cFilial := oListaFilial.Items[f].FILIAL.trim;

                    if SIATDWF.FStoped then
                        Exit;

                    // cQuery := 'SELECT Z3_FILIAL, Z3_NUM, Z3_ORCLIB, Z3_EMISSAO, R_E_C_N_O_';
                    // cQuery := cQuery + ' FROM SZ3010 WITH(NOLOCK)';
                    // cQuery := cQuery + ' WHERE Z3_FILIAL = ' + QuotedStr(cFilial);
                    // cQuery := cQuery + ' AND Z3_ORCLIB IN (''1-ENV'',''FATCT'',''1-CTE'')'; // ORÇEMTNOS ENVIADOS
                    // cQuery := cQuery + ' AND Z3_EMISSAO = ' + QuotedStr(pDataBase);
                    // cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';
                    // cQuery := cQuery + ' AND Z3_SITUA <> ''I''';
                    // cQuery := cQuery + ' ORDER BY Z3_FILIAL, Z3_EMISSAO, Z3_NUM';

                    TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(nil).FreeLista(oListaOrc);

                    if TDaoOrcamentoCabecalho_SIATD_SZ3.New.Get(oListaOrc, cFilial, '', pDataBase, True // Valida delete
                        , ['1-ENV', 'FATCT', '1-CTE'] // Z3_ORCLIB in
                        , ['Z3_FILIAL', 'Z3_EMISSAO', 'Z3_NUM'] // Order By
                        , ' AND Z3_SITUA <> ' + QuotedStr('I') // Where necessaria
                        ) then
                    begin
                        if oListaOrc <> nil then
                        begin
                            if oListaOrc.Items[0] <> nil then
                            begin
                                for var o := 0 to oListaOrc.Count - 1 do
                                begin
                                    if oListaOrc.Items[o] <> nil then
                                    begin
                                        cOrcSIATD := oListaOrc.Items[o].Z3_NUM;
                                        if cOrcSIATD <> '' then
                                        begin
                                            if TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoDadosZ80_SL1_Faturado(cFilial, cOrcSIATD) then
                                            begin
                                                if oListaOrc.Items[o].Z3_ORCLIB = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soEnviado) then
                                                begin
                                                    if TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoAlterarStatus(cFilial, cOrcSIATD, soFaturado, sobNaoFazerNada) then
                                                    begin
                                                        Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                    end;
                                                end
                                                else if oListaOrc.Items[o].Z3_ORCLIB.trim = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soCartaoTodimoLiberadoFaturarTOTVS) then
                                                begin
                                                    if TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoAlterarStatus(cFilial, cOrcSIATD, soCartaoTodimoFaturado, sobNaoFazerNada) then
                                                    begin
                                                        Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                    end;
                                                end
                                                else if oListaOrc.Items[o].Z3_ORCLIB.trim = TEnumeradorFuncoes.Converter_TStatusOrcamento_String(soCartaoTodimoEnviado) then
                                                begin
                                                    if TDaoOrcamentoCabecalho_SIATD_SZ3.New.OrcamentoAlterarStatus(cFilial, cOrcSIATD, soCartaoTodimoFaturado, sobNaoFazerNada) then
                                                    begin
                                                        Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(oListaOrc.Items[o].R_E_C_N_O_.ToString, cFilial, cOrcSIATD);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Integracao_TOTVS_Orcamentos_Faturados_Do_Dia()');
                LogWrite('ERRO NA TAREFA Integracao_TOTVS_Orcamentos_Faturados_Do_Dia');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        LogWrite('FIM INTEGRACAO ORCAMENTOS FATURADOS DO DIA');

        TSimpleRTTI<TEmpresaFilial_SIATD>.New(nil).FreeLista(oListaFilial);
        TSimpleRTTI<TOrcamentoCabecalhoSZ3>.New(nil).FreeLista(oListaOrc);

    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA(pRecno, pFilial, pOrcSIATD: String): Boolean;
var
    cQuery: String;
begin
    Result := False;
    try
        cQuery := 'UPDATE SZ3' + TFuncoes.EmpresaCodigo + '0 SET Z3_SITUA = ''I'' WHERE R_E_C_N_O_ = ' + pRecno;

        if TDAOGenericSimple.New.Update(cQuery) = False then
        begin
            LogWrite('@@ ERRO NA TAREFA Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA');
            LogWrite('@@    Filial: ' + pFilial + '   Orcamento: ' + pOrcSIATD);
            LogWrite('@@    ' + cQuery);
            Exit;
        end;
        Result := True;
    except
        on E: Exception do
        begin
            LogWrite('@@ ERRO NA TAREFA Integracao_TOTVS_Orcamento_Faturados_Z3_SITUA');
            LogWrite('@@   Filial: ' + pFilial + '   Orcamento: ' + pOrcSIATD);
            LogWrite('@@   ' + cQuery);
            LogWrite('@@   ' + E.Message);
        end;
    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Produto_GrupoTributacao_ZLJ_ZM6(Recnos: String): Boolean;
var
    lAchou: Boolean;
    oObj: TObjectList<TProdutoGrupoTributacaoTOTVS_ZLJ_Xml>;
    oObjLista: TObjectList<TProdutoGrupoTributacao_ZM6>;
    iId: Integer;
begin
    Result := False;
    oObj := nil;
    oObjLista := nil;
    try
        try
            if TDaoTotvsXml.New.Consultar_Produto_GrupoTributacao_ZLJ(oObj, '', '', Recnos, False) then
            begin
                if oObj <> nil then
                begin
                    if oObj.Count > 0 then
                    begin
                        for var i := 0 to oObj.Count - 1 do
                        begin
                            if trim(oObj.Items[i].ZLJ_UF) = '' then
                            begin
                                Continue;
                            end;

                            lAchou := False;

                            try
                                if oObjLista <> nil then
                                begin
                                    FreeAndNil(oObjLista);
                                end;
                            except
                            end;

                            if TDaoProduto_GrupoTributacao_ZM6.New.Get(oObjLista, oObj.Items[i].ZLJ_FILIAL, oObj.Items[i].ZLJ_UF, oObj.Items[i].ZLJ_UFDEST, '', False) then
                            begin
                                if oObjLista <> nil then
                                begin
                                    if oObjLista.Count > 0 then
                                    begin
                                        if oObjLista.Items[0].ZM6_UF.trim <> '' then
                                            lAchou := True;
                                    end
                                    else
                                        oObjLista.Items[0] := TProdutoGrupoTributacao_ZM6.Create;
                                end
                                else
                                begin
                                    oObjLista := TObjectList<TProdutoGrupoTributacao_ZM6>.Create;
                                    oObjLista.Clear;
                                    oObjLista.Add(TProdutoGrupoTributacao_ZM6.Create);
                                end;
                            end;

                            oObjLista.Items[0].ZM6_FILIAL := oObj.Items[i].ZLJ_FILIAL;
                            oObjLista.Items[0].ZM6_UF := oObj.Items[i].ZLJ_UF;
                            oObjLista.Items[0].ZM6_UFDEST := oObj.Items[i].ZLJ_UFDEST;
                            oObjLista.Items[0].ZM6_PICM := oObj.Items[i].ZLJ_PICM;
                            oObjLista.Items[0].D_E_L_E_T_ := oObj.Items[i].D_E_L_E_T_;

                            if lAchou then
                            begin
                                Result := TDaoProduto_GrupoTributacao_ZM6.New.Put(oObjLista.Items[0]);
                            end
                            else
                            begin
                                Result := TDaoProduto_GrupoTributacao_ZM6.New.Post(oObjLista.Items[0], iId);
                            end;
                            Result := True;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Integracao_TOTVS_Produto_GrupoTributacao_ZLJ_ZM6');
                LogWrite('Error ao integrar cadastro de produto grupo tributacao ZLJ - ZM6');
                LogWrite('Recno ZLJ: ' + Recnos);
                LogWrite(E.Message);
                try
                    if oObjLista <> nil then
                    begin
                        if oObjLista.Items[0] <> nil then
                        begin
                            LogWrite(TSimpleRTTI<TProdutoGrupoTributacao_ZM6>.New(oObjLista.Items[0]).EntityToString(oObjLista.Items[0]));
                        end;
                    end;
                except
                    on E: Exception do
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oObj <> nil then
            begin
                FreeAndNil(oObj);
            end;
        except
        end;

        try
            if oObjLista <> nil then
            begin
                FreeAndNil(oObjLista);
            end;
        except
        end;
    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Produto_RegraComissaoAplicadaItem_Z87_ZM7(Recnos, pTipoManutencao: String): Boolean;
var
    lAchou: Boolean;
    oObjListaZ87: TObjectList<TProdutoComissaoAplicadaTOTVS_Z87_Xml>;
    oObjListaZM7: TObjectList<TProdutoRegraComissaAplicada_ZM7>;
    iId: Integer;
begin
    Result := False;
    oObjListaZ87 := nil;
    oObjListaZM7 := nil;
    try
        try
            if TDaoTotvsXml.New.Consultar_Produto_ComissaoAplicada_Z87(oObjListaZ87, '', '', '', Recnos, False) then
            begin
                if oObjListaZ87 <> nil then
                begin
                    if oObjListaZ87.Count > 0 then
                    begin
                        for var i := 0 to oObjListaZ87.Count - 1 do
                        begin
                            if trim(oObjListaZ87.Items[i].Z87_NUMERO) = '' then
                            begin
                                Continue;
                            end;

                            lAchou := False;

                            try
                                if oObjListaZM7 <> nil then
                                begin
                                    FreeAndNil(oObjListaZM7);
                                end;
                            except
                            end;

                            if TDaoProduto_RegraComissaoAplicada_ZM7.New.Get(oObjListaZM7, oObjListaZ87.Items[i].Z87_FILIAL, oObjListaZ87.Items[i].Z87_NUMERO, oObjListaZ87.Items[i].Z87_ITENS, False)
                            then
                            begin
                                if oObjListaZM7 <> nil then
                                begin
                                    if oObjListaZM7.Count > 0 then
                                    begin
                                        if oObjListaZM7.Items[0].ZM7_NUMERO.trim <> '' then
                                            lAchou := True;
                                    end
                                    else
                                        oObjListaZM7.Items[0] := TProdutoRegraComissaAplicada_ZM7.Create;
                                end
                                else
                                begin
                                    oObjListaZM7 := TObjectList<TProdutoRegraComissaAplicada_ZM7>.Create;
                                    oObjListaZM7.Clear;
                                    oObjListaZM7.Add(TProdutoRegraComissaAplicada_ZM7.Create);
                                end;
                            end;

                            oObjListaZM7.Items[0].ZM7_FILIAL := oObjListaZ87.Items[i].Z87_FILIAL;
                            oObjListaZM7.Items[0].ZM7_NUMERO := oObjListaZ87.Items[i].Z87_NUMERO;
                            oObjListaZM7.Items[0].ZM7_ITENS := oObjListaZ87.Items[i].Z87_ITENS;
                            oObjListaZM7.Items[0].ZM7_PZINIC := oObjListaZ87.Items[i].Z87_PZINIC;
                            oObjListaZM7.Items[0].ZM7_PZFIM := oObjListaZ87.Items[i].Z87_PZFIM;
                            oObjListaZM7.Items[0].ZM7_VLINIC := oObjListaZ87.Items[i].Z87_VLINIC;
                            oObjListaZM7.Items[0].ZM7_VLFIM := oObjListaZ87.Items[i].Z87_VLFIM;
                            oObjListaZM7.Items[0].ZM7_FATOR := oObjListaZ87.Items[i].Z87_FATOR;
                            oObjListaZM7.Items[0].D_E_L_E_T_ := oObjListaZ87.Items[i].D_E_L_E_T_;

                            if lAchou then
                            begin
                                Result := TDaoProduto_RegraComissaoAplicada_ZM7.New.Put(oObjListaZM7.Items[0]);
                            end
                            else
                            begin
                                Result := TDaoProduto_RegraComissaoAplicada_ZM7.New.Post(oObjListaZM7.Items[0], iId);
                            end;
                            Result := True;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Integracao_TOTVS_Produto_RegraComissaoAplicadaItem_Z87_ZM7');
                LogWrite('Error ao integrar cadastro de produtos regra comissao aplicada Z87 - ZM7');
                LogWrite('Recno Z87: ' + Recnos);
                LogWrite(E.Message);
                try
                    if oObjListaZM7 <> nil then
                    begin
                        if oObjListaZM7.Items[0] <> nil then
                        begin
                            LogWrite(TSimpleRTTI<TProdutoRegraComissaAplicada_ZM7>.New(oObjListaZM7.Items[0]).EntityToString(oObjListaZM7.Items[0]));
                        end;
                    end;
                except
                    on E: Exception do
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oObjListaZ87 <> nil then
            begin
                FreeAndNil(oObjListaZ87);
            end;
        except
        end;

        try
            if oObjListaZM7 <> nil then
            begin
                FreeAndNil(oObjListaZM7);
            end;
        except
        end;
    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Produto_SB1_ZM0(Recnos: String): Boolean;
var
    cValorRecno: String;
    lAchou: Boolean;
    oListaSB1: TObjectList<TProdutoTOTVS_SB1_Xml>;
    oListaZM0: TObjectList<TProduto_ZM0>;
    iId: Integer;
begin
    Result := False;
    oListaSB1 := nil;
    oListaZM0 := nil;
    try
        try
            if TDaoTotvsXml.New.Consultar_Produto_SB1(oListaSB1, '', '', Recnos, False) then
            begin
                if oListaSB1 <> nil then
                begin
                    if oListaSB1.Count > 0 then
                    begin
                        for var i := 0 to oListaSB1.Count - 1 do
                        begin
                            if trim(oListaSB1.Items[i].B1_COD) = '' then
                            begin
                                Continue;
                            end;

                            lAchou := False;
                            cValorRecno := '';

                            try
                                if oListaZM0 <> nil then
                                begin
                                    FreeAndNil(oListaZM0);
                                end;
                            except
                            end;

                            if TDaoProduto_ZM0.New.Get(oListaZM0, oListaSB1.Items[i].B1_FILIAL, oListaSB1.Items[i].B1_COD, '', False) then
                            begin
                                if oListaZM0 <> nil then
                                begin
                                    if oListaZM0.Count > 0 then
                                    begin
                                        if oListaZM0.Items[0].ZM0_COD.trim <> '' then
                                            lAchou := True;
                                        // cValorRecno := cdsZM1.FieldByName(Tabela.CampoRecno).AsString;
                                    end
                                    else
                                        oListaZM0.Items[0] := TProduto_ZM0.Create;
                                end
                                else
                                begin
                                    oListaZM0 := TObjectList<TProduto_ZM0>.Create;
                                    oListaZM0.Clear;
                                    oListaZM0.Add(TProduto_ZM0.Create);
                                end;
                            end;

                            oListaZM0.Items[0].ZM0_FILIAL := oListaSB1.Items[i].B1_FILIAL;
                            oListaZM0.Items[0].ZM0_COD := oListaSB1.Items[i].B1_COD;
                            oListaZM0.Items[0].ZM0_DESC := oListaSB1.Items[i].B1_DESC;
                            oListaZM0.Items[0].ZM0_ATVDA := oListaSB1.Items[i].B1_ATVDA;
                            oListaZM0.Items[0].ZM0_MSBLQL := oListaSB1.Items[i].B1_MSBLQL;
                            oListaZM0.Items[0].ZM0_TDTIPO := oListaSB1.Items[i].B1_TDTIPO;
                            oListaZM0.Items[0].ZM0_FAMIL := oListaSB1.Items[i].B1_FAMIL;
                            oListaZM0.Items[0].ZM0_GRPO := oListaSB1.Items[i].B1_GRPO;
                            oListaZM0.Items[0].ZM0_SGRUPO := oListaSB1.Items[i].B1_SGRUPO;
                            oListaZM0.Items[0].ZM0_FABRIC := oListaSB1.Items[i].B1_FABRIC;
                            oListaZM0.Items[0].ZM0_PESO := oListaSB1.Items[i].B1_PESO;
                            oListaZM0.Items[0].ZM0_TDLIN := oListaSB1.Items[i].B1_TDLIN;
                            oListaZM0.Items[0].ZM0_PROETD := oListaSB1.Items[i].B1_PRODETD;
                            oListaZM0.Items[0].ZM0_STATUS := oListaSB1.Items[i].B1_STATUS;
                            oListaZM0.Items[0].D_E_L_E_T_ := oListaSB1.Items[i].D_E_L_E_T_;

                            if lAchou then
                            begin
                                Result := TDaoProduto_ZM0.New.Put(oListaZM0.Items[0]);
                            end
                            else
                            begin
                                Result := TDaoProduto_ZM0.New.Post(oListaZM0.Items[0], iId);
                            end;
                            Result := True;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Integracao_TOTVS_Produto_SB1_ZM0');
                LogWrite('Error ao integrar cadastro de produto SB1 - ZM0');
                LogWrite('Recno SB1: ' + Recnos);
                LogWrite(E.Message);
                try
                    if oListaZM0 <> nil then
                    begin
                        if oListaZM0.Items[0] <> nil then
                        begin
                            LogWrite(TSimpleRTTI<TProduto_ZM0>.New(oListaZM0.Items[0]).EntityToString(oListaZM0.Items[0]));
                        end;
                    end;
                except
                    on E: Exception do
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oListaSB1 <> nil then
            begin
                FreeAndNil(oListaSB1);
            end;
        except
        end;

        try
            if oListaZM0 <> nil then
            begin
                FreeAndNil(oListaZM0);
            end;
        except
        end;
    end;
end;

function TWorkflow_Rule.Integracao_TOTVS_Vendedor_SA3_ZM4(Recnos: String): Boolean;
var
    lAchou: Boolean;
    oObj: TObjectList<TVendedor_TOTVS_SA3_Xml>;
    oObjLista: TObjectList<TVendedor_ZM4>;
    iId: Integer;
begin
    Result := False;
    oObj := nil;
    oObjLista := nil;
    try
        try
            if TDaoTotvsXml.New.Consultar_Vendedor_SA3(oObj, '', '', '', Recnos, False) then
            begin
                if oObj <> nil then
                begin
                    if oObj.Count > 0 then
                    begin
                        for var i := 0 to oObj.Count - 1 do
                        begin
                            if trim(oObj.Items[i].A3_COD) = '' then
                            begin
                                Continue;
                            end;

                            lAchou := False;

                            try
                                if oObjLista <> nil then
                                begin
                                    FreeAndNil(oObjLista);
                                end;
                            except
                            end;

                            if TDaoVendedor_ZM4.New.Get(oObjLista, oObj.Items[i].A3_FILIAL, oObj.Items[i].A3_COD, '', '', False) then
                            begin
                                if oObjLista <> nil then
                                begin
                                    if oObjLista.Count > 0 then
                                    begin
                                        if oObjLista.Items[0].ZM4_COD.trim <> '' then
                                            lAchou := True;
                                    end
                                    else
                                        oObjLista.Items[0] := TVendedor_ZM4.Create;
                                end
                                else
                                begin
                                    oObjLista := TObjectList<TVendedor_ZM4>.Create;
                                    oObjLista.Clear;
                                    oObjLista.Add(TVendedor_ZM4.Create);
                                end;
                            end;

                            oObjLista.Items[0].ZM4_FILIAL := oObj.Items[i].A3_FILIAL;
                            oObjLista.Items[0].ZM4_COD := oObj.Items[i].A3_COD;
                            oObjLista.Items[0].ZM4_NREDUZ := oObj.Items[i].A3_NREDUZ;
                            oObjLista.Items[0].ZM4_TCOMIS := oObj.Items[i].A3_TCOMIS;
                            oObjLista.Items[0].ZM4_NOME := oObj.Items[i].A3_NOME;
                            oObjLista.Items[0].D_E_L_E_T_ := oObj.Items[i].D_E_L_E_T_;

                            if lAchou then
                            begin
                                Result := TDaoVendedor_ZM4.New.Put(oObjLista.Items[0]);
                            end
                            else
                            begin
                                Result := TDaoVendedor_ZM4.New.Post(oObjLista.Items[0], iId);
                            end;
                            Result := True;
                        end;
                    end;
                end;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Integracao_TOTVS_Vendedor_SA3_ZM4');
                LogWrite('Error ao integrar cadastro de vendedor SZ3 - ZM4');
                LogWrite('Recno SZ3: ' + Recnos);
                LogWrite(E.Message);
                try
                    if oObjLista <> nil then
                    begin
                        if oObjLista.Items[0] <> nil then
                        begin
                            LogWrite(TSimpleRTTI<TVendedor_ZM4>.New(oObjLista.Items[0]).EntityToString(oObjLista.Items[0]));
                        end;
                    end;
                except
                    on E: Exception do
                end;
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oObj <> nil then
            begin
                FreeAndNil(oObj);
            end;
        except
        end;

        try
            if oObjLista <> nil then
            begin
                FreeAndNil(oObjLista);
            end;
        except
        end;
    end;
end;

procedure TWorkflow_Rule.LinkPag_ConsultarTransacao;
var
    cFilial: string;
    cOrcamento: string;
    oListaFilial: TObjectList<TEmpresaFilial_SIATD>;
    oListaLinkZMF: TObjectList<TLinkPag_DadosZMF>;
    cds: TDataSet;
    cQry: String;
begin
    oListaFilial := nil;
    oListaLinkZMF := nil;
    try
        try
            // Consulta filiais para Loop
            if TDaoEmpresaFilial_SIATD.New.Get(oListaFilial, dmSistemas.EmpresaCodigo, '', True) = False then
                Exit;

            // Loop de filiais
            for var ifil := 0 to oListaFilial.Count - 1 do
            begin
                if oListaFilial.Items[ifil] <> nil then
                begin
                    cFilial := oListaFilial.Items[ifil].FILIAL.trim;

                    if SIATDWF.FStoped then
                        Exit;

                    if cFilial = '00' then
                        Continue;

                    if TFuncoes.LinkPag_Ativo(cFilial) then
                    begin
                        LogWrite('INICIA VALIDACAO LINK PAGAMENTO: ' + cFilial);

                        TSimpleRTTI<TLinkPag_DadosZMF>.New(nil).FreeLista(oListaLinkZMF);

                        // cQuery := 'SELECT ZMF_FILIAL, ZMF_ORCSIA, ZMF_SITUA';
                        // cQuery := cQuery + ' FROM ZMF010 WITH(NOLOCK)';
                        // cQuery := cQuery + ' WHERE ZMF_FILIAL = ' + QuotedStr(cFilial);
                        // cQuery := cQuery + ' AND ZMF_SITUA = ' + QuotedStr('RX');
                        // cQuery := cQuery + ' AND D_E_L_E_T_ = ' + QuotedStr('');

                        if TDaoLinkPag_DadosZMF.New.Get(oListaLinkZMF, '', cFilial, '', 'RX', True) then
                        begin
                            if oListaLinkZMF <> nil then
                            begin
                                for var l := 0 to oListaLinkZMF.Count - 1 do
                                begin
                                    if oListaLinkZMF.Items[l] <> nil then
                                    begin
                                        cFilial := oListaLinkZMF.Items[l].FILIAL.trim;
                                        cOrcamento := oListaLinkZMF.Items[l].orcamentoNumero.trim;

                                        if TLinkPag_Rule.New.ConsultarTransacao(cFilial, cOrcamento) = False then
                                        begin
                                        end;

                                        Sleep(5000);
                                    end;
                                end;
                            end;
                        end;
                    end;

                    // ORCAMENTO SEM GERAR LINK
                    cQry := 'SELECT (SELECT TOP 1 ZMF_STATUS';
                    cQry := cQry + ' FROM ZMF' + TFuncoes.EmpresaCodigo + '0 WITH(NOLOCK)';
                    cQry := cQry + ' WHERE ZMF_FILIAL = Z3_FILIAL';
                    cQry := cQry + ' AND ZMF_ORCSIA = Z3_NUM';
                    cQry := cQry + ' AND D_E_L_E_T_ = '''' ) AS ZMF_STATUS';
                    cQry := cQry + ' , Z3_NUM';
                    cQry := cQry + ' FROM SZ3' + TFuncoes.EmpresaCodigo + '0 WITH(NOLOCK)';
                    cQry := cQry + ' WHERE Z3_FILIAL = ' + QuotedStr(cFilial);
                    cQry := cQry + ' AND Z3_EMISSAO >= ''' + TFuncoes.DataFormatar(TFuncoes.DataAtual(-10), df_DataParaString) + '''';
                    cQry := cQry + ' AND Z3_EMISSAO <= ''' + TFuncoes.DataFormatar(TFuncoes.DataAtual(-1), df_DataParaString) + '''';
                    cQry := cQry + ' AND Z3_ORCLIB = ''1-LRP''';

                    cds := TDAOGenericSimple.New.Select(cQry);

                    if cds = nil then
                        Continue;

                    if cds.RecordCount <= 0 then
                        Continue;

                    while not cds.Eof do
                    begin
                        if cds.FieldByName('ZMF_STATUS').AsString.trim = '' then
                        begin
                            // Concela envio para o Protheus/TOTVS
                            if TLinkPag_Rule.New.CancelarEnvioOrcamentoTOTVS(cFilial, cds.FieldByName('Z3_NUM').AsString.trim) = False then
                            begin
                                LogWrite('@@ ERRO LINK PAGAMENTO');
                            end
                            else
                            begin
                                cQry := 'UPDATE ZMF010 SET ZMF_SITUA = ' + QuotedStr('CO');
                                cQry := cQry + ', ZMF_USERID = ' + QuotedStr(dmSistemas.UsuarioLogado);
                                cQry := cQry + ' WHERE ZMF_FILIAL = ' + QuotedStr(cFilial);
                                cQry := cQry + ' AND ZMF_ORCSIA = ' + QuotedStr(cds.FieldByName('Z3_NUM').AsString.trim);
                                cQry := cQry + ' AND D_E_L_E_T_= ' + QuotedStr('');

                                TDAOGenericSimple.New.Update(cQry);
                            end;
                        end;
                        cds.Next;
                    end;
                end;
            end;

        except
            on E: Exception do
            begin
                LogWrite('@@ ERRO LINK PAGAMENTO');
                LogWrite(E.Message);
            end;
        end;
    finally
        TSimpleRTTI<TEmpresaFilial_SIATD>.New(nil).FreeLista(oListaFilial);
        TSimpleRTTI<TLinkPag_DadosZMF>.New(nil).FreeLista(oListaLinkZMF);
    end;
end;

class function TWorkflow_Rule.New: iWorkflow_Rule;
begin
    Result := Self.Create;
end;

function TWorkflow_Rule.SemafaroPodeExecutar(var poTarefaLista: TObjectList<TWorkflowTarefa>): Boolean;
var
    lTemTarefa: Boolean;
begin
    Result := False;
    poTarefaLista := nil;
    lTemTarefa := True;
    try
        try
            LogWriteLinhaInicio;
            LogWrite(Self.ClassName + '.SemafaroPodeExecutar');

            LogWrite(Self.ClassName + '.SemafaroPodeExecutar - Tem semafaro');

            if TDaoWorkflow.New.GetTarefa(dmSistemas.EmpresaCodigo, '', 'WFEXECUTANDO', poTarefaLista) = False then
                Exit;

            if (poTarefaLista = nil) or (poTarefaLista.Items[0] = nil) then
                lTemTarefa := False;

            if lTemTarefa = False then
            begin
                LogWrite(Self.ClassName + '.SemafaroPodeExecutar - não tem semafaro');

                if TDaoWorkflow.New.PostTarefa(dmSistemas.EmpresaCodigo, '', 'WFEXECUTANDO', 'SEMAFARO WORKFLOW', '', '', '', '', 'EXECUTANDO') = False then
                    Exit;

                LogWrite('Semafaro incluido');

                if TDaoWorkflow.New.GetTarefa(dmSistemas.EmpresaCodigo, '', 'WFEXECUTANDO', poTarefaLista) = False then
                    Exit;

                Result := True;
            end;

            if (poTarefaLista = nil) or (poTarefaLista.Items[0] = nil) then
            begin
                LogWrite('Erro ao incluir semafaro!');
                Exit;
            end;

            // Semafaro em execucao
            if poTarefaLista.Items[0].VERIFICACAO.trim.Equals('EXECUTANDO') = False then
            begin
                // Altera para Executando
                poTarefaLista.Items[0].VERIFICACAO := 'EXECUTANDO';
                if TDaoWorkflow.New.PutTarefa(poTarefaLista.Items[0], nil) then
                begin
                    LogWrite('Semafaro alterado para = ' + poTarefaLista.Items[0].VERIFICACAO);
                    Result := True;
                end;
            end
            else
            begin
                LogWrite('Status semafara = ' + poTarefaLista.Items[0].VERIFICACAO.trim);
            end;

            LogWriteLinhaFinal;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro ao consultar semafaro: WFEXECUTANDO');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            // if iDao <> nil then
            // FreeAndNil(iDao);
        except
        end;
    end;
end;

function TWorkflow_Rule.SemafaroReiniciar: Boolean;
var
    cQuery: String;
    cCabMen: String;
begin
    try
        Result := True;
        try
            cCabMen := Self.QualifiedClassName + '.SemafaroReiniciar ';

            LogWrite(cCabMen + ' - TAREFA: WFEXECUTANDO');

            cQuery := 'UPDATE SIATDWF SET VERIFICACAO = ' + QuotedStr('FINALIZADO');
            cQuery := cQuery + ' WHERE FILIAL = ' + QuotedStr('');
            cQuery := cQuery + ' AND TAREFA = ' + QuotedStr('WFEXECUTANDO');
            cQuery := cQuery + ' AND EMPRESA = ''' + TFuncoes.EmpresaCodigo + ''' ';

            Result := TDAOGenericSimple.New.Update(cQuery);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabMen + 'ERRO');
                LogWrite('@@ ERRO AO ALTERAR SIATDWF TAREFA: WFEXECUTANDO FILIAL: ');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally

    end;
end;

function TWorkflow_Rule.SIATDWFAlteraData(pFilial, pTarefa, pData: String): Boolean;
var
    cQuery: String;
    cCabMen: String;
begin
    try
        Result := True;
        try
            cCabMen := Self.QualifiedClassName + '.SIATDWFAlteraData -> ERRO ';

            LogWrite('     ALTERAR DATA TAREFA ' + TFuncoes.HoraAtual + ' - Data: ' + TFuncoes.DataFormatar(TFuncoes.DataAtual(False), df_DataParaDataFormatada));
            LogWrite('       FILIAL: ' + pFilial + ' - TAREFA: ' + pTarefa + ' - DATA: ' + pData);

            cQuery := 'UPDATE SIATDWF SET DTINICIO = ''' + pData + '''';
            cQuery := cQuery + ' WHERE FILIAL = ''' + pFilial + '''';
            cQuery := cQuery + ' AND TAREFA = ''' + pTarefa + '''';
            cQuery := cQuery + ' AND EMPRESA = ''' + dmSistemas.EmpresaCodigo + ''' ';

            Result := TDAOGenericSimple.New.Update(cQuery);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabMen);
                LogWrite('@@ ERRO AO ALTERAR SIATDWF TAREFA: ' + pTarefa + ' FILIAL: ' + pFilial);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally

    end;
end;

function TWorkflow_Rule.SIATDWFExisteTarefa(pFilial, pTarefa: String): Boolean;
var
    cQuery: String;
    cds: TDataSet;
begin
    Result := False;
    try

        try

            cQuery := 'SELECT TAREFA';
            cQuery := cQuery + ' FROM SIATDWF WITH(NOLOCK)';
            cQuery := cQuery + ' WHERE FILIAL = ''' + pFilial + '''';
            cQuery := cQuery + ' AND TAREFA = ''' + pTarefa + '''';
            cQuery := cQuery + ' AND EMPRESA = ''' + dmSistemas.EmpresaCodigo + ''' ';

            cds := TDAOGenericSimple.New.Select(cQuery);

            if cds = nil then
                Exit;

            if cds.RecordCount <= 0 then
                Exit;

            Result := True;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.SIATDWFExisteTarefa');
                LogWrite('@@ ERRO AO VERIFICAR SE EXISTE SIATDWF TAREFA: ' + pTarefa + ' FILIAL: ' + pFilial);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TWorkflow_Rule.SIATDWFInsereTarefa(pFilial, pTarefa, pDescTarefa, pData, pHoraInicio, pHoraFim, pPeriodo, pVerificacao: String): Boolean;
var
    cQuery: String;
    cCabMen: String;
begin
    Result := False;
    try
        try
            cCabMen := Self.QualifiedClassName + '.SIATDWFInsereTarefa -> ERRO ';

            LogWrite('   INSERE TAREFA ' + TFuncoes.HoraAtual + ' - Data: ' + TFuncoes.DataFormatar(TFuncoes.DataAtual(False), df_DataParaDataFormatada));
            LogWrite('       FILIAL: ' + pFilial + ' - TAREFA: ' + pTarefa + ' - DATA: ' + pData + ' - HORA+INI: ' + pHoraInicio + ' - HORA_FIM: ' + pHoraFim);

            cQuery := 'INSERT INTO SIATDWF VALUES(''' + pFilial + ''', ''' + pTarefa + ''', ''' + pDescTarefa + ''', ''' + pData + ''', ''' + pHoraInicio + ''', ''' + pHoraFim + ''', ''' + pPeriodo +
                ''', ''' + pVerificacao + ''', ''' + dmSistemas.EmpresaCodigo + ''', '''') ';

            Result := TDAOGenericSimple.New.Update(cQuery);
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabMen);
                LogWrite('@@ ERRO AO INSERIR SIATDWF TAREFA: ' + pTarefa + ' FILIAL: ' + pFilial);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally

    end;
end;

function TWorkflow_Rule.SIATDWFPegaData(pFilial, pTarefa: String; pPegaDataReal: Boolean): String;
var
    cQuery: String;
    cds: TDataSet;
begin
    Result := '';
    try
        try
            if pPegaDataReal then
                cQuery := 'SELECT DTINICIO'
            else
                cQuery := 'SELECT CONVERT(VARCHAR,convert(datetime,DTINICIO)-3, 112) AS DTINICIO';

            cQuery := cQuery + ' FROM SIATDWF WITH(NOLOCK)';
            cQuery := cQuery + ' WHERE FILIAL = ''' + pFilial + '''';
            cQuery := cQuery + ' AND TAREFA = ''' + pTarefa + '''';

            cds := TDAOGenericSimple.New.Select(cQuery);

            if cds = nil then
                Exit;

            if cds.RecordCount > 0 then
                Result := cds.FieldByName('DTINICIO').AsString;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.SIATDWFPegaData');
                LogWrite('@@ ERRO AO CONSULTAR DATA DO SIATDWF TAREFA: ' + pTarefa + ' FILIAL: ' + pFilial);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TWorkflow_Rule.SIATDWF_Proximo_Dia: Boolean;
var
    cTarefa, cData: String;
    cCabMen: String;
begin
    try
        Result := False;
        cCabMen := Self.QualifiedClassName + '.SIATDWF_Proximo_Dia -> ERRO ';
        if ((FormatDateTime('HH:MM:SS', Time) <= '05:00:00') and (FormatDateTime('HH:MM:SS', Time) >= '01:00:00')) or (dmSistemas.FConfig.Workflow_RotinasDiasSeguinteForcar) then
        begin
            try
                cTarefa := 'SIATDWF_PDIA';

                if SIATDWFExisteTarefa('', cTarefa) = False then
                begin
                    cData := TFuncoes.DataAtual(False);
                    TFuncoes.DataSomar(cData, -1);
                    cData := TFuncoes.DataFormatar(cData, df_DataParaString);
                    if SIATDWFInsereTarefa('', cTarefa, 'SIATDWF VALIDA PROXIMO DIA', cData, '', '', '', '') then
                        Result := True;
                end
                else
                begin
                    cData := SIATDWFPegaData('', cTarefa, True);

                    if cData = '' then
                    begin
                        cData := TFuncoes.DataAtual(False);
                        TFuncoes.DataSomar(cData, -1);
                        cData := TFuncoes.DataFormatar(cData, df_DataParaString);
                        if SIATDWFInsereTarefa('', cTarefa, 'SIATDWF VALIDA PROXIMO DIA', cData, '', '', '', '') then
                            Result := True;
                    end
                    else
                    begin
                        if (cData < TFuncoes.DataAtual(True)) or (dmSistemas.FConfig.Workflow_RotinasDiasSeguinteForcar) then
                            Result := True;
                    end;
                end;

            except
                on E: Exception do
                begin
                    LogWriteLinhaInicio;
                    LogWrite(cCabMen);
                    LogWrite('@@ ERRO AO CONSULTAR DATA DO SIATDWF_Proximo_Dia TAREFA: ' + cTarefa);
                    LogWrite('@@    ' + E.Message);
                    LogWriteLinhaFinal;
                end;
            end;
        end;
    finally

    end;
end;

function TWorkflow_Rule.SIATDWF_Proximo_Dia_Atualiza_Data(pDataBase: String): Boolean;
var
    cTarefa: String;
    cCabMen: String;
begin
    try
        Result := False;
        cCabMen := Self.QualifiedClassName + '.CancelarLink -> ERRO ';
        try
            cTarefa := 'SIATDWF_PDIA';

            if SIATDWFExisteTarefa('', cTarefa) = False then
            begin
                if SIATDWFInsereTarefa('', cTarefa, 'SIATDWF VALIDA PROXIMO DIA', pDataBase, '', '', '', '') then
                    Result := True;
            end
            else
            begin
                if SIATDWFAlteraData('', cTarefa, pDataBase) then
                    Result := True;
            end;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(cCabMen);
                LogWrite('@@ ERRO SIATDWF_Proximo_Dia_Atualiza_Data TAREFA: ' + cTarefa);
                LogWrite('@@    ' + E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally

    end;
end;

procedure TWorkflow_Rule.ValidarUsuarioDemitido;
var
    cQuery: String;
    cds: TDataSet;
    oDadosAfastamento: TObjectList<TUsuarioAfastamento_TOTVS_Entity>;
    lDemitido: Boolean;
begin
    cds := NIL;
    oDadosAfastamento := nil;
    LogWrite('VALIDACAO DE USUARIO DEMITIDO:');
    try
        try
            cQuery := 'SELECT USERID';
            cQuery := cQuery + ', NOME';
            cQuery := cQuery + ', PRIORIDADE';
            cQuery := cQuery + ', CODFOLHA';
            cQuery := cQuery + ', SUBSTRING(CODFOLHA, 3,6) as MATRICULA';
            cQuery := cQuery + ', EMPRESA';
            cQuery := cQuery + ' FROM SIATD10USER WITH(NOLOCK)';
            cQuery := cQuery + ' WHERE EMPRESA  = ' + QuotedStr(TFuncoes.EmpresaCodigo);
            cQuery := cQuery + ' AND D_E_L_E_T_ = ' + QuotedStr('');
            cQuery := cQuery + ' AND BLOQUEADO <> ' + QuotedStr('S');
            cQuery := cQuery + ' and PRIORIDADE NOT IN (''G'',''T'')';
            cQuery := cQuery + ' AND NOME NOT LIKE ''VENDAS%''';
            cQuery := cQuery + ' AND NOME NOT LIKE ''WORKFLOW%''';
            cQuery := cQuery + ' AND USERID NOT IN (''ANTONIO'',''ADEMIR'',''CLAUDIOWILLEMANN'',''JULIANO'',''ROBERTOCADASTRO'')';

            cds := TDAOGenericSimple.New.Select(cQuery);

            if cds = nil then
            begin
                LogWrite('@@ ERRO AO CONSULTAR PROCESSO PENDENTES');
                Exit;
            end;

            if cds.RecordCount <= 0 then
            begin
                LogWrite('@@ ERRO AO CONSULTAR PROCESSO PENDENTES');
                Exit;
            end;

            cds.First;
            while not cds.Eof do
            begin
                if SIATDWF.FStoped then
                    Exit;

                if cds.FieldByName('MATRICULA').AsString.trim.IsEmpty then
                begin
                    LogWrite('ERRO -> Sem matricula: ' + cds.FieldByName('USERID').AsString.trim);
                    // BloquearUsuario(cds.FieldByName('EMPRESA').AsString.trim, cds.FieldByName('USERID').AsString.trim, cds.FieldByName('NOME').AsString.trim,
                    // cds.FieldByName('MATRICULA').AsString.trim);
                end
                else
                begin
                    try
                        TSimpleRTTI<TUsuarioAfastamento_TOTVS_Entity>.New(nil).FreeLista(oDadosAfastamento);
                    except
                    end;
                    if TUsuarioAfastamente_TOTVS_Dao.New.Consultar(dmSistemas.FilialCodigo, cds.FieldByName('MATRICULA').AsString.trim, oDadosAfastamento) then
                    begin
                        if oDadosAfastamento <> nil then
                        begin
                            lDemitido := True;
                            for var i := 0 to oDadosAfastamento.Count - 1 do
                            begin
                                if oDadosAfastamento[i].sitFolha <> 'D' then
                                begin
                                    lDemitido := False;
                                    Break;
                                end;
                            end;

                            if lDemitido then
                            begin
                                BloquearUsuario(cds.FieldByName('EMPRESA').AsString.trim, cds.FieldByName('USERID').AsString.trim, cds.FieldByName('NOME').AsString.trim,
                                    cds.FieldByName('MATRICULA').AsString.trim);
                            end;
                        end
                        else
                        begin
                            LogWrite('ERRO -> Sem matricula: ' + cds.FieldByName('USERID').AsString.trim);
                        end;
                    end
                    else
                    begin
                        LogWrite('ERRO -> Sem matricula: ' + cds.FieldByName('USERID').AsString.trim);
                        // BloquearUsuario(cds.FieldByName('EMPRESA').AsString.trim, cds.FieldByName('USERID').AsString.trim, cds.FieldByName('NOME').AsString.trim,
                        // cds.FieldByName('MATRICULA').AsString.trim);
                    end;
                end;

                cds.Next;
            end;

        except
            on E: Exception do
        end;
    finally
        try
            if cds <> nil then
                cds.Destroy; // FreeAndNil(cds);
        except
        end;

        try
            TSimpleRTTI<TUsuarioAfastamento_TOTVS_Entity>.New(nil).FreeLista(oDadosAfastamento);
        except
        end;
    end;
end;

end.
