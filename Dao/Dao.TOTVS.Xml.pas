unit Dao.TOTVS.Xml;

interface

uses
    System.SysUtils,
    System.Generics.Collections,
    Entity.IntegracaoTOTVS_ZM8,
    dmSistema,
    Rest.Xml,
    System.TypInfo,
    Winapi.Windows,
    Winapi.Messages,
    System.Variants,
    System.Classes,
    Vcl.Graphics,
    Vcl.Controls,
    Vcl.Forms,
    Vcl.Dialogs,
    Vcl.StdCtrls,
    Entity.ClienteTOTVS_SA1_Xml,
    Entity.ProdutoTOTVS_SB1_Xml,
    Entity.ProdutoGrupoTributacaoTOTVS_ZLJ_Xml,
    Entity.ClienteAtividadeTOTVS_SZE_Xml,
    Entity.FuncionarioTOTVS_SRA_Xml,
    Entity.VendedorTOTVS_SA3_Xml,
    Entity.ProdutoComissaoAplicadaTOTVS_Z87_Xml;

type
    iDaoTotvsXml = interface
        ['{7205F8ED-F362-4C20-8D1A-BE58CDE9D616}']

        function Consultar_Registros_Alterados(var pList: TObjectList<TIntegracaoTOTVS_ZM8>): Boolean;

        function Alterar(pEntity: TIntegracaoTOTVS_ZM8; const alistFieldsForUpdate: TList<String>): Boolean;

        function Consultar_CLiente_SA1(var pList: TObjectList<TClienteTOTVS_SA1_Xml>; pCodigo, pLoja, pCPF_CNPJ, pNome: string; pRecnoIN: String = ''; pValidaDelet: Boolean = True;
            pValidaEndereEntrega: Boolean = True): Boolean;

        function Consultar_CLiente_Atividade_SZE(var pList: TObjectList<TClienteAtividade_TOTVS_SZE_Xml>; pCodigo, pNome: string; pRecnoIN: String = ''; pValidaDelet: Boolean = True): Boolean;

        function Consultar_Produto_SB1(var pList: TObjectList<TProdutoTOTVS_SB1_Xml>; pCodigo, pDescricao: string; pRecnoIN: String = ''; pValidaDelet: Boolean = True): Boolean;

        function Consultar_Produto_GrupoTributacao_ZLJ(var pList: TObjectList<TProdutoGrupoTributacaoTOTVS_ZLJ_Xml>; pUFOrigem, pUFDestino: string; pRecnoIN: String = '';
            pValidaDelet: Boolean = True): Boolean;

        function Consultar_Produto_ComissaoAplicada_Z87(var pList: TObjectList<TProdutoComissaoAplicadaTOTVS_Z87_Xml>; pCodigoCA, pPrzMedio, pPercValor: string; pRecnoIN: String = '';
            pValidaDelet: Boolean = True): Boolean;

        function Consultar_Funcionario_SRA(var pList: TObjectList<TFuncionario_TOTVS_SRA_Xml>; pFilial, pMatricula, pNome, pRecnoIN, pCodigoVendedor: String; pValidaDelet: Boolean = True): Boolean;

        function Consultar_Vendedor_SA3(var pList: TObjectList<TVendedor_TOTVS_SA3_Xml>; pCodigo, pNome, pNomeReduzido, pRecnoIN: String; pValidaDelet: Boolean = True): Boolean;
    end;

    TDaoTotvsXml = class(TInterfacedObject, iDaoTotvsXml)
        private
            function ClienteEnderecoDeEntregaValidar: String; overload;
        public
            constructor Create;
            destructor Destroy; override;
            class function New: iDaoTotvsXml;

            function Consultar_Registros_Alterados(var pList: TObjectList<TIntegracaoTOTVS_ZM8>): Boolean;
            function Alterar(pEntity: TIntegracaoTOTVS_ZM8; const alistFieldsForUpdate: TList<String>): Boolean;

            function Consultar_CLiente_SA1(var pList: TObjectList<TClienteTOTVS_SA1_Xml>; pCodigo, pLoja, pCPF_CNPJ, pNome: string; pRecnoIN: String = ''; pValidaDelet: Boolean = True;
                pValidaEndereEntrega: Boolean = True): Boolean;
            function Consultar_CLiente_Atividade_SZE(var pList: TObjectList<TClienteAtividade_TOTVS_SZE_Xml>; pCodigo, pNome: string; pRecnoIN: String = ''; pValidaDelet: Boolean = True): Boolean;

            function Consultar_Produto_SB1(var pList: TObjectList<TProdutoTOTVS_SB1_Xml>; pCodigo, pDescricao: string; pRecnoIN: String = ''; pValidaDelet: Boolean = True): Boolean;

            function Consultar_Produto_GrupoTributacao_ZLJ(var pList: TObjectList<TProdutoGrupoTributacaoTOTVS_ZLJ_Xml>; pUFOrigem, pUFDestino: string; pRecnoIN: String = '';
                pValidaDelet: Boolean = True): Boolean;

            function Consultar_Produto_ComissaoAplicada_Z87(var pList: TObjectList<TProdutoComissaoAplicadaTOTVS_Z87_Xml>; pCodigoCA, pPrzMedio, pPercValor: string; pRecnoIN: String = '';
                pValidaDelet: Boolean = True): Boolean;

            function Consultar_Funcionario_SRA(var pList: TObjectList<TFuncionario_TOTVS_SRA_Xml>; pFilial, pMatricula, pNome, pRecnoIN, pCodigoVendedor: String; pValidaDelet: Boolean = True)
                : Boolean;

            function Consultar_Vendedor_SA3(var pList: TObjectList<TVendedor_TOTVS_SA3_Xml>; pCodigo, pNome, pNomeReduzido, pRecnoIN: String; pValidaDelet: Boolean = True): Boolean;
    end;

implementation

{ TDaoTotvsXml }

uses SimpleRTTI, clsFuncoes, uCore;

function TDaoTotvsXml.Alterar(pEntity: TIntegracaoTOTVS_ZM8; const alistFieldsForUpdate: TList<String>): Boolean;
begin
    Result := False;
    try
        try
            if TRestXml<TIntegracaoTOTVS_ZM8>.New.Alterar(pEntity, alistFieldsForUpdate) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + 'TDaoTotvsXml.Alterar - ERRO');
                try
                    if pEntity <> nil then
                        LogWrite(TSimpleRTTI<TIntegracaoTOTVS_ZM8>.New(pEntity).EntityToString(pEntity));
                except
                    on E: Exception do
                end;
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

function TDaoTotvsXml.ClienteEnderecoDeEntregaValidar: String;
begin
    Result := ' AND A1_XENDENT <> ''S'' ';
end;

function TDaoTotvsXml.Consultar_CLiente_Atividade_SZE(var pList: TObjectList<TClienteAtividade_TOTVS_SZE_Xml>; pCodigo, pNome: string; pRecnoIN: String = ''; pValidaDelet: Boolean = True): Boolean;
var
    cQuery: String;
    oEntity: TClienteAtividade_TOTVS_SZE_Xml;
    cOrderBy: String;
begin
    Result := False;
    cQuery := '';
    oEntity := nil;
    try
        try
            TSimpleRTTI<TClienteAtividade_TOTVS_SZE_Xml>.New(oEntity).Select(cQuery, 5000, False, True);

            if cQuery.Trim.IsEmpty then
                Exit;

            TSimpleRTTI<TClienteAtividade_TOTVS_SZE_Xml>.New(oEntity).OrderBy(cOrderBy);

            cQuery := cQuery + ' WHERE ZE_FILIAL = ''''';

            if pCodigo <> '' then
                cQuery := cQuery + ' AND ZE_CODIGO = ''' + pCodigo + '''';

            if pNome <> '' then
                cQuery := cQuery + ' AND ZE_ATIVIDA LIKE ''' + pNome + '%''';

            if pRecnoIN <> '' then
                cQuery := cQuery + ' AND R_E_C_N_O_ IN (' + pRecnoIN + ')';

            if pValidaDelet then
                cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';

            if cOrderBy.Trim <> '' then
                cQuery := cQuery + ' ORDER BY ' + cOrderBy;

            if TRestXml<TClienteAtividade_TOTVS_SZE_Xml>.New.Consultar(cQuery, pList) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Consultar_CLiente_Atividade_SZE - ERRO');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

function TDaoTotvsXml.Consultar_CLiente_SA1(var pList: TObjectList<TClienteTOTVS_SA1_Xml>; pCodigo, pLoja, pCPF_CNPJ, pNome: string; pRecnoIN: String = ''; pValidaDelet: Boolean = True;
    pValidaEndereEntrega: Boolean = True): Boolean;
var
    cQuery: String;
    oEntity: TClienteTOTVS_SA1_Xml;
    cOrderBy: String;
begin
    Result := False;
    cQuery := '';
    oEntity := nil;
    try
        try
            TSimpleRTTI<TClienteTOTVS_SA1_Xml>.New(oEntity).Select(cQuery, 5000, False, True);

            if cQuery.Trim.IsEmpty then
                Exit;

            TSimpleRTTI<TClienteTOTVS_SA1_Xml>.New(oEntity).OrderBy(cOrderBy);

            cQuery := cQuery + ' WHERE A1_FILIAL = ''''';

            if pCodigo <> '' then
            begin
                cQuery := cQuery + ' AND A1_COD = ''' + pCodigo + '''';
                if pLoja <> '' then
                    cQuery := cQuery + ' AND A1_LOJA = ''' + pLoja + '''';
            end
            else if pNome <> '' then
            begin
                cQuery := cQuery + ' AND A1_NOME LIKE ''' + pNome + '%''';
            end
            else if pCPF_CNPJ <> '' then
            begin
                cQuery := cQuery + ' AND A1_CGC LIKE ''' + pCPF_CNPJ + '%''';
            end;

            if pRecnoIN <> '' then
                cQuery := cQuery + ' AND R_E_C_N_O_ IN (' + pRecnoIN + ')';

            if pValidaDelet then
                cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';

            if pValidaEndereEntrega then
                cQuery := cQuery + Self.ClienteEnderecoDeEntregaValidar;

            if cOrderBy.Trim <> '' then
                cQuery := cQuery + ' ORDER BY ' + cOrderBy;

            if TRestXml<TClienteTOTVS_SA1_Xml>.New.Consultar(cQuery, pList) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + 'Consultar_CLiente_SA1 - ERRO');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

function TDaoTotvsXml.Consultar_Funcionario_SRA(var pList: TObjectList<TFuncionario_TOTVS_SRA_Xml>; pFilial, pMatricula, pNome, pRecnoIN, pCodigoVendedor: String; pValidaDelet: Boolean): Boolean;
var
    cQuery: String;
    oEntity: TFuncionario_TOTVS_SRA_Xml;
    cOrderBy: String;
begin
    Result := False;
    cQuery := '';
    oEntity := nil;
    try
        try
            TSimpleRTTI<TFuncionario_TOTVS_SRA_Xml>.New(oEntity).Select(cQuery, 5000, False, True);

            if cQuery.Trim.IsEmpty then
                Exit;

            TSimpleRTTI<TFuncionario_TOTVS_SRA_Xml>.New(oEntity).OrderBy(cOrderBy);

            cQuery := cQuery + ' WHERE';

            if pFilial = '' then
                cQuery := cQuery + ' RA_FILIAL >= '''''
            else
                cQuery := cQuery + ' RA_FILIAL = ''' + pFilial + '''';

            if pCodigoVendedor <> '' then
            begin
                cQuery := cQuery + ' AND RA_VEND = ''' + pCodigoVendedor + '''';
                cQuery := cQuery + ' AND RA_SITFOLH <> ''D''';
            end;

            if pMatricula = '' then
            begin
                if pNome <> '' then
                    cQuery := cQuery + ' AND RA_NOME LIKE ''' + pNome + '%''';
            end
            else
            begin
                cQuery := cQuery + ' AND RA_MAT = ''' + pMatricula + '''';
            end;

            if pRecnoIN <> '' then
                cQuery := cQuery + ' AND R_E_C_N_O_ IN (' + pRecnoIN + ')';

            if pValidaDelet then
                cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';

            if cOrderBy.Trim <> '' then
                cQuery := cQuery + ' ORDER BY ' + cOrderBy;

            if TRestXml<TFuncionario_TOTVS_SRA_Xml>.New.Consultar(cQuery, pList) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Consultar_Funcionario_SRA - ERRO');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

function TDaoTotvsXml.Consultar_Produto_ComissaoAplicada_Z87(var pList: TObjectList<TProdutoComissaoAplicadaTOTVS_Z87_Xml>; pCodigoCA, pPrzMedio, pPercValor, pRecnoIN: String;
    pValidaDelet: Boolean): Boolean;
var
    cQuery: String;
    oEntity: TProdutoComissaoAplicadaTOTVS_Z87_Xml;
    cOrderBy: String;
begin
    Result := False;
    cQuery := '';
    oEntity := nil;
    try
        try
            TSimpleRTTI<TProdutoComissaoAplicadaTOTVS_Z87_Xml>.New(oEntity).Select(cQuery, 5000, False, True);

            if cQuery.Trim.IsEmpty then
                Exit;

            TSimpleRTTI<TProdutoComissaoAplicadaTOTVS_Z87_Xml>.New(oEntity).OrderBy(cOrderBy);

            cQuery := cQuery + ' WHERE Z87_FILIAL = ''''';

            if pRecnoIN = '' then
            begin
                cQuery := cQuery + ' AND Z87_NUMERO = ''' + pCodigoCA + '''';
                cQuery := cQuery + ' AND (Z87_PZINIC <= ' + TFuncoes.NumerosGravar(pPrzMedio, '.');
                cQuery := cQuery + ' AND Z87_PZFIM >= ' + TFuncoes.NumerosGravar(pPrzMedio, '.') + ')';
                cQuery := cQuery + ' AND (Z87_VLINIC <= ' + TFuncoes.NumerosGravar(pPercValor, '.');
                cQuery := cQuery + ' AND Z87_VLFIM >= ' + TFuncoes.NumerosGravar(pPercValor, '.') + ')';
            end
            else
            begin
                cQuery := cQuery + ' AND R_E_C_N_O_ IN (' + pRecnoIN + ')';
            end;

            if pValidaDelet then
                cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';

            if cOrderBy.Trim <> '' then
                cQuery := cQuery + ' ORDER BY ' + cOrderBy;

            if TRestXml<TProdutoComissaoAplicadaTOTVS_Z87_Xml>.New.Consultar(cQuery, pList) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Consultar_Produto_ComissaoAplicada_Z87 - ERRO');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

function TDaoTotvsXml.Consultar_Produto_GrupoTributacao_ZLJ(var pList: TObjectList<TProdutoGrupoTributacaoTOTVS_ZLJ_Xml>; pUFOrigem, pUFDestino, pRecnoIN: String; pValidaDelet: Boolean): Boolean;
var
    cQuery: String;
    oEntity: TProdutoGrupoTributacaoTOTVS_ZLJ_Xml;
    cOrderBy: String;
begin
    Result := False;
    cQuery := '';
    oEntity := nil;
    try
        try
            TSimpleRTTI<TProdutoGrupoTributacaoTOTVS_ZLJ_Xml>.New(oEntity).Select(cQuery, 5000, False, True);

            if cQuery.Trim.IsEmpty then
                Exit;

            TSimpleRTTI<TProdutoGrupoTributacaoTOTVS_ZLJ_Xml>.New(oEntity).OrderBy(cOrderBy);

            cQuery := cQuery + ' WHERE ZLJ_FILIAL = ''''';

            if pUFOrigem <> '' then
                cQuery := cQuery + ' AND ZLJ_UF = ''' + pUFOrigem + '''';

            if pUFDestino <> '' then
                cQuery := cQuery + ' AND ZLJ_UFDEST = ''' + pUFDestino + '''';

            if pRecnoIN <> '' then
                cQuery := cQuery + ' AND R_E_C_N_O_ IN (' + pRecnoIN + ')';

            if pValidaDelet then
                cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';

            if cOrderBy.Trim <> '' then
                cQuery := cQuery + ' ORDER BY ' + cOrderBy;

            if TRestXml<TProdutoGrupoTributacaoTOTVS_ZLJ_Xml>.New.Consultar(cQuery, pList) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Consultar_Produto_GrupoTributacao_ZLJ - ERRO');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

function TDaoTotvsXml.Consultar_Produto_SB1(var pList: TObjectList<TProdutoTOTVS_SB1_Xml>; pCodigo, pDescricao, pRecnoIN: String; pValidaDelet: Boolean): Boolean;
var
    cQuery: String;
    oEntity: TProdutoTOTVS_SB1_Xml;
    cOrderBy: String;
begin
    Result := False;
    cQuery := '';
    oEntity := nil;
    try
        try
            TSimpleRTTI<TProdutoTOTVS_SB1_Xml>.New(oEntity).Select(cQuery, 5000, False, True);

            if cQuery.Trim.IsEmpty then
                Exit;

            TSimpleRTTI<TProdutoTOTVS_SB1_Xml>.New(oEntity).OrderBy(cOrderBy);

            cQuery := cQuery + ' WHERE B1_FILIAL = ''''';

            if pCodigo <> '' then
            begin
                if Length(Trim(pCodigo)) = 6 then
                    cQuery := cQuery + ' AND B1_COD = ''' + pCodigo + ''''
                else
                begin
                    cQuery := cQuery + ' AND B1_COD IN (select LK_CODIGO from SLK' + dmSistemas.EmpresaCodigo + '0 ' + //
                        ' WHERE LK_FILIAL = ''''' + //
                        ' AND LK_CODBAR = ''' + pCodigo + '''' + //
                        ' AND D_E_L_E_T_ = '''')';
                end;
            end
            else if pDescricao <> '' then
            begin
                cQuery := cQuery + ' AND B1_DESC LIKE ''' + pDescricao + '%''';
            end;

            if pRecnoIN <> '' then
                cQuery := cQuery + ' AND R_E_C_N_O_ IN (' + pRecnoIN + ')';

            if pValidaDelet then
                cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';

            if cOrderBy.Trim <> '' then
                cQuery := cQuery + ' ORDER BY ' + cOrderBy;

            if TRestXml<TProdutoTOTVS_SB1_Xml>.New.Consultar(cQuery, pList) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Consultar_Produto_SB1 - ERRO');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

function TDaoTotvsXml.Consultar_Registros_Alterados(var pList: TObjectList<TIntegracaoTOTVS_ZM8>): Boolean;
var
    cQuery: String;
    oEntity: TIntegracaoTOTVS_ZM8;
    cOrderBy: String;
begin
    Result := False;
    cQuery := '';
    oEntity := nil;
    try
        try
            TSimpleRTTI<TIntegracaoTOTVS_ZM8>.New(oEntity).Select(cQuery, 5000, False);

            if cQuery.Trim.IsEmpty then
                Exit;

            TSimpleRTTI<TIntegracaoTOTVS_ZM8>.New(oEntity).OrderBy(cOrderBy);

            cQuery := cQuery + ' WHERE ZM8_FILIAL >= ''''';
            cQuery := cQuery + ' AND ZM8_SITUA = ''RX''';
            cQuery := cQuery + ' ORDER BY ' + cOrderBy;

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite('Query para consulta generica XML:');
                LogWrite(cQuery);
            end;

            if TRestXml<TIntegracaoTOTVS_ZM8>.New.Consultar(cQuery, pList) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + 'TDaoTotvsXml.Consultar_Registros_Alterados - ERRO');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

function TDaoTotvsXml.Consultar_Vendedor_SA3(var pList: TObjectList<TVendedor_TOTVS_SA3_Xml>; pCodigo, pNome, pNomeReduzido, pRecnoIN: String; pValidaDelet: Boolean): Boolean;
var
    cQuery: String;
    oEntity: TVendedor_TOTVS_SA3_Xml;
    cOrderBy: String;
begin
    Result := False;
    cQuery := '';
    oEntity := nil;
    try
        try
            TSimpleRTTI<TVendedor_TOTVS_SA3_Xml>.New(oEntity).Select(cQuery, 5000, False, True);

            if cQuery.Trim.IsEmpty then
                Exit;

            TSimpleRTTI<TVendedor_TOTVS_SA3_Xml>.New(oEntity).OrderBy(cOrderBy);

            cQuery := cQuery + ' WHERE A3_FILIAL = ''''';

            if pCodigo <> '' then
                cQuery := cQuery + ' AND A3_COD = ''' + pCodigo + '''';

            if pNome <> '' then
                cQuery := cQuery + ' AND A3_NOME LIKE ''' + pNome + '%''';

            if pNomeReduzido <> '' then
                cQuery := cQuery + ' AND A3_NREDUZ LIKE ''' + pNomeReduzido + '%''';

            if pRecnoIN <> '' then
                cQuery := cQuery + ' AND R_E_C_N_O_ IN (' + pRecnoIN + ')';

            if pValidaDelet then
                cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';

            if cOrderBy.Trim <> '' then
                cQuery := cQuery + ' ORDER BY ' + cOrderBy;

            if TRestXml<TVendedor_TOTVS_SA3_Xml>.New.Consultar(cQuery, pList) = False then
                Exit;

            Result := True;

        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.Consultar_Vendedor_SA3 - ERRO');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            if oEntity <> nil then
                FreeAndNil(oEntity);
        except
        end;
    end;
end;

constructor TDaoTotvsXml.Create;
begin

end;

destructor TDaoTotvsXml.Destroy;
begin

    inherited;
end;

class function TDaoTotvsXml.New: iDaoTotvsXml;
begin
    Result := Self.Create;
end;

end.
