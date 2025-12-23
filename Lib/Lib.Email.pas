unit Lib.Email;

interface

uses
    System.SysUtils,
    System.IOUtils,
    IdSMTP,
    IdMessage,
    IdAttachmentFile,
    ADODB,
    Forms,
    IdBaseComponent,
    IdComponent,
    IdTCPConnection,
    IdTCPClient,
    System.StrUtils,
    IdSSLOpenSSL,
    IdGlobal,
    IdExplicitTLSClientServerBase,
    IdMessageClient,
    IdSMTPBase,
    Dialogs,
    DB,
    Windows,
    Messages,
    Variants,
    Classes,
    Graphics,
    Controls,
    ExtCtrls,
    StdCtrls,
    Buttons,
    ComCtrls,
    clsEnumeradores,
    System.Net.HttpClient,
    System.Net.HttpClientComponent,
    System.JSON;

type
    iEmail = interface
        ['{E63FF2D5-4CC8-4EA2-8F17-2EF47EBEA344}']
        function EmailEnviar(pEmails, pEmailsCopia, pTitulo: String; pCorpoEmail: widestring; pPrioridade: Integer): Boolean;
    end;

    TEmail = class(TInterfacedObject, iEmail)
        private
            TSmtp: TIdSMTP;
            TMessage: TIdMessage;
            // function GetAccessToken(const TenantId, ClientId, ClientSecret: string): string;
            // function SendEmail(const AccessToken: string; const ToEmail, Subject, Body: string): Boolean;
            // procedure SendTestEmail;
        public
            constructor Create();
            destructor Destroy; override;
            class function New(): iEmail;
            procedure SSLStatusInfo(ASender: TObject; const AStatus: TIdStatus; const AStatusText: string);

            function EmailEnviar(pEmails, pEmailsCopia, pTitulo: String; pCorpoEmail: widestring; pPrioridade: Integer): Boolean;
    end;

implementation

{ TEmail<T> }

uses dmSistema, uCore, IdSSLOpenSSLHeaders;

constructor TEmail.Create;
begin

end;

destructor TEmail.Destroy;
begin

    inherited;
end;

procedure TEmail.SSLStatusInfo(ASender: TObject; const AStatus: TIdStatus; const AStatusText: string);
begin
    OutputDebugString(PChar(AStatusText));
end;

function TEmail.EmailEnviar(pEmails, pEmailsCopia, pTitulo: String; pCorpoEmail: widestring; pPrioridade: Integer): Boolean;
var
    cHost, cPassword, cAddressMail: String;
    nPort: Integer;
    SSLHandler: TIdSSLIOHandlerSocketOpenSSL;
begin
    Result := False;
    if Trim(pEmails) <> '' then
    begin
        try
            try
                // Sem Autenticacao
                // cHost := 'todimo-com-br.mail.protection.outlook.com'; // 'smtp.office365.com';
                // nPort := 25; // 587;
                // cAddressMail := 'mail.workflow@todimo.com.br';
                // cPassword := ''; // '#WF.t0d1m0@';

                // Com Autenticacao
                cHost := 'smtp.office365.com';
                nPort := 587;
                cAddressMail := 'mail.workflow@todimo.com.br';
                cPassword := '#WF.t0d1m0@';

                // Smtp
                TSmtp := TIdSMTP.Create(nil);

                SSLHandler := TIdSSLIOHandlerSocketOpenSSL.Create(TSmtp);
                SSLHandler.MaxLineAction := maException;
                SSLHandler.SSLOptions.Method := sslvTLSv1_2;
                // SSLHandler.SSLOptions.Mode := sslmUnassigned;
                SSLHandler.SSLOptions.Mode := sslmClient;
                SSLHandler.SSLOptions.VerifyMode := [];
                SSLHandler.SSLOptions.VerifyDepth := 0;
                SSLHandler.PassThrough := true;

                TSmtp.IOHandler := SSLHandler;
                TSmtp.Host := Trim(cHost);
                TSmtp.Port := nPort;
                TSmtp.Username := cAddressMail;
                TSmtp.Password := Trim(cPassword);
                TSmtp.UseTLS := utUseExplicitTLS;
                TSmtp.UseEhlo := True;
                TSmtp.AuthType := satDefault;

                TIdSSLIOHandlerSocketOpenSSL(TSmtp.IOHandler).SSLOptions.Method := sslvTLSv1_2;

                if not LoadOpenSSLLibrary then
                    LogWrite('OpenSSL NÃO foi carregado pelo serviço');

                TSmtp.Connect;
                TSmtp.Authenticate;

                // MailMessage
                TMessage := TIdMessage.Create(nil);
                TMessage.Clear;
                TMessage.From.Address := Trim(cAddressMail);
                TMessage.Recipients.EMailAddresses := pEmails;
                TMessage.Subject := Trim(pTitulo);
                TMessage.Body.Clear;
                TMessage.Body.Append(Trim(pCorpoEmail));

                TMessage.IsEncoded := true;
                TMessage.Encoding := meMIME;
                TMessage.CCList.EMailAddresses := pEmailsCopia;
                TMessage.BccList.EMailAddresses := '';
                // trato prioridade
                case pPrioridade of
                    0:
                        TMessage.Priority := mpHigh;
                    1:
                        TMessage.Priority := mpNormal;
                    2:
                        TMessage.Priority := mpLow;
                end;
                TMessage.ContentType := 'text/html';
                TMessage.ContentTransferEncoding := 'text/html';

                // File Attachment
                // if High(aAttachment) >= 0 then
                // begin
                // for i := 0 to High(aAttachment) do
                // begin
                // if FileExists(aAttachment[i]) then
                // TIdAttachmentFile.Create(TMessage.MessageParts, TFileName(aAttachment[i]));
                // end;
                // end;

                // send mail
                TSmtp.Send(TMessage);
                Result := true;
            except
                on e: Exception do
                begin
                    LogWriteLinhaInicio;
                    LogWrite(e.Message);
                    LogWriteLinhaFinal;
                end;
            end;
        finally
            TSmtp.Disconnect;
            FreeAndNil(TSmtp);
            FreeAndNil(TMessage);
        end;
    end
    else
    begin
        Result := False;
        LogWrite('Email vazio!');
    end;
end;

// function TEmail.GetAccessToken(const TenantId, ClientId, ClientSecret: string): string;
// var
// HttpClient: THttpClient;
// RequestBody: TStringStream;
// Response: IHTTPResponse;
// JsonResponse: TJSONObject;
// begin
// HttpClient := THttpClient.Create;
// try
// // Prepare the request body
// RequestBody := TStringStream.Create('grant_type=client_credentials&client_id=' + ClientId + '&client_secret=' + ClientSecret + '&scope=https://graph.microsoft.com/.default');
// RequestBody.Position := 0;
//
// // Send the POST request to obtain the access token
// Response := HttpClient.Post('https://login.microsoftonline.com/' + TenantId + '/oauth2/v2.0/token', RequestBody);
//
// if Response.StatusCode = 200 then
// begin
// JsonResponse := TJSONObject.ParseJSONValue(Response.ContentAsString) as TJSONObject;
// try
// Result := JsonResponse.GetValue('access_token').Value;
// finally
// JsonResponse.Free;
// end;
// end
// else
// begin
// raise Exception.Create('Error getting access token: ' + Response.ContentAsString);
// end;
// finally
// HttpClient.Free;
// end;
// end;

class function TEmail.New: iEmail;
begin
    Result := Self.Create;
end;

// function TEmail.SendEmail(const AccessToken, ToEmail, Subject, Body: string): Boolean;
// var
// HttpClient: THttpClient;
// JsonRequestBody: TStringStream;
// RequestBodyJson, MessageJson, ToJson: TJSONObject;
// Response: IHTTPResponse;
// begin
// //Result := False;
// HttpClient := THttpClient.Create;
// ToJson := nil;
// RequestBodyJson := nil;
// MessageJson := nil;
// try
// // Prepare the email JSON body
// RequestBodyJson := TJSONObject.Create;
// MessageJson := TJSONObject.Create;
// ToJson := TJSONObject.Create;
//
// ToJson.AddPair('emailAddress', TJSONObject.Create.AddPair('address', ToEmail));
//
// MessageJson.AddPair('subject', Subject);
// MessageJson.AddPair('body', TJSONObject.Create.AddPair('contentType', 'Text').AddPair('content', Body));
// MessageJson.AddPair('toRecipients', TJSONArray.Create(ToJson));
//
// RequestBodyJson.AddPair('message', MessageJson);
//
// JsonRequestBody := TStringStream.Create(RequestBodyJson.ToString);
// JsonRequestBody.Position := 0;
//
// // Send the POST request to Microsoft Graph API
// HttpClient.CustomHeaders['Authorization'] := 'Bearer ' + AccessToken;
// Response := HttpClient.Post('https://graph.microsoft.com/v1.0/me/sendMail', JsonRequestBody);
//
// if Response.StatusCode = 202 then
// Result := true // Email sent successfully
// else
// begin
// //Result := False;
// raise Exception.Create('Error sending email: ' + Response.ContentAsString);
// end;
// finally
// HttpClient.Free;
// RequestBodyJson.Free;
// MessageJson.Free;
// ToJson.Free;
// end;
// end;

// procedure TEmail.SendTestEmail;
// var
// AccessToken: string;
// Tenant_id: String;
// Client_id: String;
// Client_secret: String;
// begin
// try
// Tenant_id := '6b105f2d-e5e0-48ef-af3e-e863c41b4957';
// Client_id := '3b75804f-661e-43ed-9e77-9d59732409b2';
// Client_secret := '';
// // Replace with your Azure AD tenant ID, client ID, and client secret
// AccessToken := GetAccessToken('your-tenant-id', 'your-client-id', 'your-client-secret');
//
// // Send an email using Microsoft Graph
// if SendEmail(AccessToken, 'recipient@example.com', 'Test Subject', 'This is a test email sent via Microsoft Graph API.') then
// ShowMessage('Email sent successfully!')
// else
// ShowMessage('Failed to send email.');
// except
// on e: Exception do
// ShowMessage('Error: ' + e.Message);
// end;
// end;

end.
