unit uTelaDebug;

interface

uses
    Winapi.Windows,
    Winapi.Messages,
    System.SysUtils,
    System.Variants,
    System.Classes,
    Vcl.Graphics,
    Vcl.Controls,
    Vcl.Forms,
    Vcl.Dialogs,
    Vcl.Imaging.pngimage,
    Vcl.ExtCtrls,
    Vcl.Buttons,
    Vcl.StdCtrls;

type
    TfTelaDebug = class(TForm)
        Panel1: TPanel;
        GridPanel3: TGridPanel;
        Panel2: TPanel;
        Shape1: TShape;
        ButtonStart: TSpeedButton;
        Panel3: TPanel;
        Image1: TImage;
        pnl_Cadastro_Gravar: TPanel;
        Shape_Cadastro_Gravar: TShape;
        ButtonRefreshLog: TSpeedButton;
        pnl_img_Cadastro_Gravar: TPanel;
        img_Cadastro_Gravar: TImage;
        pnl_Cadastro_Sair: TPanel;
        Shape_Cadastro_Sair: TShape;
        ButtonStop: TSpeedButton;
        pnl_img_Cadastro_Sair: TPanel;
        img_Cadastro_Sair: TImage;
        MemoLog: TMemo;
    Timer1: TTimer;
        procedure FormDestroy(Sender: TObject);
        procedure ButtonRefreshLogClick(Sender: TObject);
        procedure ButtonStartClick(Sender: TObject);
        procedure ButtonStopClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
        private
            { Private declarations }
            procedure ScrollToLastLineVCL(Memo: TMemo);
        public
            { Public declarations }
    end;

var
    fTelaDebug: TfTelaDebug;

implementation

{$R *.dfm}

uses uCore, dmSistema, uServico;

procedure TfTelaDebug.ButtonRefreshLogClick(Sender: TObject);
var
    LogFile: string;
    SL: TStringList;
begin
    // LogFile := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'app.log';
    LogFile := dmSistemas.FConfig.LogDiretorio + dmSistemas.FConfig.LogNomeArquivo;
    MemoLog.Clear;
    if FileExists(LogFile) then
    begin
        SL := TStringList.Create;
        try
            SL.LoadFromFile(LogFile, TEncoding.UTF8);
            MemoLog.Lines.Assign(SL);

            ScrollToLastLineVCL(MemoLog);
        finally
            SL.Free;
        end;
    end
    else
        MemoLog.Lines.Add('Nenhum log encontrado.');
end;

procedure TfTelaDebug.ButtonStartClick(Sender: TObject);
var
    fStarted: Boolean;
begin
    StartMainProcess;
    // ShowMessage('Processo principal disparado. Verifique o arquivo de log.');

    SIATDWF.ServiceStart(SIATDWF, fStarted);
    LogWrite('DEBUG: Thread iniciada no modo desktop.');

    Timer1.Enabled := True;
    ButtonRefreshLog.Click;
end;

procedure TfTelaDebug.ButtonStopClick(Sender: TObject);
var
    fStoped: Boolean;
begin
    // SIATDWF.FStopEvent.SetEvent;
    // SIATDWF.FWorker.Terminate;
    // SIATDWF.FWorker.WaitFor;
    // SIATDWF.FWorker.Free;
    // SIATDWF.FStopEvent.Free;

    SIATDWF.ServiceStop(SIATDWF, fStoped);

    LogWrite('DEBUG: Thread finalizada no modo desktop.');
end;

procedure TfTelaDebug.FormDestroy(Sender: TObject);
begin
    try
        if SIATDWF.FWorker <> nil then
            ButtonStop.Click;
    except
    end;

    try
        if Assigned(SIATDWF) then
            SIATDWF.Free;

    except
    end;
end;

procedure TfTelaDebug.ScrollToLastLineVCL(Memo: TMemo);
begin
    // Move o cursor para o final do texto
    Memo.SelStart := Length(Memo.Lines.Text);
    // Rola o memo para a linha onde o cursor está
    SendMessage(Memo.Handle, EM_LINESCROLL, 0, Memo.Lines.Count);
end;

procedure TfTelaDebug.Timer1Timer(Sender: TObject);
begin
    ButtonRefreshLog.Click;
end;

end.
