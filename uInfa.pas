unit uInfa;

interface

uses
  Forms, Classes, Controls, StdCtrls, Types, ExtCtrls, SysUtils, Windows,
  Messages, IniFiles;

type
  TfInfa = class(TForm)
    stInfa: TStaticText;
    Timer1: TTimer;
    stVrem: TStaticText;
    procedure FormShow(Sender: TObject);
    procedure stInfaClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  public
    Sekcia, Punkt: String;  //Секция и пункт в ini
  end;
  TPoz = class(TThread)
  protected
    procedure Execute; override;
  end;

var
  fInfa: TfInfa;
  Pozicia: TPoz;

procedure Podskazka;

implementation

uses uAvto;

{$R *.dfm}

//==============================================================================

procedure TfInfa.FormCreate(Sender: TObject);
begin
  Pozicia:=TPoz.Create(False);
  Pozicia.Priority:=tpLowest;
  Pozicia.FreeOnTerminate:=True;

  Top:=-200;
  Left:=-350;
end;

procedure TfInfa.FormDestroy(Sender: TObject);
begin
  Pozicia.Terminate;
end;

procedure TfInfa.FormShow(Sender: TObject);
begin
  stInfa.Width:=307;
  stInfa.Height:=75;

  AlphaBlendValue:=255;
  Timer1.Enabled:=True;

  Podskazka;
  stVrem.Left:=stInfa.Width-20;
end;

procedure TfInfa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Timer1.Enabled:=False;
  Timer1.Interval:=1000;
  Timer1.Tag:=0;
  stVrem.Caption:='10';
end;

//==============================================================================

procedure TfInfa.stInfaClick(Sender: TObject);
begin
  Close;
end;

procedure TfInfa.Timer1Timer(Sender: TObject);
begin
  If stVrem.Caption<>'0' then
    stVrem.Caption:=IntToStr(StrToInt(stVrem.Caption)-1);

  If Timer1.Tag=1 then
  Begin
    if AlphaBlendValue>=3 then
      AlphaBlendValue:=AlphaBlendValue-3
    else
    begin
      stVrem.Caption:='10';
      Timer1.Enabled:=False;
      Timer1.Interval:=1000;
      Timer1.Tag:=0;
      Close;
    end;
  End
  Else if stVrem.Caption='0' then
  Begin
    Timer1.Tag:=1;
    Timer1.Interval:=10;
  End
end;

//==============================================================================
//------------------------------------------------------------------------------

procedure Podskazka;
const
  Nema = ' Справка по данному элементу не найдена';
  Netu = ' Не знаю (пока;)';
var
  ns: Byte; //Счётчик строк сообщения 
  p: Word;
  Str, iStr: String;  //Строка для вывода и прочитанная из файла
  iFail: TIniFile;
begin
       If fInfa.Sekcia='III'        then  fInfa.Sekcia:='GTA III'
  Else if fInfa.Sekcia='VCOsn'      then  fInfa.Sekcia:='GTA VC'
  Else if fInfa.Sekcia='VCDopVoda'  then  fInfa.Sekcia:='GTA VC voda'
  Else if fInfa.Sekcia='VCDopMoto'  then  fInfa.Sekcia:='GTA VC moto'
  Else if fInfa.Sekcia='VCDopAvia'  then  fInfa.Sekcia:='GTA VC avia'
  Else if fInfa.Sekcia='SA'         then  fInfa.Sekcia:='GTA SA'
  Else if fInfa.Sekcia='IVOsn'      then  fInfa.Sekcia:='GTA IV'
  Else if fInfa.Sekcia='IVDopVoda'  then  fInfa.Sekcia:='GTA IV voda'
  Else if fInfa.Sekcia='IVDopMoto'  then  fInfa.Sekcia:='GTA IV moto'
  Else if fInfa.Sekcia='IVDopAvia'  then  fInfa.Sekcia:='GTA IV avia'
  Else if fInfa.Sekcia='IVAnim'     then  fInfa.Sekcia:='GTA IV anim';

  iFail:=TIniFile.Create(ExtractFileDir(Application.ExeName)+'\Avto.pom');
  iStr:=iFail.ReadString(fInfa.Sekcia, fInfa.Punkt, Nema);
  iFail.Free;

  Str:='';
  ns:=1;
  If iStr=Nema then
    Str:=Nema
  Else if iStr='' then
    Str:=Netu
  Else
  Begin
    repeat
      p:=Pos('#', iStr);
      if p<>0 then
      begin
        Str:=Str+Copy(iStr, 1, p-1)+#13#10;
        Delete(iStr, 1, p);
        Inc(ns);
      end
      else
        Str:=Str+iStr;
    until p=0;
  End;

  Case ns of
    6:  fInfa.stInfa.Height:=90;
    7:  fInfa.stInfa.Height:=103;
    8:  fInfa.stInfa.Height:=118;
    9:  fInfa.stInfa.Height:=131;
    10: fInfa.stInfa.Height:=146;
  End;//Case ns of
  {fInfa.stInfa.AutoSize:=True;
  fInfa.stInfa.Width:=307;
  fInfa.stInfa.AutoSize:=False;}

  fInfa.stInfa.Caption:=Str;
end;

//------------------------------------------------------------------------------
//==============================================================================

procedure TPoz.Execute;
var
  l: Word;
begin
  While not Terminated do
  Begin
    If fInfa.Visible then
    Begin
      l:=(fGlav.Width - fGlav.ClientWidth) DIV 2;
      fInfa.Top:=fGlav.Top + fGlav.Height - fGlav.ClientHeight - l;
      fInfa.Left:=fGlav.Left + l + 2;
    End;
  End;
end;

end.
