unit UComm;

interface

uses
  Data.Win.ADODB, AdvGrid, System.SysUtils, Vcl.Forms, System.Math,System.IniFiles,
  System.Classes,AdvObj;
function OpenSql(qry: TADOQuery; Sql: string): Boolean;
function ExecSql(qry: TADOQuery; Sql: string): Boolean;
procedure FillGrid(Grid: TAdvStringGrid; qry: TADOQuery);
procedure InitGrid(Grid: TAdvStringGrid);
procedure InitTechniqueCard(grid1,grid2,grid3:TAdvStringGrid;qry: TADOQuery);//初始工艺卡片
procedure FillTechniqueCard(grid1,grid2,grid3:TAdvStringGrid;qry: TADOQuery;id:string);//填充工艺卡片
procedure init();
Function binToDec(Value :string) : integer;
Function DecTobin(Value :Integer) : string;
type
  TDYRec = record
    K1: Single;
    K21: Single;
    K22: Single;
    K3: Single;
    K4: Single;

  end;

type
  TPLCRec = record
    DBD0 :Double;
    DBD4 :Double;
    DBD8 :Double;
    DBD12 :Double;
    DBD16 :Double;
    DBD20 :Double;
    DBD24 :Double;
    DBD28 :Double;
    DBD32 :Double;
    DBD36 :Double;
    DBD40 :Double;
    DBD44 :Double;
    DBD48 :Double;
    DBD52 :Double;
    DBD56 :Double;
    DBD60 :Double;
    DBD64 :Double;
    DBD68 :Double;
    DBD72 :Double;
    DBD76 :Double;
    DBD80 :Double;
    DBD84 :Double;
    DBD88 :Double;
    DBD92 :Double;
    DBD96 :Double;
    DBw100 :Integer;
    DBw102 :Integer;
    DBw104 :Integer;
    DBw106 :Integer;
    DBw108 :Integer;
    DBX110_0 :Byte;
    DBX110_1 :Byte;
    DBX110_2 :Byte;
    DBX110_3 :Byte;
    DBX110_4 :Byte;
    DBX110_5 :Byte;
    DBX110_6 :Byte;
    DBX110_7 :Byte;
    DBX111_0 :Byte;
    DBX111_1 :Byte;
    DBX111_2 :Byte;
    DBX111_3 :Byte;
    DBX111_4 :Byte;
    DBX111_5 :Byte;
    DBX111_6 :Byte;
    DBX111_7 :Byte;
    DBX112_0 :Byte;
    DBX112_1 :Byte;
    DBX112_2 :Byte;
    DBX112_3 :Byte;
    DBX112_4 :Byte;
    DBX112_5 :Byte;
    DBX112_6 :Byte;
    DBX112_7 :Byte;
    DBX113_0 :Byte;
    DBX113_1 :Byte;
    DBX113_2 :Byte;
    DBX113_3 :Byte;
    DBX113_4 :Byte;
    DBX113_5 :Byte;
    DBX113_6 :Byte;
    DBX113_7 :Byte;
    DBX114_0 :Byte;
    DBX114_1 :Byte;
    DBX114_2 :Byte;
    DBX114_3 :Byte;
    DBX114_4 :Byte;
    DBX114_5 :Byte;
    DBX114_6 :Byte;
    DBX114_7 :Byte;
    DBX115_0 :Byte;
    DBX115_1 :Byte;
    DBX115_2 :Byte;
    DBX115_3 :Byte;
    DBX115_4 :Byte;
    DBX115_5 :Byte;
    DBX115_6 :Byte;
    DBX115_7 :Byte;
    DBX116_0 :Byte;
    DBX116_1 :Byte;
    DBX116_2 :Byte;
    DBX116_3 :Byte;
    DBX116_4 :Byte;
    DBX116_5 :Byte;
    DBX116_6 :Byte;
    DBX116_7 :Byte;
  end;

var
  gUserNmae, gUserId: string;
  gRight: Integer;
  gPath: string;
  gIP:string;
  gDbRead,gDbWrite:integer;
implementation

//二进制字符转十进制
Function binToDec(Value :string) : integer;
VAR
str : String;
Int : Integer;
i : integer;
BEGIN
    Str := UpperCase(Value);
    Int := 0;
    FOR i := 1 TO Length(str) DO
    Int := Int * 2+ ORD(str[i]) - 48;
    Result := Int;
end;

//十进制转二进制
function mod_num(n1,n2:integer):integer;//取余数
begin
     result:=n1-n1 div n2*n2
end;
function reverse(s:String):String;//取反串
Var
i,num:Integer;
st:String;
begin
     num:=Length(s);
     st:='';
     For i:=num DownTo 1 do
     Begin
          st:=st+s[i];
     End;
     Result:=st;
end;
Function DecTobin(Value :Integer) : string;//十进制转化二进制
Var
   ST:String;
   N:Integer;
Begin
     ST:='';
     n:=value;
     While n>=2 Do
     Begin
          st:=st+IntToStr(mod_num(n,2));
          n:=n div 2;
     End;
     st:=st+IntToStr(n);
     Result:=reverse(st).PadLeft(8,'0');
End;

procedure init();
var
  inifile:tinifile;
begin
  gPath := ExtractFilePath(Application.ExeName);
  inifile := TIniFile.Create(gPath + 'config.ini');
  gIP := inifile.ReadString('set','IP','127.0.0.1');
  gDbRead := inifile.ReadInteger('set','DbRead',32);
  gDbWrite := inifile.ReadInteger('set','DbWrite',31);
end;

function OpenSql(qry: TADOQuery; Sql: string): Boolean;
begin
  qry.Sql.Clear;
  qry.Sql.Add(Sql);
  try
    qry.Open;
    Result := true;
  except
    Result := False;
  end;

end;

function ExecSql(qry: TADOQuery; Sql: string): Boolean;
begin
  qry.Sql.Clear;
  qry.Sql.Add(Sql);
  try
    qry.ExecSql;
    Result := true;
  except
    Result := False;
  end;
end;

procedure FillGrid(Grid: TAdvStringGrid; qry: TADOQuery);
var
  i: Integer;
begin
  InitGrid(Grid);
  for i := 1 to qry.RecordCount do
  begin
    Grid.Cells[0, i] := qry.FieldByName('param').AsString;
    Grid.Cells[1, i] := qry.FieldByName('value').AsString;
    Grid.Cells[2, i] := qry.FieldByName('units').AsString;
    qry.Next;
  end;
end;

procedure FillTechniqueCard(grid1,grid2,grid3:TAdvStringGrid;qry: TADOQuery;id:string);
var
  i:Integer;
  sqlStr:string;
begin
  if grid1 <> nil then
  begin
    sqlStr := 'select * from card_1 where id='+id;
    OpenSql(qry,sqlStr);
    for i := 1 to qry.RecordCount do
    begin
      grid1.Cells[1,i] := qry.FieldByName('Rate').AsString;
      grid1.Cells[2,i] := qry.FieldByName('Pressure_Diff').AsString;
      grid1.Cells[3,i] := qry.FieldByName('memo').AsString;
      qry.Next;
    end;
  end;
  if grid2 <> nil then
  begin
    sqlstr := 'select * from card_2 where id='+id;
    OpenSql(qry,sqlStr);
    for i := 1 to qry.RecordCount do
    begin
      grid2.Cells[2,i] := qry.FieldByName('param').AsString;
      grid2.Cells[3,i] := qry.FieldByName('memo').AsString;
      qry.Next;
    end;
  end;
  if grid3 <> nil then
  begin
    sqlStr := 'select * from card_3 where id='+id;
    OpenSql(qry,sqlStr);
    for i := 1 to qry.RecordCount do
    begin
      grid3.Cells[2,i] := qry.FieldByName('param').AsString;
      grid3.Cells[3,i] := qry.FieldByName('memo').AsString;
      qry.Next;
    end;
  end;
  
end;

procedure InitGrid(Grid: TAdvStringGrid);
begin
  Grid.Clear;
  Grid.Cells[0, 0] := '参数名称';
  Grid.Cells[1, 0] := '参数值';
  Grid.Cells[2, 0] := '参数单位';
end;

procedure InitTechniqueCard(grid1,grid2,grid3:TAdvStringGrid;qry: TADOQuery);
var
  i:Integer;
begin
  if grid1 <> nil then
  begin
    OpenSql(qry,'select * from templet where param=''1'' ');
    for i := 1 to qry.RecordCount do
    begin
      grid1.Cells[0,i] := qry.FieldByName('field1').AsString;
      grid1.Cells[1,i] := qry.FieldByName('field2').AsString;
      grid1.cells[2,i] := qry.FieldByName('field3').AsString;
      grid1.cells[3,i] := qry.FieldByName('field4').AsString;
      qry.Next;
    end;
  end;
  if grid2 <> nil then
  begin
    grid1.VAlignment := vtaCenter;
    OpenSql(qry,'select * from templet where param=''2'' order by field1');
    for i := 1 to qry.RecordCount do
    begin
      grid2.Cells[0,i] := qry.FieldByName('field1').AsString;
      grid2.Cells[1,i] := qry.FieldByName('field2').AsString;
      grid2.Alignments[1,i] := taLeftJustify;
      grid2.cells[2,i] := qry.FieldByName('field3').AsString;
      grid2.cells[3,i] := qry.FieldByName('field4').AsString;
      qry.Next;
    end;
  end;
  if grid3 <> nil then
  begin
    OpenSql(qry,'select * from templet where param=''3'' order by field1');
    for i := 1 to qry.RecordCount do
    begin
      grid3.Cells[0,i] := qry.FieldByName('field1').AsString;
      grid3.Cells[1,i] := qry.FieldByName('field2').AsString;
      grid3.Alignments[1,i] := taLeftJustify;
      grid3.cells[2,i] := qry.FieldByName('field3').AsString;
      grid3.cells[3,i] := qry.FieldByName('field4').AsString;
      qry.Next;
    end;
  end;
end;
// 十进制 to 二进制
function IntToBin(Value: LongInt; Size: Integer): String;
var
  i: Integer;
begin
  Result := '';
  for i := Size - 1 downto 0 do
  begin
    if Value and (1 shl i) <> 0 then
    begin
      Result := Result + '1';
    end
    else
    begin
      Result := Result + '0';
    end;
  end;
end;

// 二进制 to 十进制

function BintoInt(Value: String): LongInt;
var
  i, Size: Integer;
begin
  Result := 0;
  Size := Length(Value);
  for i := Size downto 1 do
  begin
    if Copy(Value, i, 1) = '1' then
      Result := Result + (1 shl (Size - i));
  end;
end;

function floatBintoInt(Value: String): real;
var
  i, Size: Integer;
begin
  Result := 0;
  Size := Length(Value);
  for i := Size downto 1 do
  begin
    if Copy(Value, i, 1) = '1' then
      Result := Result + 1 / (1 shl i);
  end;
end;

// 十六进制 to 二进制

function HextoBinary(Hex: string): string;
const
  BOX: array [0 .. 15] of string = ('0000', '0001', '0010', '0011', '0100',
    '0101', '0110', '0111', '1000', '1001', '1010', '1011', '1100', '1101',
    '1110', '1111');
var
  i: Integer;
begin
  for i := Length(Hex) downto 1 do
    Result := BOX[StrToInt('$' + Hex[i])] + Result;
end;

// 十六进制 to 十进制 浮点型
function HextoFloat(s: string): real;
var
  b, temp: string;
  e: Integer;
  f: real;
begin
  b := HextoBinary(s);
  temp := Copy(b, 2, 8);
  e := BintoInt(temp) - 127;
  temp := Copy(b, 10, 23);
  f := 1 + floatBintoInt(temp);
  if (Copy(b, 1, 1) = '0') then
    Result := power(2, e) * f
  else
    Result := -power(2, e) * f;
end;

Function FloatToHex(Value: Single): string;
var
  HexText: String;
begin
  SetLength(HexText, 2 * SizeOf(Value));
  BinToHex(pchar(@Value), pchar(@HexText[1]), SizeOf(Value));
  Result := HexText;
end;

end.
