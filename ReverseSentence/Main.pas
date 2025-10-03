unit Main;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    edtInput: TEdit;
    Label1: TLabel;
    lblOutput: TLabel;
    btnReverse: TButton;
    procedure btnReverseClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

// local function to reverse a sentence
function ReverseSentence(const aSentence: string): string;
var
  words: TStringlist;
  I: Integer;
  reversed: string;
begin
  words := TStringlist.Create;
  try
    words.Delimiter := ' ';
    words.StrictDelimiter := true;
    words.DelimitedText := aSentence;

    reversed := '';
    for I := words.Count - 1 downto 0 do
    begin
      if I < words.Count - 1 then
        reversed := reversed + ' '; // add space
      reversed := reversed + words[I];
      Result := reversed;
    end;
  finally
    words.Free;
  end;
end;

procedure TForm1.btnReverseClick(Sender: TObject);
var
  temp: string;
begin
  if not(edtInput.Text = '') then              //Handle empty input
  begin
    temp := ReverseSentence(edtInput.Text);
    lblOutput.Caption := temp;
    edtInput.Text := temp;
  end
  else
  begin
    ShowMessage('Enter a sentence!')
  end;
end;

end.
