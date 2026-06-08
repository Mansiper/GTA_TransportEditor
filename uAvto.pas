unit uAvto;

interface

uses
  Forms, Classes, Controls, StdCtrls, ExtCtrls, Graphics, Buttons, Windows,
  SysUtils, Dialogs, FileCtrl, Messages;

type
  TfGlav = class(TForm)
    rbGTA4: TRadioButton;
    rbGTASA: TRadioButton;
    rbGTAVC: TRadioButton;
    rbGTA3: TRadioButton;
    bSohr: TButton;
    bVyhod: TButton;
    lPut: TLabel;
    bVybor: TButton;
    iDobro: TImage;
    Notebook1: TNotebook;
    cbTip: TComboBox;
    pPolosa: TPanel;
    bbTipInfa: TBitBtn;
    stInfa: TStaticText;
    cbTS: TComboBox;
    tSoob: TTimer;
    lSoob: TLabel;
    tInfa: TTimer;
    lGTAIII1: TLabel;
    eGTAIII1: TEdit;
    lGTAIII2: TLabel;
    eGTAIII2: TEdit;
    lGTAIII3: TLabel;
    eGTAIII3: TEdit;
    lGTAIII4: TLabel;
    eGTAIII4: TEdit;
    lGTAIII5: TLabel;
    eGTAIII5: TEdit;
    lGTAIII6: TLabel;
    eGTAIII6: TEdit;
    lGTAIII7: TLabel;
    eGTAIII7: TEdit;
    lGTAIII8: TLabel;
    eGTAIII8: TEdit;
    lGTAIII9: TLabel;
    eGTAIII9: TEdit;
    lGTAIII10: TLabel;
    eGTAIII10: TEdit;
    lGTAIII11: TLabel;
    eGTAIII11: TEdit;
    lGTAIII12: TLabel;
    eGTAIII12: TEdit;
    lGTAIII13: TLabel;
    eGTAIII13: TEdit;
    lGTAIII14: TLabel;
    eGTAIII14: TEdit;
    lGTAIII15: TLabel;
    eGTAIII15: TEdit;
    lGTAIII16: TLabel;
    eGTAIII16: TEdit;
    lGTAIII17: TLabel;
    eGTAIII17: TEdit;
    lGTAIII18: TLabel;
    eGTAIII18: TEdit;
    lGTAIII19: TLabel;
    eGTAIII19: TEdit;
    lGTAIII20: TLabel;
    eGTAIII20: TEdit;
    lGTAIII21: TLabel;
    eGTAIII21: TEdit;
    lGTAIII22: TLabel;
    eGTAIII22: TEdit;
    lGTAIII23: TLabel;
    eGTAIII23: TEdit;
    lGTAIII24: TLabel;
    eGTAIII24: TEdit;
    lGTAIII25: TLabel;
    eGTAIII25: TEdit;
    lGTAIII26: TLabel;
    eGTAIII26: TEdit;
    lGTAIII27: TLabel;
    eGTAIII27: TEdit;
    lGTAIII28: TLabel;
    eGTAIII28: TEdit;
    lGTAIII29: TLabel;
    eGTAIII29: TEdit;
    lGTAIII30: TLabel;
    eGTAIII30: TEdit;
    lGTAIII31: TLabel;
    eGTAIII31: TEdit;
    bOtkat: TButton;
    bRezerv: TButton;
    lVCOsn1: TLabel;
    lVCOsn2: TLabel;
    lVCOsn3: TLabel;
    lVCOsn4: TLabel;
    lVCOsn5: TLabel;
    lVCOsn6: TLabel;
    lVCOsn7: TLabel;
    lVCOsn8: TLabel;
    lVCOsn9: TLabel;
    lVCOsn10: TLabel;
    lVCOsn11: TLabel;
    lVCOsn12: TLabel;
    lVCOsn13: TLabel;
    lVCOsn14: TLabel;
    lVCOsn15: TLabel;
    lVCOsn16: TLabel;
    lVCOsn17: TLabel;
    lVCOsn18: TLabel;
    lVCOsn19: TLabel;
    lVCOsn20: TLabel;
    lVCOsn21: TLabel;
    lVCOsn22: TLabel;
    lVCOsn23: TLabel;
    lVCOsn24: TLabel;
    lVCOsn25: TLabel;
    lVCOsn26: TLabel;
    lVCOsn27: TLabel;
    lVCOsn28: TLabel;
    lVCOsn29: TLabel;
    lVCOsn30: TLabel;
    lVCOsn31: TLabel;
    eVCOsn1: TEdit;
    eVCOsn2: TEdit;
    eVCOsn3: TEdit;
    eVCOsn4: TEdit;
    eVCOsn5: TEdit;
    eVCOsn6: TEdit;
    eVCOsn7: TEdit;
    eVCOsn8: TEdit;
    eVCOsn9: TEdit;
    eVCOsn10: TEdit;
    eVCOsn11: TEdit;
    eVCOsn12: TEdit;
    eVCOsn13: TEdit;
    eVCOsn14: TEdit;
    eVCOsn15: TEdit;
    eVCOsn16: TEdit;
    eVCOsn17: TEdit;
    eVCOsn18: TEdit;
    eVCOsn19: TEdit;
    eVCOsn20: TEdit;
    eVCOsn21: TEdit;
    eVCOsn22: TEdit;
    eVCOsn23: TEdit;
    eVCOsn24: TEdit;
    eVCOsn25: TEdit;
    eVCOsn26: TEdit;
    eVCOsn27: TEdit;
    eVCOsn28: TEdit;
    eVCOsn29: TEdit;
    eVCOsn30: TEdit;
    eVCOsn31: TEdit;
    lVCOsn32: TLabel;
    eVCOsn32: TEdit;
    lIVDopVoda1: TLabel;
    lIVDopVoda2: TLabel;
    lIVDopVoda3: TLabel;
    lIVDopVoda4: TLabel;
    lIVDopVoda5: TLabel;
    lIVDopVoda6: TLabel;
    lIVDopVoda7: TLabel;
    lIVDopVoda8: TLabel;
    lIVDopVoda9: TLabel;
    lIVDopVoda10: TLabel;
    lIVDopVoda11: TLabel;
    lIVDopVoda12: TLabel;
    lIVDopVoda18: TLabel;
    lIVDopVoda19: TLabel;
    lIVDopVoda13: TLabel;
    lIVDopVoda14: TLabel;
    lIVDopVoda15: TLabel;
    lIVDopVoda16: TLabel;
    lIVDopVoda17: TLabel;
    eIVDopVoda1: TEdit;
    eIVDopVoda2: TEdit;
    eIVDopVoda3: TEdit;
    eIVDopVoda4: TEdit;
    eIVDopVoda5: TEdit;
    eIVDopVoda6: TEdit;
    eIVDopVoda7: TEdit;
    eIVDopVoda8: TEdit;
    eIVDopVoda9: TEdit;
    eIVDopVoda10: TEdit;
    eIVDopVoda11: TEdit;
    eIVDopVoda12: TEdit;
    eIVDopVoda18: TEdit;
    eIVDopVoda19: TEdit;
    eIVDopVoda13: TEdit;
    eIVDopVoda14: TEdit;
    eIVDopVoda15: TEdit;
    eIVDopVoda16: TEdit;
    eIVDopVoda17: TEdit;
    lIVDopMoto1: TLabel;
    lIVDopMoto2: TLabel;
    lIVDopMoto3: TLabel;
    lIVDopMoto4: TLabel;
    lIVDopMoto5: TLabel;
    lIVDopMoto6: TLabel;
    lIVDopMoto7: TLabel;
    lIVDopMoto8: TLabel;
    lIVDopMoto9: TLabel;
    lIVDopMoto10: TLabel;
    lIVDopMoto11: TLabel;
    lIVDopMoto12: TLabel;
    lIVDopMoto13: TLabel;
    lIVDopMoto14: TLabel;
    lIVDopMoto15: TLabel;
    eIVDopMoto1: TEdit;
    eIVDopMoto2: TEdit;
    eIVDopMoto3: TEdit;
    eIVDopMoto4: TEdit;
    eIVDopMoto5: TEdit;
    eIVDopMoto6: TEdit;
    eIVDopMoto7: TEdit;
    eIVDopMoto8: TEdit;
    eIVDopMoto9: TEdit;
    eIVDopMoto10: TEdit;
    eIVDopMoto11: TEdit;
    eIVDopMoto12: TEdit;
    eIVDopMoto13: TEdit;
    eIVDopMoto14: TEdit;
    eIVDopMoto15: TEdit;
    lIVDopAvia1: TLabel;
    lIVDopAvia2: TLabel;
    lIVDopAvia3: TLabel;
    lIVDopAvia4: TLabel;
    lIVDopAvia5: TLabel;
    lIVDopAvia6: TLabel;
    lIVDopAvia7: TLabel;
    lIVDopAvia8: TLabel;
    lIVDopAvia9: TLabel;
    lIVDopAvia10: TLabel;
    lIVDopAvia11: TLabel;
    lIVDopAvia12: TLabel;
    lIVDopAvia13: TLabel;
    lIVDopAvia14: TLabel;
    lIVDopAvia15: TLabel;
    lIVDopAvia16: TLabel;
    lIVDopAvia17: TLabel;
    lIVDopAvia18: TLabel;
    lIVDopAvia19: TLabel;
    lIVDopAvia20: TLabel;
    lIVDopAvia21: TLabel;
    lIVDopAvia22: TLabel;
    eIVDopAvia1: TEdit;
    eIVDopAvia2: TEdit;
    eIVDopAvia3: TEdit;
    eIVDopAvia4: TEdit;
    eIVDopAvia5: TEdit;
    eIVDopAvia6: TEdit;
    eIVDopAvia7: TEdit;
    eIVDopAvia8: TEdit;
    eIVDopAvia9: TEdit;
    eIVDopAvia10: TEdit;
    eIVDopAvia11: TEdit;
    eIVDopAvia12: TEdit;
    eIVDopAvia13: TEdit;
    eIVDopAvia14: TEdit;
    eIVDopAvia15: TEdit;
    eIVDopAvia16: TEdit;
    eIVDopAvia17: TEdit;
    eIVDopAvia18: TEdit;
    eIVDopAvia19: TEdit;
    eIVDopAvia20: TEdit;
    eIVDopAvia21: TEdit;
    eIVDopAvia22: TEdit;
    lIVAnim1: TLabel;
    lIVAnim2: TLabel;
    lIVAnim3: TLabel;
    lIVAnim4: TLabel;
    lIVAnim5: TLabel;
    lIVAnim6: TLabel;
    lIVAnim7: TLabel;
    lIVAnim8: TLabel;
    lIVAnim9: TLabel;
    lIVAnim10: TLabel;
    lIVAnim11: TLabel;
    lIVAnim12: TLabel;
    lIVAnim13: TLabel;
    lIVAnim14: TLabel;
    lIVAnim15: TLabel;
    lIVAnim16: TLabel;
    lIVAnim17: TLabel;
    lIVAnim18: TLabel;
    lIVAnim19: TLabel;
    eIVAnim1: TEdit;
    eIVAnim2: TEdit;
    eIVAnim3: TEdit;
    eIVAnim4: TEdit;
    eIVAnim5: TEdit;
    eIVAnim6: TEdit;
    eIVAnim7: TEdit;
    eIVAnim8: TEdit;
    eIVAnim9: TEdit;
    eIVAnim10: TEdit;
    eIVAnim11: TEdit;
    eIVAnim12: TEdit;
    eIVAnim13: TEdit;
    eIVAnim14: TEdit;
    eIVAnim15: TEdit;
    eIVAnim16: TEdit;
    eIVAnim17: TEdit;
    eIVAnim18: TEdit;
    eIVAnim19: TEdit;
    lIVAnim20: TLabel;
    eIVAnim20: TEdit;
    Label211: TLabel;
    Label212: TLabel;
    Label213: TLabel;
    Label214: TLabel;
    Label215: TLabel;
    Label216: TLabel;
    Label217: TLabel;
    Label218: TLabel;
    Label219: TLabel;
    Label220: TLabel;
    Label221: TLabel;
    Label222: TLabel;
    Label223: TLabel;
    Label224: TLabel;
    Label225: TLabel;
    Label226: TLabel;
    Label227: TLabel;
    Label228: TLabel;
    Label229: TLabel;
    Label230: TLabel;
    Label231: TLabel;
    Label232: TLabel;
    Label233: TLabel;
    Label234: TLabel;
    Label235: TLabel;
    Label236: TLabel;
    Label237: TLabel;
    Label238: TLabel;
    Label239: TLabel;
    Label240: TLabel;
    Label241: TLabel;
    Edit211: TEdit;
    Edit212: TEdit;
    Edit213: TEdit;
    Edit214: TEdit;
    Edit215: TEdit;
    Edit216: TEdit;
    Edit217: TEdit;
    Edit218: TEdit;
    Edit219: TEdit;
    Edit220: TEdit;
    Edit221: TEdit;
    Edit222: TEdit;
    Edit223: TEdit;
    Edit224: TEdit;
    Edit225: TEdit;
    Edit226: TEdit;
    Edit227: TEdit;
    Edit228: TEdit;
    Edit229: TEdit;
    Edit230: TEdit;
    Edit231: TEdit;
    Edit232: TEdit;
    Edit233: TEdit;
    Edit234: TEdit;
    Edit235: TEdit;
    Edit236: TEdit;
    Edit237: TEdit;
    Edit238: TEdit;
    Edit239: TEdit;
    Edit240: TEdit;
    Edit241: TEdit;
    Label242: TLabel;
    Label243: TLabel;
    Label244: TLabel;
    Label245: TLabel;
    Edit242: TEdit;
    Edit243: TEdit;
    Edit244: TEdit;
    Edit245: TEdit;
    lGTAIVOsn1: TLabel;
    lGTAIVOsn2: TLabel;
    lGTAIVOsn3: TLabel;
    lGTAIVOsn4: TLabel;
    lGTAIVOsn5: TLabel;
    lGTAIVOsn6: TLabel;
    lGTAIVOsn7: TLabel;
    lGTAIVOsn8: TLabel;
    lGTAIVOsn9: TLabel;
    lGTAIVOsn10: TLabel;
    lGTAIVOsn11: TLabel;
    lGTAIVOsn12: TLabel;
    lGTAIVOsn13: TLabel;
    lGTAIVOsn14: TLabel;
    lGTAIVOsn15: TLabel;
    lGTAIVOsn16: TLabel;
    lGTAIVOsn17: TLabel;
    lGTAIVOsn18: TLabel;
    lGTAIVOsn19: TLabel;
    lGTAIVOsn20: TLabel;
    lGTAIVOsn21: TLabel;
    lGTAIVOsn22: TLabel;
    lGTAIVOsn23: TLabel;
    lGTAIVOsn24: TLabel;
    lGTAIVOsn25: TLabel;
    lGTAIVOsn36: TLabel;
    lGTAIVOsn26: TLabel;
    lGTAIVOsn27: TLabel;
    lGTAIVOsn28: TLabel;
    lGTAIVOsn29: TLabel;
    eGTAIVOsn1: TEdit;
    eGTAIVOsn2: TEdit;
    eGTAIVOsn3: TEdit;
    eGTAIVOsn4: TEdit;
    eGTAIVOsn5: TEdit;
    eGTAIVOsn6: TEdit;
    eGTAIVOsn7: TEdit;
    eGTAIVOsn8: TEdit;
    eGTAIVOsn9: TEdit;
    eGTAIVOsn10: TEdit;
    eGTAIVOsn11: TEdit;
    eGTAIVOsn12: TEdit;
    eGTAIVOsn13: TEdit;
    eGTAIVOsn14: TEdit;
    eGTAIVOsn15: TEdit;
    eGTAIVOsn16: TEdit;
    eGTAIVOsn17: TEdit;
    eGTAIVOsn18: TEdit;
    eGTAIVOsn19: TEdit;
    eGTAIVOsn20: TEdit;
    eGTAIVOsn21: TEdit;
    eGTAIVOsn22: TEdit;
    eGTAIVOsn23: TEdit;
    eGTAIVOsn24: TEdit;
    eGTAIVOsn25: TEdit;
    eGTAIVOsn36: TEdit;
    eGTAIVOsn26: TEdit;
    eGTAIVOsn27: TEdit;
    eGTAIVOsn28: TEdit;
    eGTAIVOsn29: TEdit;
    lGTAIVOsn31: TLabel;
    lGTAIVOsn32: TLabel;
    lGTAIVOsn33: TLabel;
    eGTAIVOsn31: TEdit;
    eGTAIVOsn32: TEdit;
    eGTAIVOsn33: TEdit;
    lGTAIVOsn30: TLabel;
    eGTAIVOsn30: TEdit;
    lGTAIVOsn34: TLabel;
    lGTAIVOsn35: TLabel;
    eGTAIVOsn34: TEdit;
    eGTAIVOsn35: TEdit;
    lVCDopVoda1: TLabel;
    lVCDopVoda2: TLabel;
    lVCDopVoda3: TLabel;
    lVCDopVoda4: TLabel;
    lVCDopVoda5: TLabel;
    lVCDopVoda6: TLabel;
    lVCDopVoda7: TLabel;
    lVCDopVoda8: TLabel;
    lVCDopVoda9: TLabel;
    lVCDopVoda10: TLabel;
    lVCDopVoda11: TLabel;
    lVCDopVoda12: TLabel;
    lVCDopVoda13: TLabel;
    lVCDopVoda14: TLabel;
    eVCDopVoda1: TEdit;
    eVCDopVoda2: TEdit;
    eVCDopVoda3: TEdit;
    eVCDopVoda4: TEdit;
    eVCDopVoda5: TEdit;
    eVCDopVoda6: TEdit;
    eVCDopVoda7: TEdit;
    eVCDopVoda8: TEdit;
    eVCDopVoda9: TEdit;
    eVCDopVoda10: TEdit;
    eVCDopVoda11: TEdit;
    eVCDopVoda12: TEdit;
    eVCDopVoda13: TEdit;
    eVCDopVoda14: TEdit;
    lVCDopMoto1: TLabel;
    lVCDopMoto2: TLabel;
    lVCDopMoto3: TLabel;
    lVCDopMoto4: TLabel;
    lVCDopMoto5: TLabel;
    lVCDopMoto6: TLabel;
    lVCDopMoto7: TLabel;
    lVCDopMoto8: TLabel;
    lVCDopMoto9: TLabel;
    lVCDopMoto10: TLabel;
    lVCDopMoto11: TLabel;
    lVCDopMoto12: TLabel;
    lVCDopMoto13: TLabel;
    lVCDopMoto14: TLabel;
    lVCDopMoto15: TLabel;
    eVCDopMoto1: TEdit;
    eVCDopMoto2: TEdit;
    eVCDopMoto3: TEdit;
    eVCDopMoto4: TEdit;
    eVCDopMoto5: TEdit;
    eVCDopMoto6: TEdit;
    eVCDopMoto7: TEdit;
    eVCDopMoto8: TEdit;
    eVCDopMoto9: TEdit;
    eVCDopMoto10: TEdit;
    eVCDopMoto11: TEdit;
    eVCDopMoto12: TEdit;
    eVCDopMoto13: TEdit;
    eVCDopMoto14: TEdit;
    eVCDopMoto15: TEdit;
    lVCDopAvia1: TLabel;
    lVCDopAvia2: TLabel;
    lVCDopAvia3: TLabel;
    lVCDopAvia4: TLabel;
    lVCDopAvia5: TLabel;
    lVCDopAvia6: TLabel;
    lVCDopAvia7: TLabel;
    lVCDopAvia8: TLabel;
    lVCDopAvia9: TLabel;
    lVCDopAvia10: TLabel;
    lVCDopAvia11: TLabel;
    lVCDopAvia12: TLabel;
    lVCDopAvia13: TLabel;
    lVCDopAvia14: TLabel;
    lVCDopAvia15: TLabel;
    lVCDopAvia16: TLabel;
    lVCDopAvia17: TLabel;
    lVCDopAvia18: TLabel;
    eVCDopAvia1: TEdit;
    eVCDopAvia2: TEdit;
    eVCDopAvia3: TEdit;
    eVCDopAvia4: TEdit;
    eVCDopAvia5: TEdit;
    eVCDopAvia6: TEdit;
    eVCDopAvia7: TEdit;
    eVCDopAvia8: TEdit;
    eVCDopAvia9: TEdit;
    eVCDopAvia10: TEdit;
    eVCDopAvia11: TEdit;
    eVCDopAvia12: TEdit;
    eVCDopAvia13: TEdit;
    eVCDopAvia14: TEdit;
    eVCDopAvia15: TEdit;
    eVCDopAvia16: TEdit;
    eVCDopAvia17: TEdit;
    eVCDopAvia18: TEdit;
    procedure rbGTA4Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bSohrClick(Sender: TObject);
    procedure bVyhodClick(Sender: TObject);
    procedure bVyborClick(Sender: TObject);
    procedure cbTipChange(Sender: TObject);
    procedure tSoobTimer(Sender: TObject);
    procedure bbTipInfaClick(Sender: TObject);
    procedure tInfaTimer(Sender: TObject);
    procedure cbTSChange(Sender: TObject);
    procedure bbTipInfaExit(Sender: TObject);
    procedure bRezervClick(Sender: TObject);
    procedure bOtkatClick(Sender: TObject);
    procedure eGTAIII1KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure eGTAIVOsn1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  end;

var
  fGlav: TfGlav;
  TekIgra: Byte=4;      //Текущая выбранная игра
  PutFailIII: String;   //Путь к файлу для GTA ]I[
  PutFailVC: String;    //Путь к файлу для GTA VC
  PutFailSA: String;    //Путь к файлу для GTA SA
  PutFailIV: String;    //Путь к файлу для GTA IV
  III: Array of Array of String;      //Массив полученных значений для GTA ]I[
  VCOsn: Array of Array of String;    //Массив полученных значений для GTA VC (1)
  VCDopVoda: Array of Array of String;//Массив полученных значений для GTA VC (2)
  VCDopMoto: Array of Array of String;//Массив полученных значений для GTA VC (3)
  VCDopAvia: Array of Array of String;//Массив полученных значений для GTA VC (4)
  SA: Array of Array of String;       //Массив полученных значений для GTA SA
  IVOsn: Array of Array of String;    //Массив полученных значений для GTA IV (1)
  IVDopVoda: Array of Array of String;//Массив полученных значений для GTA IV (2)
  IVDopMoto: Array of Array of String;//Массив полученных значений для GTA IV (3)
  IVDopAvia: Array of Array of String;//Массив полученных значений для GTA IV (4)
  IVAnim: Array of Array of String;   //Массив полученных значений для GTA IV (5)

implementation

uses uInfa, uZagruz, uSohran, uDopFun, uPolSohr, uPapka;

{$R *.dfm}

//==============================================================================

procedure TfGlav.FormCreate(Sender: TObject);
begin
  Notebook1.ActivePage:='IVOsn';
  cbTip.ItemIndex:=0;
end;

procedure TfGlav.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  {Спросить о закрытии}

  fInfa.Free;
  tInfa.Free;
  CanClose:=True;
end;

//==============================================================================

procedure TfGlav.rbGTA4Click(Sender: TObject);
var
  i: Word;
begin
  If cbTS.Tag<>-1 then
    case Notebook1.PageIndex of
      0{III}:       SohrPolIII;
      1{VCOsn}:     SohrPolVCOsn;
      2{VCDopVoda}: SohrPolVCDopVoda;
      3{VCDopMoto}: SohrPolVCDopMoto;
      4{VCDopAvia}: SohrPolVCDopAvia;
      5{SA}:        SohrPolSA;
      6{IVOsn}:     SohrPolIVOsn;
      7{IVDopVoda}: SohrPolIVDopVoda;
      8{IVDopMoto}: SohrPolIVDopMoto;
      9{IVDopAvia}: SohrPolIVDopAvia;
      10{IVAnim}:   SohrPolIVAnim;
    end;

  TekIgra:=TControl(Sender).Tag;  //Новое значение переменной

  Case TekIgra of
    1:  begin
          fGlav.Height:=386;
          if Length(III)>1 then iDobro.Show
          else iDobro.Hide;
          Notebook1.ActivePage:='III';
        end;
    2:  begin
          fGlav.Height:=386;
          if Length(VCOsn)>1 then iDobro.Show
          else iDobro.Hide;
          Notebook1.ActivePage:='VCOsn';
        end;
    3:  begin
          if Length(SA)>1 then iDobro.Show
          else iDobro.Hide;
          Notebook1.ActivePage:='SA';
        end;
    4:  begin
          fGlav.Height:=424;
          if Length(IVOsn)>1 then iDobro.Show
          else iDobro.Hide;
          Notebook1.ActivePage:='IVOsn';
        end;
  End;
  bRezerv.Enabled:=iDobro.Visible;
  bOtkat.Enabled:=iDobro.Visible;
  bSohr.Enabled:=iDobro.Visible;

  ZagruzkaTip;
  ZagruzkaTS;

  For i:=0 to ComponentCount-1 do
    if Components[i] is TEdit then
      (Components[i] as TEdit).Clear;
end;

//==============================================================================

procedure TfGlav.bRezervClick(Sender: TObject);
var
  i: Byte;        //Счётчик
  Dobro: Boolean; //False - все значения заняты
  Rez: LongBool;  //Результат копирования
  Str: String;    //Путь к данному файлу
begin
  Rez:=False;
  Dobro:=False;
  Case TekIgra of
    1:  Str:=PutFailIII;
    2:  Str:=PutFailVC;
    3:  Str:=PutFailSA;
    4:  Str:=PutFailIV;
  End;

  If Str='' then
  Begin
    Soobschenie('Укажите путь к папке с игрой!', clRed);
    Exit;
  End;

  For i:=0 to 255 do
  Begin
    if not FileExists(Str+'~'+IntToStr(i)) then
    begin
      SetFileAttributes(PChar(Str), FILE_ATTRIBUTE_NORMAL);
      Rez:=CopyFile(PChar(Str), PChar(Str+'~'+IntToStr(i)), True);
      Dobro:=True;
      Break;
    end;
  End;

  If not Dobro then
    Soobschenie('Не удалось. Удалите старые файлы.', clRed)
  Else if Rez then
    Soobschenie('Создана копия №'+IntToStr(i)+'.', clGreen)
  Else if not Rez then
    Soobschenie('Не удалось создать копию!', clRed);
end;

procedure TfGlav.bOtkatClick(Sender: TObject);
var
  i: Byte;              //Счётчик
  Dobro: Boolean;       //False - все значения заняты
  Rez, Rez2: LongBool;  //Результат копирования
  Str: String;          //Путь к данному файлу
begin
  Rez:=False;
  Rez2:=False;                                                
  Dobro:=False;
  Case TekIgra of
    1:  Str:=PutFailIII;
    2:  Str:=PutFailVC;
    3:  Str:=PutFailSA;
    4:  Str:=PutFailIV;
  End;

  If Str='' then
  Begin
    Soobschenie('Укажите путь к папке с игрой!', clRed);
    Exit;
  End;

  If MsgDlg('Откат',
    'Внимание!'+#13#10+'Все текущие изменения будут потеряны.',
    mtWarning, [mbOK, mbCancel], ['&Откат', 'О&тмена'])=mrCancel then Exit;

  For i:=255 downto 0 do
  Begin
    if FileExists(Str+'~'+IntToStr(i)) then
    begin
      SetFileAttributes(PChar(Str), FILE_ATTRIBUTE_NORMAL);
      Rez:=CopyFile(PChar(Str+'~'+IntToStr(i)), PChar(Str), False);
      if Rez then
      begin
        SetFileAttributes(PChar(Str), FILE_ATTRIBUTE_NORMAL);
        Rez2:=DeleteFile(Str+'~'+IntToStr(i));
      end;
      Dobro:=True;
      Break;
    end;
  End;

  If Rez then bVyborClick(Sender);
  
  If not Dobro then
    Soobschenie('Ни один резервный файл не найден.', clRed)
  Else if Rez and Rez2 then
    Soobschenie('Произведён откат к резерву №'+IntToStr(i)+'.', clGreen)
  Else if not Rez then
    Soobschenie('Не удалось произвести откат!', clRed)
  Else if Rez and not Rez2 then                               {оранжевый}
    Soobschenie('Готово. Но файл №'+IntToStr(i)+' не удалён!', $00008CFF);
end;

procedure TfGlav.bSohrClick(Sender: TObject);
var
  Rez, RezMD: Byte;
  RezF: LongBool; //Результат копирования файла
  Str: String;    //Путь к файл
begin
  RezMD:=0;
  If cbTS.Tag<>-1 then
    case Notebook1.PageIndex of
      0{III}:       SohrPolIII;
      1{VCOsn}:     SohrPolVCOsn;
      2{VCDopVoda}: SohrPolVCDopVoda;
      3{VCDopMoto}: SohrPolVCDopMoto;
      4{VCDopAvia}: SohrPolVCDopAvia;
      5{SA}:        SohrPolSA;
      6{IVOsn}:     SohrPolIVOsn;
      7{IVDopVoda}: SohrPolIVDopVoda;
      8{IVDopMoto}: SohrPolIVDopMoto;
      9{IVDopAvia}: SohrPolIVDopAvia;
      10{IVAnim}:   SohrPolIVAnim;
    end;

  //Создание временной копии, если резерв не делался
  If not iDobro.Visible then
  Begin
    Soobschenie('Нечего сохранять', clRed);
    Exit;
  End
  Else if iDobro.Visible then
  Begin
    RezMD:=MsgDlg('Сохранение',
      'Рекомендуется создать резервную копию файла перед сохранением.'+#13#10+
      'Создать резервную копию?', mtWarning,
      [mbYes, mbNo, mbCancel], ['&Да', '&Нет', '&Отмена']);

    if RezMD=mrYes then
    begin
      bRezerv.Click;
      if lSoob.Font.Color=clRed then
      begin
        Soobschenie('Не удалось создать копию!', clRed);
        Exit;
      end;
    end
    else if RezMD<>mrNo then
      Exit;

    case TekIgra of
      1:  Str:=PutFailIII;
      2:  Str:=PutFailVC;
      3:  Str:=PutFailSA;
      4:  Str:=PutFailIV;
    end;

    DeleteFile(Str+'~x');
    RezF:=CopyFile(PChar(Str), PChar(Str+'~x'), False);
    SetFileAttributes(PChar(Str), FILE_ATTRIBUTE_NORMAL);
    SetFileAttributes(PChar(Str+'~x'), FILE_ATTRIBUTE_HIDDEN);

    if not RezF then
    begin
      Soobschenie('Не удалось подготовить файл.', clRed);
      Exit;
    end;
  End;

  //Создание изменённой копии
  Rez:=0;
  Case TekIgra of
    1:  Rez:=SozdFailGTAIII;
    2:  Rez:=SozdFailGTAVC;
    3:  Rez:=SozdFailGTASA;
    4:  Rez:=SozdFailGTAIV;
  End;

  DeleteFile(Str+'~x');

  Case Rez of
    0:  if RezMD=mrYes then
          Soobschenie('Сохранено. Создана копия оригинала.', clGreen)
        else if RezMD=mrNo then
          Soobschenie('Сохранено.', clGreen);
    1:  Soobschenie('Не могу открыть файл(ы)!', clRed);
    2:  Soobschenie('Не могу записать новые данные!', clRed);
  End;
end;

procedure TfGlav.bVyhodClick(Sender: TObject);
begin
  Close;
end;

//==============================================================================

procedure TfGlav.bVyborClick(Sender: TObject);
var
  i: Word;
  Dobro: Byte;
begin
  fPapka.ShowModal;
  If fPapka.ModalResult=mrOk then
  Begin
    case TekIgra of
      1:  PutFailIII:=fPapka.dlb1.Directory+'\data\handling.cfg';
      2:  PutFailVC:=fPapka.dlb1.Directory+'\data\handling.cfg';
      3:  ;
      4:  PutFailIV:=fPapka.dlb1.Directory+'\common\data\handling.dat';
    end;
  End
  Else
    Exit;

  If ( (TekIgra=1) and not FileExists(PutFailIII) ) OR
    ( (TekIgra=2) and not FileExists(PutFailVC) ) OR
    ( (TekIgra=3) and not FileExists(PutFailSA) ) OR
    ( (TekIgra=4) and not FileExists(PutFailIV) ) then
  Begin
    Soobschenie('Файл не найден!', clRed);
    Exit;
  End;

  Dobro:=0;
  Case TekIgra of
    1:  Dobro:=RasshifrFailIII;
    2:  Dobro:=RasshifrFailVC;
    3:  Dobro:=RasshifrFailSA;
    4:  Dobro:=RasshifrFailIV;
  End;
  If Dobro<>0 then
  Begin
    if Dobro=1 then
      Soobschenie('Не могу открыть файл!', clRed)
    else if Dobro=2 then
      Soobschenie('Не могу загрузить данные из файла!', clRed);
    iDobro.Hide;
  End
  Else
  Begin
    ZagruzkaTip;
    ZagruzkaTS;

    Soobschenie('Файл загружен', clGreen);
    iDobro.Show;

    for i:=0 to ComponentCount-1 do
      if Components[i] is TEdit then
        (Components[i] as TEdit).Clear;
  End;
  bRezerv.Enabled:=iDobro.Visible;
  bOtkat.Enabled:=iDobro.Visible;
  bSohr.Enabled:=iDobro.Visible;
end;

//==============================================================================

procedure TfGlav.cbTipChange(Sender: TObject);
begin
  ZagruzkaTS;
end;

procedure TfGlav.cbTSChange(Sender: TObject);
var
  i: Byte;
  E: TEdit;
begin
  If cbTS.Tag<>-1 then
    case Notebook1.PageIndex of
      0{III}:       SohrPolIII;
      1{VCOsn}:     SohrPolVCOsn;
      2{VCDopVoda}: SohrPolVCDopVoda;
      3{VCDopMoto}: SohrPolVCDopMoto;
      4{VCDopAvia}: SohrPolVCDopAvia;
      5{SA}:        SohrPolSA;
      6{IVOsn}:     SohrPolIVOsn;
      7{IVDopVoda}: SohrPolIVDopVoda;
      8{IVDopMoto}: SohrPolIVDopMoto;
      9{IVDopAvia}: SohrPolIVDopAvia;
      10{IVAnim}:   SohrPolIVAnim;
    end;

  cbTS.Tag:=cbTS.ItemIndex;

  Case TekIgra of
    1:  begin
          for i:=1 to 31 do
          begin
            E:=FindComponent('eGTAIII'+IntToStr(i)) as TEdit;
            E.Text:=III[cbTS.ItemIndex][i];
          end;
        end;
    //-------------
    2:  if fGlav.cbTip.ItemIndex=0 then       //Основные
        begin
          for i:=1 to 32 do
          begin
            E:=FindComponent('eVCOsn'+IntToStr(i)) as TEdit;
            E.Text:=VCOsn[cbTS.ItemIndex][i];
          end;
        end
        else if fGlav.cbTip.ItemIndex=1 then  //Дополнения для водных ТС
        begin
          for i:=1 to 14 do
          begin
            E:=FindComponent('eVCDopVoda'+IntToStr(i)) as TEdit;
            E.Text:=VCDopVoda[cbTS.ItemIndex][i];
          end;
        end
        else if fGlav.cbTip.ItemIndex=2 then  //Дополнения для мото- и вело-
        begin
          for i:=1 to 15 do
          begin
            E:=FindComponent('eVCDopMoto'+IntToStr(i)) as TEdit;
            E.Text:=VCDopMoto[cbTS.ItemIndex][i];
          end;
        end
        else if fGlav.cbTip.ItemIndex=3 then  //Дополнения для авиатранспорта
        begin
          for i:=1 to 18 do
          begin
            E:=FindComponent('eVCDopAvia'+IntToStr(i)) as TEdit;
            E.Text:=VCDopAvia[cbTS.ItemIndex][i];
          end;
        end;
    //-------------
    3:  ;
    //-------------
    4:  if fGlav.cbTip.ItemIndex=0 then       //Основные
        begin
          for i:=1 to 36 do
          begin
            E:=FindComponent('eGTAIVOsn'+IntToStr(i)) as TEdit;
            E.Text:=IVOsn[cbTS.ItemIndex][i];
          end;
        end
        else if fGlav.cbTip.ItemIndex=1 then  //Дополнения для водных ТС
        begin
          for i:=1 to 19 do
          begin
            E:=FindComponent('eIVDopVoda'+IntToStr(i)) as TEdit;
            E.Text:=IVDopVoda[cbTS.ItemIndex][i];
          end;
        end
        else if fGlav.cbTip.ItemIndex=2 then  //Дополнения для мото- и вело-
        begin
          for i:=1 to 15 do
          begin
            E:=FindComponent('eIVDopMoto'+IntToStr(i)) as TEdit;
            E.Text:=IVDopMoto[cbTS.ItemIndex][i];
          end;
        end
        else if fGlav.cbTip.ItemIndex=3 then  //Дополнения для авиатранспорта
        begin
          for i:=1 to 22 do
          begin
            E:=FindComponent('eIVDopAvia'+IntToStr(i)) as TEdit;
            E.Text:=IVDopAvia[cbTS.ItemIndex][i];
          end;
        end
        else if fGlav.cbTip.ItemIndex=4 then  //Анимация
        begin
          for i:=1 to 20 do
          begin
            E:=FindComponent('eIVAnim'+IntToStr(i)) as TEdit;
            E.Text:=IVAnim[cbTS.ItemIndex][i];
          end;
        end;
  End;
end;

//==============================================================================

procedure TfGlav.bbTipInfaClick(Sender: TObject);
begin
  stInfa.Height:=0;
  stInfa.Width:=61;
  stInfa.Left:=534;
  stInfa.Visible:=not stInfa.Visible;
  tInfa.Enabled:=stInfa.Visible;
end;

procedure TfGlav.bbTipInfaExit(Sender: TObject);
begin
  If stInfa.Visible then bbTipInfa.Click;
end;

procedure TfGlav.eGTAIII1KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  If Key=VK_F1 then
  Begin
    fInfa.Close;
    fInfa.Sekcia:=Notebook1.ActivePage;
    fInfa.Punkt:=TControl(Sender).Hint;
    fInfa.Show;
    SetActiveWindow(Handle);
  End
  Else if Key=VK_ESCAPE then
  Begin
    //fInfa.Close;
  End;
end;

procedure TfGlav.eGTAIVOsn1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Msg: TMsg;
begin
  If (Key=VK_ESCAPE) OR
  ( ( (Sender as TEdit).MaxLength=Length((Sender as TEdit).Text) ) And
  (Key<>VK_BACK) ) then
  Begin
    if Key=VK_ESCAPE then fInfa.Close;
    PeekMessage(Msg, 0, WM_CHAR, WM_CHAR, PM_REMOVE);
  End;
end;

//==============================================================================

procedure TfGlav.tSoobTimer(Sender: TObject);
begin
  tSoob.Enabled:=False;
  lSoob.Top:=52;
  lSoob.Height:=16;
  lSoob.Width:=308;
  lSoob.Font.Size:=10;
  lSoob.Font.Color:=clBlack;
  lSoob.Caption:='F1 в поле ввода - информация о нём.';
end;

procedure TfGlav.tInfaTimer(Sender: TObject);
begin
  If stInfa.Height<152 then
    stInfa.Height:=stInfa.Height+5;
  If stInfa.Width<400 then
  Begin
    stInfa.Width:=stInfa.Width+10;
    stInfa.Left:=stInfa.Left-10;
  End;
  If (stInfa.Height>=152) and (stInfa.Width>=400) then
    tInfa.Enabled:=False;
end;

end.
