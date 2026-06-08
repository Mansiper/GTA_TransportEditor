unit uSohran;

interface

function SozdFailGTAIII: Byte;  //Запись нового файла для GTA ]I[
function SozdFailGTAVC: Byte;   //Запись нового файла для GTA VC
function SozdFailGTASA: Byte;   //Запись нового файла для GTA SA
function SozdFailGTAIV: Byte;   //Запись нового файла для GTA IV

implementation

uses uAvto;

//==============================================================================

function SozdFailGTAIII: Byte;
var
  n1: Byte;           //Номер позиции в массиве
  i: Word;            //Счётчик
  Str: String;        //Строка из файла
  Fi, Fk: TextFile;   //Указатели на файлы исходника и конечного
begin
  Result:=0;

  Try
    AssignFile(Fi, PutFailIII+'~x');
    Reset(Fi);
    AssignFile(Fk, PutFailIII);
    Rewrite(Fk);
  Except
    Result:=1;
    Exit;
  End;

  Try
    n1:=0;

    while not eof(Fi) do
    begin
      Readln(Fi, Str);

      if Str[1]=';' then
        Writeln(Fk, Str)
      else if Str[1] in ['a'..'z', 'A'..'Z'] then
      begin
        for i:=0 to Length(III[n1])-1 do
          if i<>Length(III[n1])-1 then
            Write(Fk, III[n1][i]+#9)
          else WriteLn(Fk, III[n1][i]);
        Inc(n1);
      end;
    end;//while not eof(F) do

    Flush(Fk);    //гарантирует запись в файл
    CloseFile(Fi);
    CloseFile(Fk);
  Except
    Result:=2;
  End;
end;

//==============================================================================

function SozdFailGTAVC: Byte;
var
  Osn, Voda, Moto, Avia: Boolean; //Для обнуления n1
  n1: Byte; //Номер позиции в массиве
  i: Word;      //Счётчик
  Str: String;  //Строка из файла
  Fi, Fk: TextFile;   //Указатели на файлы исходника и конечного
begin
  Result:=0;
  Try
    AssignFile(Fi, PutFailVC+'~x');
    Reset(Fi);
    AssignFile(Fk, PutFailVC);
    Rewrite(Fk);
  Except
    Result:=1;
    Exit;
  End;

  Try
    n1:=0;
    Osn:=False;
    Voda:=False;
    Moto:=False;
    Avia:=False;

    while not eof(Fi) do
    begin
      Readln(Fi, Str);

      if Str[1]=';' then
        Writeln(Fk, Str)
      else if Str[1] in ['a'..'z', 'A'..'Z'] then //Основные
      begin
        if not Osn then
          begin n1:=0; Osn:=True; end;
        for i:=0 to Length(VCOsn[n1])-1 do
          if i<>Length(VCOsn[n1])-1 then
            Write(Fk, VCOsn[n1][i]+#9)
          else WriteLn(Fk, VCOsn[n1][i]);
        Inc(n1);
      end
      else if Str[1]='%' then                     //Дополнительные водные
      begin
        if not Voda then
          begin n1:=0; Voda:=True; end;
        Write(Fk, '% ');
        for i:=0 to Length(VCDopVoda[n1])-1 do
          if i<>Length(VCDopVoda[n1])-1 then
            Write(Fk, VCDopVoda[n1][i]+#9)
          else WriteLn(Fk, VCDopVoda[n1][i]);
        Inc(n1);
      end
      else if Str[1]='!' then                     //Дополнительные мото
      begin
        if not Moto then
          begin n1:=0; Moto:=True; end;
        Write(Fk, '! ');
        for i:=0 to Length(VCDopMoto[n1])-1 do
          if i<>Length(VCDopMoto[n1])-1 then
            Write(Fk, VCDopMoto[n1][i]+#9)
          else WriteLn(Fk, VCDopMoto[n1][i]);
        Inc(n1);
      end
      else if Str[1]='$' then                     //Дополнительные авиа
      begin
        if not Avia then
          begin n1:=0; Avia:=True; end;
        Write(Fk, '$ ');
        for i:=0 to Length(VCDopAvia[n1])-1 do
          if i<>Length(VCDopAvia[n1])-1 then
            Write(Fk, VCDopAvia[n1][i]+#9)
          else WriteLn(Fk, VCDopAvia[n1][i]);
        Inc(n1);
      end;
    end;//while not eof(F) do

    Flush(Fk);    //гарантирует запись в файл
    CloseFile(Fi);
    CloseFile(Fk);
  Except
    Result:=2;
  End;
end;

//==============================================================================

function SozdFailGTASA: Byte;
begin
  Result:=0;
end;

//==============================================================================

function SozdFailGTAIV: Byte;
var
  Osn, Voda, Moto, Avia, Anim: Boolean; //Для обнуления n1
  n1: Byte; //Номер позиции в массиве
  i: Word;      //Счётчик
  Str: String;  //Строка из файла
  Fi, Fk: TextFile;   //Указатели на файлы исходника и конечного
begin
  Result:=0;
  Try
    AssignFile(Fi, PutFailIV+'~x');
    Reset(Fi);
    AssignFile(Fk, PutFailIV);
    Rewrite(Fk);
  Except
    Result:=1;
    Exit;
  End;

  Try
    n1:=0;
    Osn:=False;
    Voda:=False;
    Moto:=False;
    Avia:=False;
    Anim:=False;

    while not eof(Fi) do
    begin
      Readln(Fi, Str);

      if Str[1]='#' then
      begin
        Write(Fk, '#');
        Delete(Str, 1, 1);
      end;

      if Str[1]=';' then
        Writeln(Fk, Str)
      else if Str[1] in ['a'..'z', 'A'..'Z'] then //Основные
      begin
        if not Osn then
          begin n1:=0; Osn:=True; end;
        for i:=0 to Length(IVOsn[n1])-1 do
          if i<>Length(IVOsn[n1])-1 then
            Write(Fk, IVOsn[n1][i]+#9)
          else WriteLn(Fk, IVOsn[n1][i]);
        Inc(n1);
      end
      else if Str[1]='%' then                     //Дополнительные водные
      begin
        if not Voda then
          begin n1:=0; Voda:=True; end;
        Write(Fk, '% ');
        for i:=0 to Length(IVDopVoda[n1])-1 do
          if i<>Length(IVDopVoda[n1])-1 then
            Write(Fk, IVDopVoda[n1][i]+#9)
          else WriteLn(Fk, IVDopVoda[n1][i]);
        Inc(n1);
      end
      else if Str[1]='!' then                     //Дополнительные мото
      begin
        if not Moto then
          begin n1:=0; Moto:=True; end;
        Write(Fk, '! ');
        for i:=0 to Length(IVDopMoto[n1])-1 do
          if i<>Length(IVDopMoto[n1])-1 then
            Write(Fk, IVDopMoto[n1][i]+#9)
          else WriteLn(Fk, IVDopMoto[n1][i]);
        Inc(n1);
      end
      else if Str[1]='$' then                     //Дополнительные авиа
      begin
        if not Avia then
          begin n1:=0; Avia:=True; end;
        Write(Fk, '$ ');
        for i:=0 to Length(IVDopAvia[n1])-1 do
          if i<>Length(IVDopAvia[n1])-1 then
            Write(Fk, IVDopAvia[n1][i]+#9)
          else WriteLn(Fk, IVDopAvia[n1][i]);
        Inc(n1);
      end
      else if Str[1]='^' then                     //Анимация
      begin
        if not Anim then
          begin n1:=0; Anim:=True; end;
        Write(Fk, '^ ');
        for i:=0 to Length(IVAnim[n1])-1 do
          if i<>Length(IVAnim[n1])-1 then
            Write(Fk, IVAnim[n1][i]+#9)
          else WriteLn(Fk, IVAnim[n1][i]);
        Inc(n1);
      end;
    end;//while not eof(F) do

    Flush(Fk);    //гарантирует запись в файл
    CloseFile(Fi);
    CloseFile(Fk);
  Except
    Result:=2;
  End;
end;

end.

