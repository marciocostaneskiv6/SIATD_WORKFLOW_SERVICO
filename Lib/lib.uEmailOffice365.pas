unit lib.uEmailOffice365;

interface

uses
    System.SysUtils,
    System.Classes,

    IdSMTP,
    IdMessage,
    IdSSLOpenSSL,
    IdSSLOpenSSLHeaders;

type
    EEmailOffice365 = class(Exception);

    TEmailOffice365 = class
        private
            FHost: string;
            FPort: Integer;
            FUser: string;
            FPassword: string;

            procedure CheckOpenSSL;
        public
            constructor Create(const AUser, APassword: string);

            procedure Send(AMessage: TIdMessage);
    end;

implementation

uses
  IdExplicitTLSClientServerBase;

constructor TEmailOffice365.Create(const AUser, APassword: string);
begin
    inherited Create;

    FHost := 'smtp.office365.com';
    FPort := 587;
    FUser := AUser;
    FPassword := APassword;
end;

procedure TEmailOffice365.CheckOpenSSL;
begin
    if not LoadOpenSSLLibrary then
        raise EEmailOffice365.Create('OpenSSL não carregado. Verifique libssl-1_1.dll e libcrypto-1_1.dll na pasta do serviço.');
end;

procedure TEmailOffice365.Send(AMessage: TIdMessage);
var
    SMTP: TIdSMTP;
    SSL: TIdSSLIOHandlerSocketOpenSSL;
begin
    if AMessage = nil then
        raise EEmailOffice365.Create('Mensagem não informada');

    CheckOpenSSL;

    SMTP := TIdSMTP.Create(nil);
    SSL := TIdSSLIOHandlerSocketOpenSSL.Create(SMTP);
    try
        { SSL / TLS }
        SSL.SSLOptions.Method := sslvTLSv1_2;
        SSL.SSLOptions.Mode := sslmClient;

        SMTP.IOHandler := SSL;

        { SMTP Office365 }
        SMTP.Host := FHost;
        SMTP.Port := FPort;
        SMTP.UseTLS := utUseExplicitTLS;
        SMTP.UseEhlo := True;
        SMTP.AuthType := satDefault;
        SMTP.Username := FUser;
        SMTP.Password := FPassword;

        SMTP.Connect;
        try
            SMTP.Send(AMessage);
        finally
            SMTP.Disconnect;
        end;

    finally
        SMTP.Free;
    end;
end;

end.
