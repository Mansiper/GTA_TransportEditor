unit uZagruz;

interface

function RasshifrFailIII: Byte;   //Расшифровка файла для GTA ]I[
function RasshifrFailVC: Byte;    //Расшифровка файла для GTA VC
function RasshifrFailSA: Byte;    //Расшифровка файла для GTA SA
function RasshifrFailIV: Byte;    //Расшифровка файла для GTA IV

implementation

uses uAvto;

//==============================================================================

function RasshifrFailIII: Byte;
var
  n1, n2: Byte; //Номер позиции в массиве
  i: Word;      //Счётчик
  Str: String;  //Строка из файла
  St: String;   //Кусок строки
  F: TextFile;  //Идентификатор файла
begin
  Result:=0;
  III:=nil;
  Try
    Try
      AssignFile(F, PutFailIII);
      Reset(F);
    Except
      Result:=1;
      Exit;
    End;

    n1:=0;

    while not eof(F) do
    begin
      Readln(F, Str);

      if Str[1] in ['a'..'z', 'A'..'Z'] then
      begin
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(III, n1+2);
        SetLength(III[n1], 32);
        for i:=1 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            III[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end;
    end;//while not eof(F) do

    CloseFile(F);
  Except
    Result:=2;
  End;
end;

//==============================================================================

function RasshifrFailVC: Byte;
var
  Osn, Voda, Moto, Avia: Boolean; //Для обнуления n1
  n1, n2: Byte; //Номер позиции в массиве
  i: Word;      //Счётчик
  Str: String;  //Строка из файла
  St: String;   //Кусок строки
  F: TextFile;  //Идентификатор файла
begin
  Result:=0;
  VCOsn:=nil;
  VCDopVoda:=nil;
  VCDopMoto:=nil;
  VCDopAvia:=nil;
  Try
    Try
      AssignFile(F, PutFailVC);
      Reset(F);
    Except
      Result:=1;
      Exit;
    End;

    n1:=0;
    Osn:=False;
    Voda:=False;
    Moto:=False;
    Avia:=False;

    while not eof(F) do
    begin
      Readln(F, Str);

      if Str[1]=';' then
        Continue
      else if Str[1] in ['a'..'z', 'A'..'Z'] then   //Основные
      begin
        if not Osn then
          begin n1:=0; Osn:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(VCOsn, n1+2);
        SetLength(VCOsn[n1], 33);
        for i:=1 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            VCOsn[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end
      else if Str[1]='%' then                       //Дополнительные водные
      begin
        if not Voda then   
          begin n1:=0; Voda:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(VCDopVoda, n1+2);
        SetLength(VCDopVoda[n1], 15);
        for i:=2 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            VCDopVoda[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end
      else if Str[1]='!' then                       //Дополнительные мото
      begin
        if not Moto then
          begin n1:=0; Moto:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(VCDopMoto, n1+2);
        SetLength(VCDopMoto[n1], 16);
        for i:=2 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            VCDopMoto[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end
      else if Str[1]='$' then                       //Дополнительные авиа
      begin
        if not Avia then
          begin n1:=0; Avia:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(VCDopAvia, n1+2);
        SetLength(VCDopAvia[n1], 19);
        for i:=2 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            VCDopAvia[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end
    end;//while not eof(F) do

    CloseFile(F);
  Except
    Result:=2;
  End;
end;

//==============================================================================

function RasshifrFailSA: Byte;
begin
  Result:=0;
end;
//==============================================================================

function RasshifrFailIV: Byte;
var
  Osn, Voda, Moto, Avia, Anim: Boolean; //Для обнуления n1
  n1, n2: Byte; //Номер позиции в массиве
  i: Word;      //Счётчик
  Str: String;  //Строка из файла
  St: String;   //Кусок строки
  F: TextFile;  //Идентификатор файла
begin
  Result:=0;
  IVOsn:=nil;
  IVDopVoda:=nil;
  IVDopMoto:=nil;
  IVDopAvia:=nil;
  IVAnim:=nil;
  Try
    Try
      AssignFile(F, PutFailIV);
      Reset(F);
    Except
      Result:=1;
      Exit;
    End;

    n1:=0;
    Osn:=False;
    Voda:=False;
    Moto:=False;
    Avia:=False;
    Anim:=False;

    while not eof(F) do
    begin
      Readln(F, Str);

      if Str[1]='#' then Delete(Str, 1, 1);

      if Str[1]=';' then
        Continue
      else if Str[1] in ['a'..'z', 'A'..'Z'] then   //Основные
      begin
        if not Osn then
          begin n1:=0; Osn:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(IVOsn, n1+2);
        SetLength(IVOsn[n1], 37);
        for i:=1 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            IVOsn[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end
      else if Str[1]='%' then                       //Дополнительные водные
      begin
        if not Voda then   
          begin n1:=0; Voda:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(IVDopVoda, n1+2);
        SetLength(IVDopVoda[n1], 20);
        for i:=2 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            IVDopVoda[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end
      else if Str[1]='!' then                       //Дополнительные мото
      begin
        if not Moto then
          begin n1:=0; Moto:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(IVDopMoto, n1+2);
        SetLength(IVDopMoto[n1], 16);
        for i:=2 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            IVDopMoto[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end
      else if Str[1]='$' then                       //Дополнительные авиа
      begin
        if not Avia then
          begin n1:=0; Avia:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(IVDopAvia, n1+2);
        SetLength(IVDopAvia[n1], 23);
        for i:=2 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            IVDopAvia[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end
      else if Str[1]='^' then                       //Анимация
      begin
        if not Anim then
          begin n1:=0; Anim:=True; end;
        n2:=0;
        St:='';
        Str:=Str+' ';   //чтобы не пропускал последнее значение
        SetLength(IVAnim, n1+2);
        SetLength(IVAnim[n1], 21);
        for i:=2 to Length(Str) do
          if not (Str[i] in [' ', #9]) then   //VK_TAB = 9;
            St:=St+Str[i]
          else if St<>'' then
          begin
            IVAnim[n1, n2]:=St;
            Inc(n2);
            St:='';
          end;
        Inc(n1);
      end;
    end;//while not eof(F) do

    CloseFile(F);
  Except
    Result:=2;
  End;
end;

end.
 