program CountCharacters;

{$APPTYPE CONSOLE}
{$R *.res}

uses
  System.SysUtils,
  System.Generics.Collections;

function DisectString(const vLine: string): TDictionary<Char, Integer>;
var
  lContainer: TDictionary<Char, Integer>;
  I: Integer;
begin
  lContainer := TDictionary<Char, Integer>.Create;

  for I := 1 to Length(vLine) do
  begin
    if not lContainer.ContainsKey(vLine[I]) then
    begin
      lContainer.Add(vLine[I], 1);
    end
    else
    begin
      lContainer[vLine[I]] := lContainer[vLine[I]] + 1;
    end;
  end;

  Result := lContainer;
end;

var
  userInput: String;

begin
  try
    { TODO -oUser -cConsole Main : Insert code here }

    Writeln('Enter the String:');
    Readln(userInput);

    Readln;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;

end.
