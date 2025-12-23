unit Entity.EmpresaFilial_SIATD;

interface

uses
    System.SysUtils, SimpleAttributes;

type

    [Tabela('SIATDEMPRESA', 'SIATDEMPRESA', '1'), OrderByTable('EMPRESA;FILIAL')]
    TEmpresaFilial_SIATD = class
        private
            FEMPRESA: string;
            FDESCEMP: string;
            FFILIAL: string;
            FDESCRICAO: string;
            FRAZAOSOCIAL: string;
            FENDERECO: string;
            FBAIRRO: string;
            FCIDADE: string;
            FESTADO: string;
            FCEP: string;
            FCGC: string;
            FINSCRICAO: string;
            FFONE: string;
            FFAX: string;
            FABERTURA: string;
            FEMAIL: string;
            FHOMEPAGE: string;
            FDATABSE: string;
            FSERVER: string;
            FIPNUMBER: string;
            FUSERBD: string;
            FPASSWORD: string;
            FUSERMS: string;
            FSENHAMS: string;
            FIPMS: string;
            FPORTAMS: string;
            FENVMS: string;
            FCD: string;
            FESTMIN: currency;
            FESTMAX: currency;
            FESTMIND: currency;
            FESTMAXD: currency;
            FMESESEST: currency;
            FFECHAMENTO: string;
            FCONSUMIDOR: string;
            FEXPORTACAO: string;
            FATUALIZADO: string;
            FTIPNOTA: string;
            FUSAWMS: string;
            FPROCON: string;
            FVENDEDOR: string;
            FD_E_L_E_T_: string;
            FUSUARIO_PROTHEUS: string;
            FSENHA_PROTHEUS: string;
            FPAF_ECF: string;
            FFILIAL_INTEG_PROTHEUS: string;
            FFILIAL_INTEG_SIATD30: string;
            FFILIAL_INTEG_NFCE: string;
            FORC_ENV_EMAIL: string;
            FFILIAL_INTEG_COMPRAS: string;
            FGRP_FILIAL: string;
            FFILIAL_CHUBB: string;
            FFILIAL_INTEG_CAIXA_TOTVS: string;
            FGRP_REGIONAL: string;
            FR_E_C_N_O_: integer;
            procedure SetEMPRESA(const Value: string);
            procedure SetDESCEMP(const Value: string);
            procedure SetFILIAL(const Value: string);
            procedure SetDESCRICAO(const Value: string);
            procedure SetRAZAOSOCIAL(const Value: string);
            procedure SetENDERECO(const Value: string);
            procedure SetBAIRRO(const Value: string);
            procedure SetCIDADE(const Value: string);
            procedure SetESTADO(const Value: string);
            procedure SetCEP(const Value: string);
            procedure SetCGC(const Value: string);
            procedure SetINSCRICAO(const Value: string);
            procedure SetFONE(const Value: string);
            procedure SetFAX(const Value: string);
            procedure SetABERTURA(const Value: string);
            procedure SetEMAIL(const Value: string);
            procedure SetHOMEPAGE(const Value: string);
            procedure SetDATABSE(const Value: string);
            procedure SetSERVER(const Value: string);
            procedure SetIPNUMBER(const Value: string);
            procedure SetUSERBD(const Value: string);
            procedure SetPASSWORD(const Value: string);
            procedure SetUSERMS(const Value: string);
            procedure SetSENHAMS(const Value: string);
            procedure SetIPMS(const Value: string);
            procedure SetPORTAMS(const Value: string);
            procedure SetENVMS(const Value: string);
            procedure SetCD(const Value: string);
            procedure SetESTMIN(const Value: currency);
            procedure SetESTMAX(const Value: currency);
            procedure SetESTMIND(const Value: currency);
            procedure SetESTMAXD(const Value: currency);
            procedure SetMESESEST(const Value: currency);
            procedure SetFECHAMENTO(const Value: string);
            procedure SetCONSUMIDOR(const Value: string);
            procedure SetEXPORTACAO(const Value: string);
            procedure SetATUALIZADO(const Value: string);
            procedure SetTIPNOTA(const Value: string);
            procedure SetUSAWMS(const Value: string);
            procedure SetPROCON(const Value: string);
            procedure SetVENDEDOR(const Value: string);
            procedure SetD_E_L_E_T_(const Value: string);
            procedure SetUSUARIO_PROTHEUS(const Value: string);
            procedure SetSENHA_PROTHEUS(const Value: string);
            procedure SetPAF_ECF(const Value: string);
            procedure SetFILIAL_INTEG_PROTHEUS(const Value: string);
            procedure SetFILIAL_INTEG_SIATD30(const Value: string);
            procedure SetFILIAL_INTEG_NFCE(const Value: string);
            procedure SetORC_ENV_EMAIL(const Value: string);
            procedure SetFILIAL_INTEG_COMPRAS(const Value: string);
            procedure SetGRP_FILIAL(const Value: string);
            procedure SetFILIAL_CHUBB(const Value: string);
            procedure SetFILIAL_INTEG_CAIXA_TOTVS(const Value: string);
            procedure SetGRP_REGIONAL(const Value: string);
            procedure SetR_E_C_N_O_(const Value: integer);
        public
            constructor Create();
            destructor Destroy; override;

            [Campo('EMPRESA', '', 'EMPRESA', ''), FormatAtt(2)]
            property EMPRESA: string read FEMPRESA write SetEMPRESA;

            [Campo('DESCEMP', '', 'DESCEMP', ''), FormatAtt(20)]
            property DESCEMP: string read FDESCEMP write SetDESCEMP;

            [Campo('FILIAL', '', 'FILIAL', ''), FormatAtt(2)]
            property FILIAL: string read FFILIAL write SetFILIAL;

            [Campo('DESCRICAO', '', 'DESCRICAO', ''), FormatAtt(30)]
            property DESCRICAO: string read FDESCRICAO write SetDESCRICAO;

            [Campo('RAZAOSOCIAL', '', 'RAZAOSOCIAL', ''), FormatAtt(60)]
            property RAZAOSOCIAL: string read FRAZAOSOCIAL write SetRAZAOSOCIAL;

            [Campo('ENDERECO', '', 'ENDERECO', ''), FormatAtt(40)]
            property ENDERECO: string read FENDERECO write SetENDERECO;

            [Campo('BAIRRO', '', 'BAIRRO', ''), FormatAtt(30)]
            property BAIRRO: string read FBAIRRO write SetBAIRRO;

            [Campo('CIDADE', '', 'CIDADE', ''), FormatAtt(30)]
            property CIDADE: string read FCIDADE write SetCIDADE;

            [Campo('ESTADO', '', 'ESTADO', ''), FormatAtt(2)]
            property ESTADO: string read FESTADO write SetESTADO;

            [Campo('CEP', '', 'CEP', ''), FormatAtt(8)]
            property CEP: string read FCEP write SetCEP;

            [Campo('CGC', '', 'CGC', ''), FormatAtt(15)]
            property CGC: string read FCGC write SetCGC;

            [Campo('INSCRICAO', '', 'INSCRICAO', ''), FormatAtt(15)]
            property INSCRICAO: string read FINSCRICAO write SetINSCRICAO;

            [Campo('FONE', '', 'FONE', ''), FormatAtt(15)]
            property FONE: string read FFONE write SetFONE;

            [Campo('FAX', '', 'FAX', ''), FormatAtt(15)]
            property FAX: string read FFAX write SetFAX;

            [Campo('ABERTURA', '', 'ABERTURA', ''), FormatAtt(8)]
            property ABERTURA: string read FABERTURA write SetABERTURA;

            [Campo('EMAIL', '', 'EMAIL', ''), FormatAtt(200)]
            property EMAIL: string read FEMAIL write SetEMAIL;

            [Campo('HOMEPAGE', '', 'HOMEPAGE', ''), FormatAtt(200)]
            property HOMEPAGE: string read FHOMEPAGE write SetHOMEPAGE;

            [Campo('DATABSE', '', 'DATABSE', ''), FormatAtt(16)]
            property DATABSE: string read FDATABSE write SetDATABSE;

            [Campo('SERVER', '', 'SERVER', ''), FormatAtt(15)]
            property SERVER: string read FSERVER write SetSERVER;

            [Campo('IPNUMBER', '', 'IPNUMBER', ''), FormatAtt(15)]
            property IPNUMBER: string read FIPNUMBER write SetIPNUMBER;

            [Campo('USERBD', '', 'USERBD', ''), FormatAtt(20)]
            property USERBD: string read FUSERBD write SetUSERBD;

            [Campo('PASSWORD', '', 'PASSWORD', ''), FormatAtt(50)]
            property PASSWORD: string read FPASSWORD write SetPASSWORD;

            [Campo('USERMS', '', 'USERMS', ''), FormatAtt(20)]
            property USERMS: string read FUSERMS write SetUSERMS;

            [Campo('SENHAMS', '', 'SENHAMS', ''), FormatAtt(50)]
            property SENHAMS: string read FSENHAMS write SetSENHAMS;

            [Campo('IPMS', '', 'IPMS', ''), FormatAtt(13)]
            property IPMS: string read FIPMS write SetIPMS;

            [Campo('PORTAMS', '', 'PORTAMS', ''), FormatAtt(4)]
            property PORTAMS: string read FPORTAMS write SetPORTAMS;

            [Campo('ENVMS', '', 'ENVMS', ''), FormatAtt(20)]
            property ENVMS: string read FENVMS write SetENVMS;

            [Campo('CD', '', 'CD', ''), FormatAtt(2)]
            property CD: string read FCD write SetCD;

            [Campo('ESTMIN', '', 'ESTMIN', ''), FormatAtt(15, 2), NumberOnly]
            property ESTMIN: currency read FESTMIN write SetESTMIN;

            [Campo('ESTMAX', '', 'ESTMAX', ''), FormatAtt(15, 2), NumberOnly]
            property ESTMAX: currency read FESTMAX write SetESTMAX;

            [Campo('ESTMIND', '', 'ESTMIND', ''), FormatAtt(15, 2), NumberOnly]
            property ESTMIND: currency read FESTMIND write SetESTMIND;

            [Campo('ESTMAXD', '', 'ESTMAXD', ''), FormatAtt(15, 2), NumberOnly]
            property ESTMAXD: currency read FESTMAXD write SetESTMAXD;

            [Campo('MESESEST', '', 'MESESEST', ''), FormatAtt(15, 2), NumberOnly]
            property MESESEST: currency read FMESESEST write SetMESESEST;

            [Campo('FECHAMENTO', '', 'FECHAMENTO', ''), FormatAtt(8)]
            property FECHAMENTO: string read FFECHAMENTO write SetFECHAMENTO;

            [Campo('CONSUMIDOR', '', 'CONSUMIDOR', ''), FormatAtt(8)]
            property CONSUMIDOR: string read FCONSUMIDOR write SetCONSUMIDOR;

            [Campo('EXPORTACAO', '', 'EXPORTACAO', ''), FormatAtt(50)]
            property EXPORTACAO: string read FEXPORTACAO write SetEXPORTACAO;

            [Campo('ATUALIZADO', '', 'ATUALIZADO', ''), FormatAtt(1)]
            property ATUALIZADO: string read FATUALIZADO write SetATUALIZADO;

            [Campo('TIPNOTA', 'NFF=Formulário|NFE=Eletrônica| ', 'TIPNOTA', ''), FormatAtt(3)]
            property TIPNOTA: string read FTIPNOTA write SetTIPNOTA;

            [Campo('USAWMS', 'S=Sim|N=Não| ', 'USAWMS', ''), FormatAtt(1)]
            property USAWMS: string read FUSAWMS write SetUSAWMS;

            [Campo('PROCON', '', 'PROCON', ''), FormatAtt(200)]
            property PROCON: string read FPROCON write SetPROCON;

            [Campo('VENDEDOR', '', 'VENDEDOR', ''), FormatAtt(8)]
            property VENDEDOR: string read FVENDEDOR write SetVENDEDOR;

            [Campo('D_E_L_E_T_', '', 'D_E_L_E_T_', ''), FormatAtt(1), DeleteCampo]
            property D_E_L_E_T_: string read FD_E_L_E_T_ write SetD_E_L_E_T_;

            [Campo('USUARIO_PROTHEUS', '', 'USUARIO_PROTHEUS', ''), FormatAtt(20)]
            property USUARIO_PROTHEUS: string read FUSUARIO_PROTHEUS write SetUSUARIO_PROTHEUS;

            [Campo('SENHA_PROTHEUS', '', 'SENHA_PROTHEUS', ''), FormatAtt(20)]
            property SENHA_PROTHEUS: string read FSENHA_PROTHEUS write SetSENHA_PROTHEUS;

            [Campo('PAF_ECF', '', 'PAF_ECF', ''), FormatAtt(1)]
            property PAF_ECF: string read FPAF_ECF write SetPAF_ECF;

            [Campo('FILIAL_INTEG_PROTHEUS', '', 'FILIAL_INTEG_PROTHEUS', ''), FormatAtt(1)]
            property FILIAL_INTEG_PROTHEUS: string read FFILIAL_INTEG_PROTHEUS write SetFILIAL_INTEG_PROTHEUS;

            [Campo('FILIAL_INTEG_SIATD30', 'S=Sim|N=Não| ', 'FILIAL_INTEG_SIATD30', 'N'), FormatAtt(1)]
            property FILIAL_INTEG_SIATD30: string read FFILIAL_INTEG_SIATD30 write SetFILIAL_INTEG_SIATD30;

            [Campo('FILIAL_INTEG_NFCE', '', 'FILIAL_INTEG_NFCE', ''), FormatAtt(1)]
            property FILIAL_INTEG_NFCE: string read FFILIAL_INTEG_NFCE write SetFILIAL_INTEG_NFCE;

            [Campo('ORC_ENV_EMAIL', 'S=Sim|N=Não| ', 'ORC_ENV_EMAIL', 'N'), FormatAtt(1)]
            property ORC_ENV_EMAIL: string read FORC_ENV_EMAIL write SetORC_ENV_EMAIL;

            [Campo('FILIAL_INTEG_COMPRAS', '', 'FILIAL_INTEG_COMPRAS', ''), FormatAtt(1)]
            property FILIAL_INTEG_COMPRAS: string read FFILIAL_INTEG_COMPRAS write SetFILIAL_INTEG_COMPRAS;

            [Campo('GRP_FILIAL', 'Grande Cuiabá|Interior MT|Mato Grosso do Sul|Paraná| ', 'GRP_FILIAL', ''), FormatAtt(30)]
            property GRP_FILIAL: string read FGRP_FILIAL write SetGRP_FILIAL;

            [Campo('FILIAL_CHUBB', '', 'FILIAL_CHUBB', ''), FormatAtt(12)]
            property FILIAL_CHUBB: string read FFILIAL_CHUBB write SetFILIAL_CHUBB;

            [Campo('FILIAL_INTEG_CAIXA_TOTVS', '', 'FILIAL_INTEG_CAIXA_TOTVS', ''), FormatAtt(1)]
            property FILIAL_INTEG_CAIXA_TOTVS: string read FFILIAL_INTEG_CAIXA_TOTVS write SetFILIAL_INTEG_CAIXA_TOTVS;

            [Campo('GRP_REGIONAL', 'REGIONAL MS|REGIONAL NORTE|REGIONAL PR|REGIONAL SUL| ', 'GRP_REGIONAL', ''), FormatAtt(15)]
            property GRP_REGIONAL: string read FGRP_REGIONAL write SetGRP_REGIONAL;

            [Campo('R_E_C_N_O_', '', 'R_E_C_N_O_', ''), PK, AutoInc, NumberOnly]
            property R_E_C_N_O_: integer read FR_E_C_N_O_ write SetR_E_C_N_O_;
    end;

type
    TEmpresaFilial_SIATD_lista = array of TEmpresaFilial_SIATD;

implementation

uses
    SimpleRTTI;

{ TEmpresaFilial_SIATD }

constructor TEmpresaFilial_SIATD.Create();
begin

    TSimpleRTTI<TEmpresaFilial_SIATD>.New(Self).CarregarValorPadrao(Self);

end;

destructor TEmpresaFilial_SIATD.Destroy;
begin

    inherited;
end;

procedure TEmpresaFilial_SIATD.SetEMPRESA(const Value: string);
begin
    FEMPRESA := Value;
end;

procedure TEmpresaFilial_SIATD.SetDESCEMP(const Value: string);
begin
    FDESCEMP := Value;
end;

procedure TEmpresaFilial_SIATD.SetFILIAL(const Value: string);
begin
    FFILIAL := Value;
end;

procedure TEmpresaFilial_SIATD.SetDESCRICAO(const Value: string);
begin
    FDESCRICAO := Value;
end;

procedure TEmpresaFilial_SIATD.SetRAZAOSOCIAL(const Value: string);
begin
    FRAZAOSOCIAL := Value;
end;

procedure TEmpresaFilial_SIATD.SetENDERECO(const Value: string);
begin
    FENDERECO := Value;
end;

procedure TEmpresaFilial_SIATD.SetBAIRRO(const Value: string);
begin
    FBAIRRO := Value;
end;

procedure TEmpresaFilial_SIATD.SetCIDADE(const Value: string);
begin
    FCIDADE := Value;
end;

procedure TEmpresaFilial_SIATD.SetESTADO(const Value: string);
begin
    FESTADO := Value;
end;

procedure TEmpresaFilial_SIATD.SetCEP(const Value: string);
begin
    FCEP := Value;
end;

procedure TEmpresaFilial_SIATD.SetCGC(const Value: string);
begin
    FCGC := Value;
end;

procedure TEmpresaFilial_SIATD.SetINSCRICAO(const Value: string);
begin
    FINSCRICAO := Value;
end;

procedure TEmpresaFilial_SIATD.SetFONE(const Value: string);
begin
    FFONE := Value;
end;

procedure TEmpresaFilial_SIATD.SetFAX(const Value: string);
begin
    FFAX := Value;
end;

procedure TEmpresaFilial_SIATD.SetABERTURA(const Value: string);
begin
    FABERTURA := Value;
end;

procedure TEmpresaFilial_SIATD.SetEMAIL(const Value: string);
begin
    FEMAIL := Value;
end;

procedure TEmpresaFilial_SIATD.SetHOMEPAGE(const Value: string);
begin
    FHOMEPAGE := Value;
end;

procedure TEmpresaFilial_SIATD.SetDATABSE(const Value: string);
begin
    FDATABSE := Value;
end;

procedure TEmpresaFilial_SIATD.SetSERVER(const Value: string);
begin
    FSERVER := Value;
end;

procedure TEmpresaFilial_SIATD.SetIPNUMBER(const Value: string);
begin
    FIPNUMBER := Value;
end;

procedure TEmpresaFilial_SIATD.SetUSERBD(const Value: string);
begin
    FUSERBD := Value;
end;

procedure TEmpresaFilial_SIATD.SetPASSWORD(const Value: string);
begin
    FPASSWORD := Value;
end;

procedure TEmpresaFilial_SIATD.SetUSERMS(const Value: string);
begin
    FUSERMS := Value;
end;

procedure TEmpresaFilial_SIATD.SetSENHAMS(const Value: string);
begin
    FSENHAMS := Value;
end;

procedure TEmpresaFilial_SIATD.SetIPMS(const Value: string);
begin
    FIPMS := Value;
end;

procedure TEmpresaFilial_SIATD.SetPORTAMS(const Value: string);
begin
    FPORTAMS := Value;
end;

procedure TEmpresaFilial_SIATD.SetENVMS(const Value: string);
begin
    FENVMS := Value;
end;

procedure TEmpresaFilial_SIATD.SetCD(const Value: string);
begin
    FCD := Value;
end;

procedure TEmpresaFilial_SIATD.SetESTMIN(const Value: currency);
begin
    FESTMIN := Value;
end;

procedure TEmpresaFilial_SIATD.SetESTMAX(const Value: currency);
begin
    FESTMAX := Value;
end;

procedure TEmpresaFilial_SIATD.SetESTMIND(const Value: currency);
begin
    FESTMIND := Value;
end;

procedure TEmpresaFilial_SIATD.SetESTMAXD(const Value: currency);
begin
    FESTMAXD := Value;
end;

procedure TEmpresaFilial_SIATD.SetMESESEST(const Value: currency);
begin
    FMESESEST := Value;
end;

procedure TEmpresaFilial_SIATD.SetFECHAMENTO(const Value: string);
begin
    FFECHAMENTO := Value;
end;

procedure TEmpresaFilial_SIATD.SetCONSUMIDOR(const Value: string);
begin
    FCONSUMIDOR := Value;
end;

procedure TEmpresaFilial_SIATD.SetEXPORTACAO(const Value: string);
begin
    FEXPORTACAO := Value;
end;

procedure TEmpresaFilial_SIATD.SetATUALIZADO(const Value: string);
begin
    FATUALIZADO := Value;
end;

procedure TEmpresaFilial_SIATD.SetTIPNOTA(const Value: string);
begin
    FTIPNOTA := Value;
end;

procedure TEmpresaFilial_SIATD.SetUSAWMS(const Value: string);
begin
    FUSAWMS := Value;
end;

procedure TEmpresaFilial_SIATD.SetPROCON(const Value: string);
begin
    FPROCON := Value;
end;

procedure TEmpresaFilial_SIATD.SetVENDEDOR(const Value: string);
begin
    FVENDEDOR := Value;
end;

procedure TEmpresaFilial_SIATD.SetD_E_L_E_T_(const Value: string);
begin
    FD_E_L_E_T_ := Value;
end;

procedure TEmpresaFilial_SIATD.SetUSUARIO_PROTHEUS(const Value: string);
begin
    FUSUARIO_PROTHEUS := Value;
end;

procedure TEmpresaFilial_SIATD.SetSENHA_PROTHEUS(const Value: string);
begin
    FSENHA_PROTHEUS := Value;
end;

procedure TEmpresaFilial_SIATD.SetPAF_ECF(const Value: string);
begin
    FPAF_ECF := Value;
end;

procedure TEmpresaFilial_SIATD.SetFILIAL_INTEG_PROTHEUS(const Value: string);
begin
    FFILIAL_INTEG_PROTHEUS := Value;
end;

procedure TEmpresaFilial_SIATD.SetFILIAL_INTEG_SIATD30(const Value: string);
begin
    FFILIAL_INTEG_SIATD30 := Value;
end;

procedure TEmpresaFilial_SIATD.SetFILIAL_INTEG_NFCE(const Value: string);
begin
    FFILIAL_INTEG_NFCE := Value;
end;

procedure TEmpresaFilial_SIATD.SetORC_ENV_EMAIL(const Value: string);
begin
    FORC_ENV_EMAIL := Value;
end;

procedure TEmpresaFilial_SIATD.SetFILIAL_INTEG_COMPRAS(const Value: string);
begin
    FFILIAL_INTEG_COMPRAS := Value;
end;

procedure TEmpresaFilial_SIATD.SetGRP_FILIAL(const Value: string);
begin
    FGRP_FILIAL := Value;
end;

procedure TEmpresaFilial_SIATD.SetFILIAL_CHUBB(const Value: string);
begin
    FFILIAL_CHUBB := Value;
end;

procedure TEmpresaFilial_SIATD.SetFILIAL_INTEG_CAIXA_TOTVS(const Value: string);
begin
    FFILIAL_INTEG_CAIXA_TOTVS := Value;
end;

procedure TEmpresaFilial_SIATD.SetGRP_REGIONAL(const Value: string);
begin
    FGRP_REGIONAL := Value;
end;

procedure TEmpresaFilial_SIATD.SetR_E_C_N_O_(const Value: integer);
begin
    FR_E_C_N_O_ := Value;
end;

end.
