program SIATDWORKFLOW;

{$ifdef DEBUG}
{$APPTYPE GUI}
{$endif}

uses
  Vcl.SvcMgr,
  {$IFDEF DEBUG}
  Vcl.Forms,
  {$ENDIF }
  uServico in 'uServico.pas' {SIATDWF: TService},
  uTelaDebug in 'uTelaDebug.pas' {fTelaDebug},
  uCore in 'Lib\uCore.pas',
  uConfiguracao in 'Lib\uConfiguracao.pas',
  Workflow.Rule in 'Rule\Workflow.Rule.pas',
  Model.Connection in 'Connection\Model.Connection.pas',
  uCriptografia in 'Lib\uCriptografia.pas',
  clsEnumeradores in 'Lib\clsEnumeradores.pas',
  clsFuncoes in 'Lib\clsFuncoes.pas',
  DataSetConverter4D.Impl in 'Componentes\DataSetConverter4D.Impl.pas',
  DataSetConverter4D in 'Componentes\DataSetConverter4D.pas',
  DataSetConverter4D.Util in 'Componentes\DataSetConverter4D.Util.pas',
  Model.DaoGeneric in 'Componentes\Model.DaoGeneric.pas',
  SimpleDAO in 'Componentes\SimpleDAO.pas',
  SimpleDAOSQLAttribute in 'Componentes\SimpleDAOSQLAttribute.pas',
  SimpleInterface in 'Componentes\SimpleInterface.pas',
  SimpleQueryFiredac in 'Componentes\SimpleQueryFiredac.pas',
  SimpleRTTI in 'Componentes\SimpleRTTI.pas',
  SimpleSQL in 'Componentes\SimpleSQL.pas',
  Entity.Workflow.Tarefas in 'Tabelas\Entity.Workflow.Tarefas.pas',
  dmSistema in 'DataModule\dmSistema.pas' {dmSistemas: TDataModule},
  Util.Workflow in 'Util\Util.Workflow.pas',
  Dao.Workflow in 'Dao\Dao.Workflow.pas',
  SIATD.Controller in 'Tabelas\SIATD.Controller.pas',
  Entity.Email.FilaEnvio in 'Tabelas\Entity.Email.FilaEnvio.pas',
  Dao.Email.FilaEnvio in 'Dao\Dao.Email.FilaEnvio.pas',
  Entity.IntegracaoTOTVS_ZM8 in 'Tabelas\Entity.IntegracaoTOTVS_ZM8.pas',
  Dao.TOTVS.Xml in 'Dao\Dao.TOTVS.Xml.pas',
  Rest.XML in 'NetWork\Rest.XML.pas',
  Lib.XmlToJson in 'Lib\Lib.XmlToJson.pas',
  Entity.ClienteTOTVS_SA1_Xml in 'Tabelas\Entity.ClienteTOTVS_SA1_Xml.pas',
  Entity.ClienteSIATD_ZM1 in 'Tabelas\Entity.ClienteSIATD_ZM1.pas',
  Dao.Cliente_ZM1 in 'Dao\Dao.Cliente_ZM1.pas',
  Lib.Email in 'Lib\Lib.Email.pas',
  Entity.ProdutoTOTVS_SB1_Xml in 'Tabelas\Entity.ProdutoTOTVS_SB1_Xml.pas',
  Entity.ProdutoSIATD_ZM0 in 'Tabelas\Entity.ProdutoSIATD_ZM0.pas',
  Dao.Produto_ZM0 in 'Dao\Dao.Produto_ZM0.pas',
  Entity.ClienteAtividadeSIATD_ZM2 in 'Tabelas\Entity.ClienteAtividadeSIATD_ZM2.pas',
  Entity.ClienteAtividadeTOTVS_SZE_Xml in 'Tabelas\Entity.ClienteAtividadeTOTVS_SZE_Xml.pas',
  Dao.Cliente_Atividade_ZM2 in 'Dao\Dao.Cliente_Atividade_ZM2.pas',
  Dao.Funcionario_ZM3 in 'Dao\Dao.Funcionario_ZM3.pas',
  Entity.FuncionarioSIATD_ZM3 in 'Tabelas\Entity.FuncionarioSIATD_ZM3.pas',
  Entity.FuncionarioTOTVS_SRA_Xml in 'Tabelas\Entity.FuncionarioTOTVS_SRA_Xml.pas',
  Dao.Vendedor_ZM4 in 'Dao\Dao.Vendedor_ZM4.pas',
  Entity.VendedorSIATD_ZM4 in 'Tabelas\Entity.VendedorSIATD_ZM4.pas',
  Entity.VendedorTOTVS_SA3_Xml in 'Tabelas\Entity.VendedorTOTVS_SA3_Xml.pas',
  Dao.Produto_GrupoTributacao_ZM6 in 'Dao\Dao.Produto_GrupoTributacao_ZM6.pas',
  Dao.Produto_RegraComissaoAplicada_ZM7 in 'Dao\Dao.Produto_RegraComissaoAplicada_ZM7.pas',
  Entity.ProdutoComissaoAplicadaTOTVS_Z87_Xml in 'Tabelas\Entity.ProdutoComissaoAplicadaTOTVS_Z87_Xml.pas',
  Entity.ProdutoGrupoTributacaoSIATD_ZM6 in 'Tabelas\Entity.ProdutoGrupoTributacaoSIATD_ZM6.pas',
  Entity.ProdutoGrupoTributacaoTOTVS_ZLJ_Xml in 'Tabelas\Entity.ProdutoGrupoTributacaoTOTVS_ZLJ_Xml.pas',
  Entity.ProdutoRegraComissaoAplicadaSIATD_ZM7 in 'Tabelas\Entity.ProdutoRegraComissaoAplicadaSIATD_ZM7.pas',
  Dao.EmpresaFilial_SIATDEMPRESA in 'Dao\Dao.EmpresaFilial_SIATDEMPRESA.pas',
  Entity.EmpresaFilial_SIATD in 'Tabelas\Entity.EmpresaFilial_SIATD.pas',
  Dao.OrcamentoCabecalho_SIATD_SZ3 in 'Dao\Dao.OrcamentoCabecalho_SIATD_SZ3.pas',
  Entity.OrcamentoControleIntegracao_TOTVS_Z80 in 'Tabelas\Entity.OrcamentoControleIntegracao_TOTVS_Z80.pas',
  Dao.Orcamento_ControleIntegracao_TOTVS_Z80 in 'Dao\Dao.Orcamento_ControleIntegracao_TOTVS_Z80.pas',
  Entity.Rest.Json in 'NetWork\Entity.Rest.Json.pas',
  Rest.JsonSIATD in 'NetWork\Rest.JsonSIATD.pas',
  ApiGeneric in 'NetWork\ApiGeneric.pas',
  Api.Entity.Request in 'NetWork\Api.Entity.Request.pas',
  Lib.Rest.Json_TOTVS in 'Lib\Lib.Rest.Json_TOTVS.pas',
  Entity.OrcamentoCabecalho_SIATD_SZ3 in 'Tabelas\Entity.OrcamentoCabecalho_SIATD_SZ3.pas',
  Entity.LinkPagDados_SIATD_ZMF in 'Tabelas\Entity.LinkPagDados_SIATD_ZMF.pas',
  Dao.LinkPagDados_SIATD_ZMF in 'Dao\Dao.LinkPagDados_SIATD_ZMF.pas',
  LinkPag.Rule in 'Rule\LinkPag.Rule.pas',
  SimpleRTTIHelper in 'Componentes\SimpleRTTIHelper.pas',
  uUtilsTernary in 'Lib\uUtilsTernary.pas',
  Util_Json in '..\..\Fontes\WEBSERVICE\TOTVSJSON\Util_Json.pas',
  LinkPagSIATDRest_Dao in 'Dao\LinkPagSIATDRest_Dao.pas',
  SimpleAttributes in 'Componentes\SimpleAttributes.pas',
  UsuarioAfastamente_TOTVS_Entity in 'Tabelas\UsuarioAfastamente_TOTVS_Entity.pas',
  UsuarioAfastamente_TOTVS_Dao in 'Dao\UsuarioAfastamente_TOTVS_Dao.pas',
  lib.uEmailOffice365 in 'Lib\lib.uEmailOffice365.pas';

{$R *.RES}

begin
    // Windows 2003 Server requires StartServiceCtrlDispatcher to be
    // called before CoRegisterClassObject, which can be called indirectly
    // by Application.Initialize. TServiceApplication.DelayInitialize allows
    // Application.Initialize to be called from TService.Main (after
    // StartServiceCtrlDispatcher has been called).
    //
    // Delayed initialization of the Application object may affect
    // events which then occur prior to initialization, such as
    // TService.OnCreate. It is only recommended if the ServiceApplication
    // registers a class object with OLE and is intended for use with
    // Windows 2003 Server.
    //
    // Application.DelayInitialize := True;
    //
    // Se estiver debugando dentro da IDE, DebugHook <> 0
{$IFDEF DEBUG}
    ReportMemoryLeaksOnShutdown := True;
    Application.Initialize;
    Application.CreateForm(TdmSistemas, dmSistemas);
  SIATDWF := TSIATDWF.Create(nil);
    Application.CreateForm(TfTelaDebug, fTelaDebug);
    Application.Run;
{$ELSE}
    if not Application.DelayInitialize or Application.Installing then
        Application.Initialize;
    Application.CreateForm(TdmSistemas, dmSistemas);
  Application.CreateForm(TSIATDWF, SIATDWF);
  Application.Run;
{$ENDIF}

end.
