unit uPolSohr;

interface

uses StdCtrls, SysUtils;

          //Сохранение данных в полях ввода
procedure SohrPolIII;
procedure SohrPolVCOsn;
procedure SohrPolVCDopVoda;
procedure SohrPolVCDopMoto;
procedure SohrPolVCDopAvia;
procedure SohrPolSA;
procedure SohrPolIVOsn;
procedure SohrPolIVDopVoda;
procedure SohrPolIVDopMoto;
procedure SohrPolIVDopAvia;
procedure SohrPolIVAnim;

implementation

uses uAvto;

//==============================================================================

procedure SohrPolIII;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 31 do
    begin
      E:=fGlav.FindComponent('eGTAIII'+IntToStr(i)) as TEdit;
      III[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolVCOsn;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 32 do
    begin
      E:=fGlav.FindComponent('eVCOsn'+IntToStr(i)) as TEdit;
      VCOsn[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolVCDopVoda;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 14 do
    begin
      E:=fGlav.FindComponent('eVCDopVoda'+IntToStr(i)) as TEdit;
      VCDopVoda[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolVCDopMoto;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 15 do
    begin
      E:=fGlav.FindComponent('eVCDopMoto'+IntToStr(i)) as TEdit;
      VCDopMoto[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolVCDopAvia;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 18 do
    begin
      E:=fGlav.FindComponent('eVCDopAvia'+IntToStr(i)) as TEdit;
      VCDopAvia[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolSA;
begin
end;

//==============================================================================

procedure SohrPolIVOsn;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 36 do
    begin
      E:=fGlav.FindComponent('eGTAIVOsn'+IntToStr(i)) as TEdit;
      IVOsn[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolIVDopVoda;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 19 do
    begin
      E:=fGlav.FindComponent('eIVDopVoda'+IntToStr(i)) as TEdit;
      IVDopVoda[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolIVDopMoto;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 15 do
    begin
      E:=fGlav.FindComponent('eIVDopMoto'+IntToStr(i)) as TEdit;
      IVDopMoto[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolIVDopAvia;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 22 do
    begin
      E:=fGlav.FindComponent('eIVDopAvia'+IntToStr(i)) as TEdit;
      IVDopAvia[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

//==============================================================================

procedure SohrPolIVAnim;
var
  i: Byte;
  E: TEdit;
begin
  If fGlav.cbTS.Tag<>-1 then
    for i:=1 to 20 do
    begin
      E:=fGlav.FindComponent('eIVAnim'+IntToStr(i)) as TEdit;
      IVAnim[fGlav.cbTS.Tag][i]:=E.Text;
    end;
end;

end.
 