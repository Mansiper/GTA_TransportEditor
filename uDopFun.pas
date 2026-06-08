unit uDopFun;

interface

uses SysUtils, Dialogs, Forms, StdCtrls;

function KtoTS(Str: String): String; //Для загрузки анимации транспорта у GTA IV
procedure ZagruzkaTip;    //Заполнение ComboBox по типу транспорта
procedure ZagruzkaTS;     //Заполнение ComboBox по названию транспорта
//Вывод текстового сообщения
procedure Soobschenie(Str: String; Cvet: Integer; Mal: Boolean=True);
//Вывод оконного сообщения
function MsgDlg(Verh, Tekst: String; Tip: TMsgDlgType; Knopki: TMsgDlgButtons;
  KnTekst: Array of String): Byte;

implementation

uses uAvto, Controls;

//==============================================================================

function KtoTS(Str: String): String;
begin
  Case StrToInt(Str) of
    0:  Result:='standard car';
    1:  Result:='low car';
    2:  Result:='truck';
    3:  Result:='std bike';
    4:  Result:='sport bike';
    5:  Result:='vespa bike';
    6:  Result:='harley bike';
    7:  Result:='dirt bike';
    8:  Result:='wayfarer bike';
    9:  Result:='bmx bike';
    10: Result:='mtb bike';
    11: Result:='choppa bike';
    12: Result:='quad bike';
    13: Result:='van';
    14: Result:='rustler';
    15: Result:='coach';
    16: Result:='bus';
    17: Result:='dozer';
    18: Result:='kart';
    19: Result:='convertible';
    20: Result:='mtruck';
    21: Result:='train carriage';
    22: Result:='std high';
    23: Result:='hover';
    24: Result:='tank';
    25: Result:='bf inj';
    26: Result:='lear';
    27: Result:='harrier';
    28: Result:='std but upright';
    29: Result:='nevada';
  End;
end;

//==============================================================================

procedure ZagruzkaTip;
begin
  Case TekIgra of
    1:  fGlav.cbTip.Items.Text:='Транспортное средство';
    2:  fGlav.cbTip.Items.Text:='Основные'+#13#10+
          'Дополнения для водных ТС'+#13#10+
          'Дополнения для мото- и вело-'+#13#10+
          'Дополнения для авиатранспорта';
    3:  fGlav.cbTip.Items.Text:='';
    4:  fGlav.cbTip.Items.Text:='Основные'+#13#10+
          'Дополнения для водных ТС'+#13#10+
          'Дополнения для мото- и вело-'+#13#10+
          'Дополнения для авиатранспорта'+#13#10+
          'Анимация';
  End;
  fGlav.cbTip.ItemIndex:=0;
end;

//==============================================================================

procedure ZagruzkaTS;
var
  i: Byte;
begin
  fGlav.cbTS.Tag:=-1;
  fGlav.cbTS.Items.Clear;
  Case TekIgra of
    1:  if Length(III)>1 then
          for i:=0 to Length(III)-2 do
            if III[i][0]<>'' then fGlav.cbTS.Items.Add(III[i][0]);
    //---------------
    2:  if fGlav.cbTip.ItemIndex=0 then       //Основные
        begin
          fGlav.Height:=386;
          fGlav.Notebook1.ActivePage:='VCOsn';
          if Length(VCOsn)>1 then
            for i:=0 to Length(VCOsn)-2 do
              if VCOsn[i][0]<>'' then fGlav.cbTS.Items.Add(VCOsn[i][0]);
        end
        else if fGlav.cbTip.ItemIndex=1 then  //Дополнения для водных ТС
        begin
          fGlav.Height:=232;
          fGlav.Notebook1.ActivePage:='VCDopVoda';
          if Length(VCDopVoda)>1 then
            for i:=0 to Length(VCDopVoda)-2 do
              if VCDopVoda[i][0]<>'' then fGlav.cbTS.Items.Add(VCDopVoda[i][0]);
        end
        else if fGlav.cbTip.ItemIndex=2 then  //Дополнения для мото- и вело-
        begin
          fGlav.Height:=232;
          fGlav.Notebook1.ActivePage:='VCDopMoto';
          if Length(VCDopMoto)>1 then
            for i:=0 to Length(VCDopMoto)-2 do
              if VCDopMoto[i][0]<>'' then fGlav.cbTS.Items.Add(VCDopMoto[i][0]);
        end
        else if fGlav.cbTip.ItemIndex=3 then  //Дополнения для авиатранспорта
        begin
          fGlav.Height:=270;
          fGlav.Notebook1.ActivePage:='VCDopAvia';
          if Length(VCDopAvia)>1 then
            for i:=0 to Length(VCDopAvia)-2 do
              if VCDopAvia[i][0]<>'' then fGlav.cbTS.Items.Add(VCDopAvia[i][0]);
        end;
    //---------------
    3:  ;
    //---------------
    4:  if fGlav.cbTip.ItemIndex=0 then       //Основные
        begin
          fGlav.Height:=424;
          fGlav.Notebook1.ActivePage:='IVOsn';
          if Length(IVOsn)>1 then
            for i:=0 to Length(IVOsn)-2 do
              if IVOsn[i][0]<>'' then fGlav.cbTS.Items.Add(IVOsn[i][0]);
        end
        else if fGlav.cbTip.ItemIndex=1 then  //Дополнения для водных ТС
        begin
          fGlav.Height:=270;
          fGlav.Notebook1.ActivePage:='IVDopVoda';
          if Length(IVDopVoda)>1 then
            for i:=0 to Length(IVDopVoda)-2 do
              if IVDopVoda[i][0]<>'' then fGlav.cbTS.Items.Add(IVDopVoda[i][0]);
        end
        else if fGlav.cbTip.ItemIndex=2 then  //Дополнения для мото- и вело-
        begin
          fGlav.Height:=232;
          fGlav.Notebook1.ActivePage:='IVDopMoto';
          if Length(IVDopMoto)>1 then
            for i:=0 to Length(IVDopMoto)-2 do
              if IVDopMoto[i][0]<>'' then fGlav.cbTS.Items.Add(IVDopMoto[i][0]);
        end
        else if fGlav.cbTip.ItemIndex=3 then  //Дополнения для авиатранспорта
        begin
          fGlav.Height:=310;
          fGlav.Notebook1.ActivePage:='IVDopAvia';
          if Length(IVDopAvia)>1 then
            for i:=0 to Length(IVDopAvia)-2 do
              if IVDopAvia[i][0]<>'' then fGlav.cbTS.Items.Add(IVDopAvia[i][0]);
        end
        else if fGlav.cbTip.ItemIndex=4 then  //Анимация
        begin
          fGlav.Height:=270;
          fGlav.Notebook1.ActivePage:='IVAnim';
          if Length(IVAnim)>1 then
            for i:=0 to Length(IVAnim)-2 do
              if IVAnim[i][0]<>'' then fGlav.cbTS.Items.Add(KtoTS(IVAnim[i][0]));
        end;
  End;
end;

//==============================================================================

procedure Soobschenie(Str: String; Cvet: Integer; Mal: Boolean=True);
const
  clRed = $000000FF;
  clGreen = $00008000;
begin
  fGlav.lSoob.Caption:=Str;
  fGlav.lSoob.Font.Color:=Cvet;
  If not Mal then
  Begin
    fGlav.lSoob.Font.Size:=8;
    fGlav.lSoob.Top:=48;
    fGlav.lSoob.Height:=26;
  End;

  fGlav.tSoob.Enabled:=False;
  fGlav.tSoob.Enabled:=True;
end;

//==============================================================================

function MsgDlg(Verh, Tekst: String; Tip: TMsgDlgType; Knopki: TMsgDlgButtons;
  KnTekst: Array of String): Byte;
const
  crHandPoint	= -21;
var
  i, k: Byte;
  MD: TForm;
begin
  MD:=CreateMessageDialog(Tekst, Tip, Knopki);
  MD.Caption:=Verh;
  k:=0;
  For i:=0 to MD.ControlCount-1 do
  Begin
    if MD.Controls[i] is TButton then
    begin
      (MD.Controls[i] as TButton).Cursor:=crHandPoint;
      (MD.Controls[i] as TButton).Caption:=KnTekst[k];
      Inc(k);
    end;
  End;//For

  MD.ShowModal;
  Result:=MD.ModalResult;
end;

end.
