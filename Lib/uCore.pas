unit uCore;

interface

procedure StartMainProcess;
procedure LogWrite(const Msg: string);
procedure LogWriteLinhaFinal;
procedure LogWriteLinhaInicio;

procedure RenomearArquivo;
procedure LogManterUltimosLogs;

implementation

uses
    System.SysUtils,
    System.Classes,
    System.SyncObjs,
    System.IOUtils,
    System.Generics.Collections,
     System.Generics.Defaults,
    System.DateUtils,
    System.Types,
    uServico,
    clsFuncoes,
    Workflow.Rule,
    clsEnumeradores,
    dmSistema;

var
    GLogCS: TCriticalSection;

function GetLogFile(pRenomear: Boolean = false): string;
var
    cNomeArquivo: string;
    cNomeArquivo_ext: string;
begin
    try
        if dmSistemas.FConfig = nil then
            dmSistemas.CarregarConfig;

        if pRenomear then
        begin
            cNomeArquivo := dmSistemas.FConfig.LogNomeArquivo;
            // pega a extencao
            cNomeArquivo_ext := TFuncoes.TextoCopiar(cNomeArquivo, 2, '.');
            // Tira a extencao
            cNomeArquivo := TFuncoes.TextoCopiar(cNomeArquivo, 1, '.') + TFuncoes.DataFormatar(TFuncoes.DataAtual(-1), df_DataParaString) + '.' + cNomeArquivo_ext;
            Result := dmSistemas.FConfig.LogDiretorio + cNomeArquivo;
        end
        else
            Result := dmSistemas.FConfig.LogDiretorio + dmSistemas.FConfig.LogNomeArquivo;
    except
        Result := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'app.log';
    end;
end;

procedure LogWriteLinhaFinal;
begin
    try
        LogWrite(TFuncoes.TextoReplicar(50, '#'));
        LogWrite(' ');
    except
    end;
end;

procedure LogWriteLinhaInicio;
begin
    try
        LogWrite(' ');
        LogWrite(TFuncoes.TextoReplicar(50, '#'));
    except
    end;
end;

procedure LogWrite(const Msg: string);
var
    FS: TFileStream;
    S: string;
    Bytes: TBytes;
begin
    if GLogCS = nil then
        GLogCS := TCriticalSection.Create;
    GLogCS.Enter;
    try
        try
            S := FormatDateTime('yyyy-mm-dd hh:nn:ss', Now) + ' - ' + Msg + sLineBreak;
            Bytes := TEncoding.UTF8.GetBytes(S);
            // Abre/Cria e escreve no fim
            if FileExists(GetLogFile) then
                FS := TFileStream.Create(GetLogFile, fmOpenWrite or fmShareDenyWrite)
            else
                FS := TFileStream.Create(GetLogFile, fmCreate or fmShareDenyWrite);
            try
                FS.Position := FS.Size;
                FS.WriteBuffer(Bytes[0], Length(Bytes));
            finally
                FS.Free;
            end;
        except
            on E: Exception do
        end;
    finally
        GLogCS.Leave;
    end;
end;

procedure StartMainProcess;
begin
    // Exemplo simples de tarefa
    LogWrite('StartMainProcess: Iniciando tarefa principal.');
    // Aqui você coloca sua lógica de negócio. Exemplo demonstra escrita de log.
    TWorkflow_Rule.New.ExecutarWorkflow;
    // Se precisar de loop/worker, crie uma thread e mantenha controle para Stop.
    LogWrite('StartMainProcess: Processo principal executado com sucesso.');
end;

procedure RenomearArquivo;
begin
    if TFile.Exists(GetLogFile) then
        TFile.Move(GetLogFile, GetLogFile(true));
end;

procedure LogManterUltimosLogs;
var
    Arquivos: TStringDynArray;
    Lista: TList<string>;
    I: Integer;
    cDiretorio: String;
    iQuantidade: Integer;
begin
    cDiretorio := dmSistemas.FConfig.LogDiretorio;
    iQuantidade := 10;
    if not TDirectory.Exists(cDiretorio) then
        Exit;

    // Pega todos os arquivos .log
    Arquivos := TDirectory.GetFiles(cDiretorio, '*.log');

    if Length(Arquivos) <= iQuantidade then
        Exit;

    Lista := TList<string>.Create;
    try
        Lista.AddRange(Arquivos);

        // Ordena do mais recente para o mais antigo
        Lista.Sort(TComparer<string>.Construct(
            function(const A, B: string): Integer
            begin
                Result := CompareDateTime(TFile.GetLastWriteTime(B), TFile.GetLastWriteTime(A));
            end));

        // Remove os mais antigos
        for I := iQuantidade to Lista.Count - 1 do
        begin
            try
                TFile.Delete(Lista[I]);
            except
                // opcional: logar erro de exclusão
            end;
        end;

    finally
        Lista.Free;
    end;
end;

initialization

GLogCS := TCriticalSection.Create;

finalization

FreeAndNil(GLogCS);

end.
