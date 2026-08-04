unit clsFuncoes;

interface

uses
    System.SysUtils,
    System.StrUtils,
    System.Generics.Collections,
    System.Math,
    clsEnumeradores,
    System.JSON,
    IdWinsock2;

type
    TFuncoes = class
        private
        public
            class function EmpresaCodigo: String;

            // class function FilialCodigo: String;
            // class function FilialSistema: String;

            class function TextoReplace(pTexto, pCaracter: String; pCaracterPor: String = ''): String;
            class function TextoReplicar(Quantidade: integer; Caracter: string): string;
            class function TextoCopiar(pString: WideString; Posicao: integer; Separador: string): WideString;

            class function Criptografa(pValor: string; pTipo: TCriptografa): string;

            class function Enter(pQuantidade: integer = 2): Variant;

            class function NumerosGravar(Valor: string; Separador: string = '.'): string;
            class Function NumerosFormatar(Valor: Extended; Decimal: integer): String;
            class function NumeroArredondar(Valor: Double; Dec: integer): Double;

            class function DataFormatar(Valor: string; Formato: TDataFormatos): string;
            class function DataAtual(pParaString: Boolean): String; overload;
            class function DataAtual(pSomarDias: integer): String; overload;
            class function DataSomar(cData1_ddmmaaaaa: string; nDias: integer): string; // Incrementa datas IncrementaData

            class function HoraAtual: String;

            { Pega o valor de um parametro do sistema tabela SIATD_S14 }
            class function ParametroValor(pFilial, pNomeParametro: string; pValorDefaut: string = ''): string;

            class function JsonToObject(pJson: String): TJSONObject;
            class function GetForFieldValue(pjObj: TJSONObject; field: String): string; overload;
            class function GetForFieldValue(pJson: String; field: String): String; overload;
            class function GetForFieldValue(pjObj: TJSONObject; field: String; var pEncontrouCampo: Boolean): String; overload;

            class procedure GravaLogUsuario(pRotina, pDescrilog_1, pDescrilog_2, pFilial, pNumeroOrc_Doc, pSerie, pCodLoja_codCliente: string);
            class function PegaNomeMaquina: String;
            class function Getip: string;

            class function LinkPag_Ativo(pFilial: String): Boolean;

            class function PegaTabela(pAlias: String; pComWithNolock: TWithNolock = SemWithNolock; pComAlias: Boolean = false): String;

            class function PegaFormasPagamentoComRestricao(pParaQuery: Boolean = True): String;

            class procedure MensagemErro(pMensagem: String);

            { API REST TOTVS/Protheus }
            class function UsuarioSenhaRest(var pUsuario: string; var pSenha: string): boolean;
    end;

implementation

uses
    System.Classes,
    Data.DB,
    Model.DaoGeneric,
    Vcl.Forms,
    Winapi.Windows,
    Vcl.Graphics,
    Vcl.StdCtrls,
    System.Rtti,
    System.DateUtils,
    Data.Win.ADODB,
    Winapi.WinSock,
    Vcl.Controls,
    Vcl.Grids,
    uCriptografia,
    uCore,
    //uServico,
    dmSistema;

{ TFuncoes }

class function TFuncoes.Criptografa(pValor: string; pTipo: TCriptografa): string;
begin
    Result := '';
    // -> Criptografa
    if pTipo = crCriptografar then
    begin
        Result := Criptografar(pValor);
    end
    else
    // -> Decriptografa
    begin
        Result := DesCriptografar(pValor);
    end;

end;

class function TFuncoes.DataAtual(pSomarDias: integer): String;
var
    cQuery: String;
    cds: TDataSet;
begin
    try
        try
            Result := '';

            cQuery := 'DECLARE @DIASSOMAR INT = ' + IntToStr(pSomarDias);
            cQuery := cQuery + ' SELECT';
            cQuery := cQuery + ' RIGHT(''00'' + CONVERT(VARCHAR, DAY(DATAHORA)), 2)';
            cQuery := cQuery + ' + RIGHT(''00'' + CONVERT(VARCHAR, MONTH(DATAHORA)), 2)';
            cQuery := cQuery + ' + CONVERT(VARCHAR, YEAR(DATAHORA)) AS DATAATUAL';
            cQuery := cQuery + ' FROM (SELECT GETDATE()+(@DIASSOMAR) AS DATAHORA ) T';
            cQuery := cQuery + ' OPTION (RECOMPILE)';

            cds := TDAOGenericSimple.New.Select(cQuery);

            if cds <> nil then
                Result := cds.FieldByName('DATAATUAL').AsString;

        except
            on E: Exception do
            begin
                // raise Exception.Create(E.Message);
                LogWriteLinhaInicio();
                LogWrite(Self.QualifiedClassName + '.DataAutal');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        // if cds <> nil then
        // FreeAndNil(cds);
    end;
end;

class function TFuncoes.DataAtual(pParaString: Boolean): String;
var
    cQuery, cAux, cDia, cMes, cAno: String;
    cds: TDataSet;
begin
    try
        try
            cQuery := 'SELECT YEAR(GETDATE()) AS ANO, MONTH(GETDATE()) AS MES, DAY((GETDATE())) AS DIA';

            cds := TDAOGenericSimple.New.Select(cQuery);

            if cds = nil then
                raise Exception.Create('Erro ao pegar data atual!');

            cAux := '0' + cds.FieldByName('DIA').AsString;
            cDia := RightStr(Trim(cAux), 2);
            cAux := '0' + cds.FieldByName('MES').AsString;
            cMes := RightStr(Trim(cAux), 2);
            cAno := cds.FieldByName('ANO').AsString;
            Result := cDia + cMes + cAno;

            if Result <> '' then
                if pParaString then
                    Result := TFuncoes.DataFormatar(Result, df_DataParaString);
        except
            on E: Exception do
            begin
                // raise Exception.Create(E.Message);
                LogWriteLinhaInicio();
                LogWrite(Self.QualifiedClassName + '.DataAutal');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            // if cds <> nil then
            // cds.Destroy;
            // FreeandNil(cds);
        except
        end;
    end;
end;

class function TFuncoes.DataFormatar(Valor: string; Formato: TDataFormatos): string;
begin
    try
        if Length(Trim(Valor)) > 0 then
        begin

            Valor := StringReplace(Valor, '/', '', [rfReplaceAll, rfIgnoreCase]);
            Valor := StringReplace(Valor, '\', '', [rfReplaceAll, rfIgnoreCase]);
            Valor := StringReplace(Valor, '-', '', [rfReplaceAll, rfIgnoreCase]);

            case Formato of
                { Data formato String TOTVS para data DDMMAAAA }
                df_StringParaData:
                    Result := Copy(Valor, 7, 2) + Copy(Valor, 5, 2) + Copy(Valor, 1, 4);
                { Data formato String TOTVS para data formatada DD/MM/AAAA }
                df_StringParaDataFormatada:
                    Result := Copy(Valor, 7, 2) + '/' + Copy(Valor, 5, 2) + '/' + Copy(Valor, 1, 4);
                { Data DDMMAAAA para formato string do TOTVS }
                df_DataParaString:
                    Result := Copy(Valor, 5, 4) + Copy(Valor, 3, 2) + Copy(Valor, 1, 2);
                df_DataSemBarras:
                    Result := Valor;
                { Data DDMMAAAA para Data formatada DD/MM/AAAA }
                df_DataParaDataFormatada:
                    Result := Copy(Valor, 1, 2) + '/' + Copy(Valor, 3, 2) + '/' + Copy(Valor, 5, 4);
                df_DataParaStringComTracoAAAA_MM_DD:
                    Result := Copy(Valor, 5, 4) + '-' + Copy(Valor, 3, 2) + '-' + Copy(Valor, 1, 2);
            else
                Result := Valor;
            end;
        end
        else
            Result := Valor;
    except
        on E: Exception do
        begin
            // raise Exception.Create(E.Message);
            LogWriteLinhaInicio();
            LogWrite(Self.QualifiedClassName + '.DataFormatar');
            LogWrite(E.Message);
            LogWriteLinhaFinal;
        end;
    end;
end;

class function TFuncoes.DataSomar(cData1_ddmmaaaaa: string; nDias: integer): string;
var
    cRetorno: string;
    cDia, cMes, cAno: string;
    dDateTime: TDateTime;
begin
    Result := '';
    try
        dDateTime := StrToDate(Copy(cData1_ddmmaaaaa, 1, 2) + '/' + Copy(cData1_ddmmaaaaa, 3, 2) + '/' + Copy(cData1_ddmmaaaaa, 5, 4)) + (nDias);
        cDia := RightStr('00' + IntToStr(DayOf(dDateTime)), 2);
        cMes := RightStr('00' + IntToStr(MonthOf(dDateTime)), 2);
        cAno := RightStr('0000' + IntToStr(YearOf(dDateTime)), 4);
        cRetorno := cDia + cMes + cAno;
        Result := cRetorno;
    except
        on E: Exception do
        begin
            LogWriteLinhaInicio;
            LogWrite(Self.QualifiedClassName + '.DataSomar');
            LogWrite(E.Message);
            LogWriteLinhaFinal;
        end;
    end;
end;

class function TFuncoes.EmpresaCodigo: String;
begin
    Result := dmSistemas.FConfig.EmpresaStartCodigo;
end;

class function TFuncoes.Enter(pQuantidade: integer): Variant;
var
    i: integer;
begin
    Result := '';
    for i := 1 to pQuantidade do
        Result := Result + #13#10;
end;

// class function TFuncoes.FilialCodigo: String;
// begin
// Result := SIATDWF.FConfig.FilialStartCodigo;
// end;

// class function TFuncoes.FilialSistema: String;
// var
// oListaFilial: TObjectList<TEmpresaFilial_SIATD>;
// begin
// oListaFilial := nil;
// Result := '';
// try
// try
// if TDaoEmpresaFilial_SIATD.New.Get(oListaFilial, dmSistemas.EmpresaCodigo, '', True) then
// begin
// if oListaFilial <> nil then
// begin
// if oListaFilial.Items[0] <> nil then
// begin
// for var i := 0 to oListaFilial.Count - 1 do
// begin
// if oListaFilial.Items[i] <> nil then
// begin
// if Result.Trim = '' then
// Result := QuotedStr(oListaFilial.Items[i].FILIAL)
// else
// Result := Result + ',' + QuotedStr(oListaFilial.Items[i].FILIAL);
// end;
// end;
// end;
// end;
// end;
// except
// on E: Exception do
// begin
// LogWriteLinhaInicio;
// LogWrite(Self.QualifiedClassName + '.FilialSistema - ERRO');
// LogWrite(E.Message);
// LogWriteLinhaFinal;
// end;
// end;
// finally
// try
// if oListaFilial <> nil then
// begin
// FreeAndNil(oListaFilial);
// end;
// except
// end;
// end;
// end;

class function TFuncoes.GetForFieldValue(pjObj: TJSONObject; field: String): string;
    function TrataObjeto(JObj: TJSONObject): string;
    var
        i: integer;
        jPar: TJSONPair;
        jArr: TJSONArray;
    begin
        Result := '';
        for i := 0 to JObj.Count - 1 do
        begin
            // jPar := JObj.Get(i);
            jPar := JObj.Pairs[i];

            // ShowMessage(jPar.JsonString.Value + TFuncoes.Enter + jPar.JsonValue.Value);
            //
            if jPar.JSONValue Is TJSONObject then
            begin
                if (sametext(Trim(jPar.JsonString.Value), field)) then
                    Result := (jPar.JSONValue As TJSONObject).ToJSON // pJObj.Get(field).JsonValue.Value //jObj.GetValue(field).ToString
                else
                    Result := TrataObjeto((jPar.JSONValue As TJSONObject));
            end
            else if jPar.JSONValue Is TJSONArray then
            begin
                if sametext(Trim(jPar.JsonString.Value), field) then
                begin
                    jArr := (jPar.JSONValue as TJSONArray);
                    Result := jArr.ToString;
                end;
            end
            else if sametext(Trim(jPar.JsonString.Value), field) then
            begin
                Result := jPar.JSONValue.Value;
            end;

            if Result <> '' then
                Break;
        end;
    end;

begin
    Result := TrataObjeto(pjObj);
end;

class function TFuncoes.GetForFieldValue(pJson, field: String): String;
var
    JObj: TJSONObject;
    lAchouCampo: Boolean;
begin
    JObj := nil;
    try
        try
            JObj := TJSONObject.ParseJSONValue(TEncoding.UTF8.GetBytes(pJson), 0) as TJSONObject;

            Result := Self.GetForFieldValue(JObj, field, lAchouCampo);
        except
            Result := '';
        end;
    finally
        try
            if JObj <> nil then
                JObj.Destroy;
        except
        end;
    end;
end;

class function TFuncoes.GetForFieldValue(pjObj: TJSONObject; field: String; var pEncontrouCampo: Boolean): String;
    function TrataObjeto(JObj: TJSONObject; var pEncontrouCampo: Boolean): String;
    var
        jPar: TJSONPair;
        jArr: TJSONArray;
    begin
        try
            Result := '';
            for jPar in JObj do
            begin
                if jPar.JSONValue Is TJSONObject then
                begin
                    if (sametext(Trim(jPar.JsonString.Value), field)) then
                    begin
                        pEncontrouCampo := True;
                        Result := (jPar.JSONValue As TJSONObject).ToJSON;
                    end
                    else
                        Result := TrataObjeto((jPar.JSONValue As TJSONObject), pEncontrouCampo);
                end
                else if jPar.JSONValue Is TJSONArray then
                begin
                    if sametext(Trim(jPar.JsonString.Value), field) then
                    begin
                        pEncontrouCampo := True;
                        jArr := (jPar.JSONValue as TJSONArray);
                        Result := jArr.ToString;
                    end;
                end
                else if sametext(Trim(jPar.JsonString.Value), field) then
                begin
                    pEncontrouCampo := True;
                    Result := jPar.JSONValue.Value;
                end;

                if Result <> '' then
                    Break;
            end;
        finally
        end;
    end;

begin
    Result := TrataObjeto(pjObj, pEncontrouCampo);
end;

class function TFuncoes.Getip: string;
var
    WSAData: TWSAData;
    HostEnt: PHostEnt;
    HostName: array [0 .. 255] of AnsiChar;
begin
    try
        if WSAStartup($0202, WSAData) <> 0 then
            Exit('NOIP');

        // Pega o nome da máquina em ANSI
        if gethostname(HostName, SizeOf(HostName)) <> 0 then
            Exit('NOIP');

        // Obtém informações do host
        HostEnt := gethostbyname(HostName);
        if not Assigned(HostEnt) then
            Exit('NOIP');

        // Converte o endereço IP
        Result := Format('%d.%d.%d.%d', [Byte(HostEnt^.h_addr^[0]), Byte(HostEnt^.h_addr^[1]), Byte(HostEnt^.h_addr^[2]), Byte(HostEnt^.h_addr^[3])]);
    finally
        WSACleanup;
    end;
end;

class procedure TFuncoes.GravaLogUsuario(pRotina, pDescrilog_1, pDescrilog_2, pFilial, pNumeroOrc_Doc, pSerie, pCodLoja_codCliente: string);
var
    cQuery: string;
    cds: TDataSet;

    cUSERID: String;
    cWSNAME: String;
    cWSIP: String;
    cROTINA: String;
    cMODULO: String;
    cOCORRENCIA: String;
    cOCORRENCI1: String;
    cFILIAL: String;
    cDOC: String;
    cSERIE: String;
    cCLIFOR: String;
    cTIPO: String;
begin
    try
        try
            cUSERID := Copy(dmSistemas.UsuarioLogado, 1, 20);
            cWSNAME := Copy(Self.PegaNomeMaquina, 1, 20);
            cWSIP := Copy(Self.Getip, 1, 20);
            cROTINA := Copy(pRotina, 1, 30);
            cMODULO := Copy(dmSistemas.ModuloLogado, 1, 15);
            cOCORRENCIA := Copy(pDescrilog_1, 1, 500);
            cOCORRENCI1 := Copy(pDescrilog_2, 1, 500);
            cFILIAL := Copy(pFilial, 1, 2);
            cDOC := Copy(pNumeroOrc_Doc, 1, 15);
            cSERIE := Copy(pSerie, 1, 3);
            cCLIFOR := Copy(pCodLoja_codCliente, 1, 8);
            cTIPO := Copy('L', 1, 1);

            cQuery := 'DECLARE @UserID VARCHAR(20)';
            cQuery := cQuery + ' DECLARE @Rotina VARCHAR(30)';
            cQuery := cQuery + ' DECLARE @Modulo VARCHAR(15)';
            cQuery := cQuery + ' DECLARE @Ocorrencia VARCHAR(500)';
            cQuery := cQuery + ' DECLARE @Ocorrenci1 VARCHAR(500)';
            cQuery := cQuery + ' DECLARE @WsName VARCHAR(20)';
            cQuery := cQuery + ' DECLARE @WsIP VARCHAR(20)';
            cQuery := cQuery + ' DECLARE @FILIAL VARCHAR(02)';
            cQuery := cQuery + ' DECLARE @DOC VARCHAR(15)';
            cQuery := cQuery + ' DECLARE @SERIE VARCHAR(03)';
            cQuery := cQuery + ' DECLARE @CLIFOR VARCHAR(08)';
            cQuery := cQuery + ' DECLARE @TIPO VARCHAR(01)'; // -- E-> ERRO / I-> INCLUSAO / A-> ALTERACAO / D->DELECAO...';
            cQuery := cQuery + ' DECLARE @Aux VARCHAR(25)';
            cQuery := cQuery + ' DECLARE @DATA VARCHAR(8)';
            cQuery := cQuery + ' DECLARE @HORA VARCHAR(8)';

            cQuery := cQuery + ' SET @UserID = ''' + cUSERID + '''';
            cQuery := cQuery + ' SET @Rotina = ''' + cROTINA + '''';
            cQuery := cQuery + ' SET @Modulo = ''' + cMODULO + '''';
            cQuery := cQuery + ' SET @Ocorrencia = ' + QuotedStr(cOCORRENCIA);
            cQuery := cQuery + ' SET @Ocorrenci1 = ' + QuotedStr(cOCORRENCI1);
            cQuery := cQuery + ' SET @WsName = ''' + cWSNAME + '''';
            cQuery := cQuery + ' SET @WsIP = ''' + cWSIP + '''';
            cQuery := cQuery + ' SET @FILIAL = ''' + cFILIAL + '''';
            cQuery := cQuery + ' SET @DOC = ''' + cDOC + '''';
            cQuery := cQuery + ' SET @SERIE = ''' + cSERIE + '''';
            cQuery := cQuery + ' SET @CLIFOR = ''' + cCLIFOR + '''';
            cQuery := cQuery + ' SET @TIPO = ''' + cTIPO + ''''; // -- E-> ERRO / I-> INCLUSAO / A-> ALTERACAO / D->DELECAO...';

            cQuery := cQuery + ' DECLARE @RETORNO INT';
            cQuery := cQuery + ' BEGIN TRY';
            cQuery := cQuery + ' SET @RETORNO = 0';
            cQuery := cQuery + ' SET @Aux=(SELECT CONVERT(VARCHAR,GETDATE()))';
            cQuery := cQuery + ' IF @@ERROR <> 0';
            cQuery := cQuery + ' BEGIN';
            cQuery := cQuery + ' SET @RETORNO = 1';
            cQuery := cQuery + ' END';
            cQuery := cQuery + ' SET @HORA = SUBSTRING((SELECT CONVERT(VARCHAR, GETDATE(),108)),1,8)';
            cQuery := cQuery + ' IF @@ERROR <> 0';
            cQuery := cQuery + ' BEGIN';
            cQuery := cQuery + ' SET @RETORNO = 2';
            cQuery := cQuery + ' END';
            cQuery := cQuery + ' SET @DATA = SUBSTRING((SELECT CONVERT(VARCHAR, GETDATE(),112)),1,8)';
            cQuery := cQuery + ' IF @@ERROR <> 0';
            cQuery := cQuery + ' BEGIN';
            cQuery := cQuery + ' SET @RETORNO = 3';
            cQuery := cQuery + ' END';
            cQuery := cQuery +
                ' INSERT INTO SIATDLOGS(USERID,  WSNAME,  WSIP,  ROTINA,  MODULO,                 DATALOG,                   OCORRENCIA,                   OCORRENCI1, D_E_L_E_T_,  FILIAL,  DOC,  SERIE,  CLIFOR,  TIPO,  [DATA],  HORA)';
            cQuery := cQuery +
                ' VALUES(@UserID, @WsName, @WsIP, @Rotina, @Modulo,    SUBSTRING(@Aux,1,25), SUBSTRING(@Ocorrencia,1,500), SUBSTRING(@Ocorrenci1,1,500),         '''', @FILIAL, @DOC, @SERIE, @CLIFOR, @TIPO, @DATA, @HORA)';
            cQuery := cQuery + ' IF @@ERROR <> 0';
            cQuery := cQuery + ' BEGIN';
            cQuery := cQuery + ' SET @RETORNO = 4';
            cQuery := cQuery + ' END';
            cQuery := cQuery + ' END TRY';
            cQuery := cQuery + ' BEGIN CATCH';
            cQuery := cQuery + ' SET @RETORNO = 5';
            cQuery := cQuery + ' END CATCH';
            cQuery := cQuery + ' SELECT @RETORNO as RET';

            cds := TDAOGenericSimple.New.Select(cQuery);

            if cds = nil then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.GravaLogUsuario');
                LogWrite('Aviso de geração de Log.');
                LogWrite('Por alguma razão o log não foi gerado corretamente.');
                LogWrite('Comunique o suporte técnico.');
                LogWrite(cQuery);
                LogWriteLinhaFinal;
                Exit;
            end;

            if cds.FieldByName('RET').AsInteger <> 0 then
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.GravaLogUsuario');
                LogWrite('Aviso de geração de Log.');
                LogWrite('Por alguma razão o log não foi gerado corretamente.');
                LogWrite('Comunique o suporte técnico.');
                LogWrite(cQuery);
                LogWriteLinhaFinal;
                Exit;
            end;

            if dmSistemas.GravaLogRequisicoes then
            begin
                LogWrite(' ');
                LogWrite('SIATDLOGS');
                LogWrite('    USERID: ' + cUSERID);
                LogWrite('    WSNAME: ' + cWSNAME);
                LogWrite('    WSIP: ' + cWSIP);
                LogWrite('    ROTINA: ' + cROTINA);
                LogWrite('    MODULO: ' + cMODULO);
                LogWrite('    OCORRENCIA: ' + cOCORRENCIA);
                LogWrite('    OCORRENCI1: ' + cOCORRENCI1);
                LogWrite('    FILIAL: ' + cFILIAL);
                LogWrite('    DOC: ' + cDOC);
                LogWrite('    SERIE: ' + cSERIE);
                LogWrite('    CLIFOR: ' + cCLIFOR);
                LogWrite('    TIPO: ' + cTIPO);
                LogWrite(' ');
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.GravaLogUsuario');
                LogWrite(E.Message);
                LogWrite(cQuery);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

class function TFuncoes.HoraAtual: String;
var
    cQuery: string;
    cHora: string;
    cMinuto, cSegundo: string;
    cds: TDataSet;
begin
    try
        try
            cQuery := 'SELECT CONVERT(VARCHAR,DATEPART(hh, GETDATE())) as HORA, ' + 'CONVERT(VARCHAR,DATEPART(mi, getdate())) as MINUTO, ' + 'CONVERT(VARCHAR,DATEPART(ss, getdate())) AS SEGUNDO ';

            cds := TDAOGenericSimple.New.Select(cQuery);

            if cds = nil then
                raise Exception.Create('Erro ao consultar hora atual!'#13#10 + cQuery);

            cHora := RightStr('00' + Trim(cds.FieldByName('HORA').AsString), 2);
            cMinuto := RightStr('00' + Trim(cds.FieldByName('MINUTO').AsString), 2);
            cSegundo := RightStr('00' + Trim(cds.FieldByName('SEGUNDO').AsString), 2);
            Result := cHora + ':' + cMinuto + ':' + cSegundo;
        except
            on E: Exception do
            begin
                Result := 'ERRO';

                // raise Exception.Create(E.Message);
                LogWriteLinhaInicio();
                LogWrite(Self.QualifiedClassName + '.HoraAtual');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
        try
            // if cds <> nil then
            // cds.Destroy;
        except
        end;
    end;
end;

class function TFuncoes.JsonToObject(pJson: String): TJSONObject;
begin
    try
        Result := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(pJson), 0) as TJSONObject;
    except
        Result := nil;
    end;
end;

class function TFuncoes.LinkPag_Ativo(pFilial: String): Boolean;
begin
    Result := false;
    try
        try
            if TFuncoes.ParametroValor(pFilial, 'LINKPAG_ATIVO', 'N') = 'S' then
            begin
                Result := True;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite(Self.QualifiedClassName + '.LinkPag_Ativo - Erro ao vefilicar se o Link de pagamento esta ativo!');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally

    end;
end;

class procedure TFuncoes.MensagemErro(pMensagem: String);
begin
/////
end;

class function TFuncoes.NumeroArredondar(Valor: Double; Dec: integer): Double;
var
    cValor, cInt, cDec, cDecProxima: String;
    iPosicaoVirgula: integer;
begin
    if Valor <> 0 then
    begin
        try
            cValor := FloatToStr(Valor);

            if POS('E', UpperCase(cValor)) > 0 then
                Valor := SimpleRoundTo(Valor, (Dec * (-1)));
        except
            Valor := 0;
        end;
    end;

    // Converte o numero para string
    cValor := FloatToStr(Valor);
    // Pega a posição da virgula
    iPosicaoVirgula := POS(',', cValor);
    // Pega o valor inteiro
    cInt := Copy(cValor, 1, (iPosicaoVirgula - 1));
    // Pega o valor decimal
    if iPosicaoVirgula > 0 then
        cDec := Copy(cValor, (iPosicaoVirgula + 1), Length(cValor));

    // Só converte se tiver valor decimal
    // e a quantidade de casas decimais deve ser maior que
    // a quantidade de casas decimal informada
    if (iPosicaoVirgula > 0) and (Length(cDec) > Dec) then
    begin
        // tratamento para zero decimal
        if Dec <= 0 then
        begin
            cDecProxima := Copy(cDec, 1, 1);
            cDec := '';
        end
        else
        begin
            // tratamento para arredondamento
            cDecProxima := Copy(cDec, (Dec + 1), 1);
            cDec := Copy(cDec, 1, Dec);
        end;

        // arredonta para maior sempre que a proxima decima seja maior ou igual a 5
        if StrToInt(cDecProxima) >= 5 then
        begin
            if Dec <= 0 then
                cInt := IntToStr(StrToInt(cInt) + 1)
            else
            begin
                cDec := IntToStr(StrToInt(cDec) + 1);
                // caso o decimal se 1,99...99999, acrescenta 1 no inteiro e zera o decimal,
                // ou seja, 2,00...00000.
                if Length(cDec) > Dec then
                begin
                    cDec := TFuncoes.TextoReplicar(Dec, '0');
                    cInt := IntToStr(StrToInt(cInt) + 1);
                end;
            end;

            // Ajusta valor do decimal caso o valor do decimal seja um unidade,
            // ou seja, exemplo de um valor: 1,0278, ao converter o decimal 0278 para o tipo interio ele se torna 278
            // com a validação abaixo o converter para string volta a se tornar 0278.
            if Length(cDec) < Dec then
                cDec := TFuncoes.TextoReplicar((Dec - Length(cDec)), '0') + cDec;
        end;

        if cDec <> '' then
            cValor := cInt + ',' + cDec
        else
            cValor := cInt;
    end;

    try
        Result := StrToFloat(cValor);
    except
        Result := SimpleRoundTo(Valor, (Dec * (-1)));
    end;
end;

class function TFuncoes.NumerosFormatar(Valor: Extended; Decimal: integer): String;
var
    Formato: string;
    i: integer;
    nValorArredondado: Double;
begin
    Formato := '###,###,###,##0';

    nValorArredondado := TFuncoes.NumeroArredondar(Valor, Decimal);

    if Decimal > 0 then
    begin
        Formato := Formato + '.';

        for i := 1 to Decimal do
            Formato := Formato + '0';
    end
    else
    begin
        Formato := '###########0';
    end;

    Result := FormatFloat(Formato, nValorArredondado);
end;

class function TFuncoes.NumerosGravar(Valor, Separador: string): string;
var
    cAux: string;
    cNumero: string;
    x: integer;
begin
    cAux := Valor;
    cNumero := '';
    // -> Formata o valor difitado em número para gravação no SQL
    for x := 1 to Length(cAux) do
    begin
        if ((cAux[x] <> '.') and (cAux[x] <> ',')) then
            cNumero := cNumero + cAux[x];
        if cAux[x] = ',' then
            cNumero := cNumero + Separador;
    end;
    Result := cNumero;
end;

class function TFuncoes.ParametroValor(pFilial, pNomeParametro, pValorDefaut: string): string;
var
    cds: TDataSet;
    cQuery: String;
begin
    // cds := nil;
    Result := '';
    try
        try
            // if pFilial = '' then
            // pFilial := dmSistemas.FilialCodigo;

            cQuery := 'SELECT S14_VALOR';
            cQuery := cQuery + ' FROM SIATD_S14 WITH(NOLOCK)';
            cQuery := cQuery + ' WHERE S14_S12_EMP = ''' + TFuncoes.EmpresaCodigo + '''';
            cQuery := cQuery + ' AND S14_S13_FILIAL IN ('''',''' + pFilial + ''')';
            cQuery := cQuery + ' AND S14_NOME = ''' + pNomeParametro + '''';
            cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';
            cQuery := cQuery + ' ORDER BY S14_S13_FILIAL DESC, S14_VALOR';

            cds := TDAOGenericSimple.New.Select(cQuery);

            if cds = nil then
            begin
                LogWrite('Erro ao consultar parametro do sistema');
                LogWrite(cQuery);
                Exit;
            end;

            if (cds.RecordCount <= 0) and (pValorDefaut <> '') then
            begin
                Result := pValorDefaut;
            end
            else
            begin
                Result := cds.FieldByName('S14_VALOR').AsString;
            end;
        except
            on E: Exception do
            begin
                LogWriteLinhaInicio;
                LogWrite('Erro ao consultar parametro do sistema');
                LogWrite(cQuery);
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    finally
    end;
end;

class function TFuncoes.PegaFormasPagamentoComRestricao(pParaQuery: Boolean): String;
var
    Data: TDataSet;
    cQuery: String;
begin
    Result := '';
    {
      Esta função tem o objetivo de retornar todas as formas de pagamente e serão liberadas
      após importação e reserva de estoque no sistema TOTVS/Protheus.
    }
    try
        try
            cQuery := 'SELECT Z41_TIPO';
            cQuery := cQuery + ' FROM Z41' + TFuncoes.EmpresaCodigo + '0 WITH(NOLOCK)';
            cQuery := cQuery + ' WHERE Z41_ATIVO = ''S''';
            cQuery := cQuery + ' AND D_E_L_E_T_ = ''''';
            cQuery := cQuery + ' AND Z41_RESTPG = ''S''';
            cQuery := cQuery + ' ORDER BY Z41_TIPO';

            Data := TDAOGenericSimple.New.Select(cQuery);
            if Data = nil then
            begin
                Result := '';
                raise Exception.Create('Erro ao consultar forma de pamento com restrição');
                Exit;
            end;

            while not Data.Eof do
            begin
                if pParaQuery then
                begin
                    if Result.IsEmpty then
                        Result := QuotedStr(Data.FieldByName('Z41_TIPO').AsString.Trim)
                    else
                        Result := Result + ',' + QuotedStr(Data.FieldByName('Z41_TIPO').AsString.Trim);
                end
                else
                begin
                    Result := Result + Data.FieldByName('Z41_TIPO').AsString.Trim + '/';
                end;
                Data.Next;
            end;
        except
            on E: Exception do
            begin

            end;
        end;
    finally
        if Result.IsEmpty then
            Result := QuotedStr('');

        // try
        // if Data <> nil then
        // begin
        // Data.Close;
        // Data.Destroy;
        // end;
        // except
        // end;
    end;
end;

class function TFuncoes.PegaNomeMaquina: String;
var
    Host: PHostEnt;
    S: array [0 .. 128] of Char;
    cResut: String;
begin
    gethostname(@S, 128);
    Host := gethostbyname(@S);
    cResut := String(AnsiString(Host^.h_Name));
    Result := cResut;
end;

class function TFuncoes.PegaTabela(pAlias: String; pComWithNolock: TWithNolock; pComAlias: Boolean): String;
var
    sQuery: String;
    cds: TDataSet;
begin
    // cds := nil;
    try
        try
            sQuery := 'SELECT TABELA FROM SIATDDICIONARIO_' + TFuncoes.EmpresaCodigo + ' WITH(NOLOCK)';
            sQuery := sQuery + ' WHERE ALIAS = ''' + pAlias + '''';
            sQuery := sQuery + ' AND D_E_L_E_T_ = '''' ';
            cds := TDAOGenericSimple.New.Select(sQuery);

            if cds.RecordCount > 0 then
            begin
                Result := cds.Fields[0].AsString;

                if pComAlias then
                    Result := Result + ' ' + pAlias;

                if pComWithNolock = ComWithNolock then
                    Result := Result + ' WITH(NOLOCK) ';
            end
            else
            begin
                Result := '';

                LogWrite('Tabela não cadastrada ' + pAlias);
            end;
        except
            on E: Exception do
            begin
                Result := '';

                LogWrite('Erro ao consultar tabela ' + pAlias);
                LogWrite(E.Message);

                // F_Inicializacao.FecharAplicacao;

            end;
        end;
    finally
    end;
end;

class function TFuncoes.TextoCopiar(pString: WideString; Posicao: integer; Separador: string): WideString;
var
    nx: integer;
    ny, iTamanhoSep: integer;
    cAux: WideString;
    cRetrun: WideString;
begin
    nx := 1;
    cAux := pString;
    cRetrun := '';
    iTamanhoSep := Length(Separador);

    if Posicao < 1 then
        Posicao := 1;

    if iTamanhoSep > 1 then
    begin
        try
            for ny := 1 to Length(cAux) do
            begin
                if Copy(cAux, 1, iTamanhoSep) = Separador then
                begin
                    nx := nx + 1;
                    cAux := Copy(cAux, iTamanhoSep + 1, Length(cAux));
                end;
                if (nx = Posicao) and (Copy(cAux, 1, iTamanhoSep) <> Separador) then
                    cRetrun := cRetrun + cAux[1];

                cAux := Copy(cAux, 2, Length(cAux));

                if cAux = EmptyStr then
                    Break;

            end;
        except
            on E: Exception do
            begin
                // raise Exception.Create(E.Message);
                LogWriteLinhaInicio();
                LogWrite(Self.QualifiedClassName + '.TextoCopiar');
                LogWrite(E.Message);
                LogWriteLinhaFinal;
            end;
        end;
    end
    else
    begin

        for ny := 1 to Length(pString) do
        begin
            if cAux[ny] = Separador then
            begin
                nx := nx + 1;
            end;
            if (nx = Posicao) and (cAux[ny] <> Separador) then
                cRetrun := cRetrun + cAux[ny];
        end;

    end;
    Result := cRetrun;
end;

class function TFuncoes.TextoReplace(pTexto, pCaracter, pCaracterPor: String): String;
begin
    Result := StringReplace(pTexto, pCaracter, pCaracterPor, [rfReplaceAll, rfIgnoreCase]);
end;

class function TFuncoes.TextoReplicar(Quantidade: integer; Caracter: string): string;
var
    b: integer;
begin
    Result := '';
    if Quantidade > 260 then
        Quantidade := 260;

    for b := 1 to Quantidade do
        Result := Result + Caracter;
end;

class function TFuncoes.UsuarioSenhaRest(var pUsuario, pSenha: string): boolean;
var
    sQuery: String;
    cds: TDataSet;
begin
    Result := false;
    try
        try
            sQuery := 'SELECT * FROM dbo.fapirestdelphi()';
            cds := TDAOGenericSimple.New.Select(sQuery);

            if cds.RecordCount > 0 then
            begin
                pUsuario := cds.FieldByName('USUARIO').AsString.Trim;
                pSenha := cds.FieldByName('SENHA').AsString.Trim;

                if (pUsuario <> '') and (pSenha <> '') then
                    Result := true;
            end else
                LogWrite('Erro ao usuário e senha TOTVS Rest não encontrado');
        except
            on E: Exception do
            begin
                LogWrite('Erro ao usuário e senha TOTVS Rest não encontrado');
                LogWrite(E.Message);

                // F_Inicializacao.FecharAplicacao;

            end;
        end;
    finally
    end;
end;

end.
