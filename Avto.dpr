program Avto;

uses
  Forms,
  uAvto in 'uAvto.pas' {fGlav},
  uInfa in 'uInfa.pas' {fInfa},
  uZagruz in 'uZagruz.pas',
  uSohran in 'uSohran.pas',
  uDopFun in 'uDopFun.pas',
  uPolSohr in 'uPolSohr.pas',
  uPapka in 'uPapka.pas' {fPapka};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TfGlav, fGlav);
  Application.CreateForm(TfInfa, fInfa);
  Application.CreateForm(TfPapka, fPapka);
  Application.HintColor:=$00BAF3DF;
  Application.HintHidePause:=7000;
  Application.HintPause:=100;
  Application.Run;
end.
