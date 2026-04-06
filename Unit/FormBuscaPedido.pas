unit FormBuscaPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons;

type
  TFrmBuscaPedido = class(TForm)
    GroupBox1: TGroupBox;
    EditBuscaPedido: TEdit;
    SBtOk: TSpeedButton;
    SBtCancela: TSpeedButton;
    procedure EditBuscaPedidoKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SBtOkClick(Sender: TObject);
    procedure SBtCancelaClick(Sender: TObject);
    function  PesquisaPedido(NrPedido : String):Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmBuscaPedido: TFrmBuscaPedido;

implementation

{$R *.dfm}


uses DModulo;
procedure TFrmBuscaPedido.EditBuscaPedidoKeyPress(Sender: TObject; var Key: Char);
begin
if not (Key in ['0'..'9', #8]) then
  begin
    Key := #0;
  end;
end;

procedure TFrmBuscaPedido.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if Key = 27 then
   Close;
end;

procedure TFrmBuscaPedido.FormShow(Sender: TObject);
begin
ModalResult:= mrOk;
end;

function TFrmBuscaPedido.PesquisaPedido(NrPedido: String): Boolean;
begin
 Result := True;
with DataModulo.FQryPequisaPedido do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select ');
    SQL.Add(' numeropedido ');
    SQL.Add(' from DADOS_GERAIS_PEDIDO ');
    SQL.Add(' Where numeropedido = :numeropedido ');
    ParamByName('numeropedido').AsInteger  := StrToInt(NrPedido);
    Open();
     if IsEmpty then
      Result := False;
  end;
end;

procedure TFrmBuscaPedido.SBtCancelaClick(Sender: TObject);
begin
Close;
end;

procedure TFrmBuscaPedido.SBtOkClick(Sender: TObject);
begin
if PesquisaPedido(trim(EditBuscaPedido.Text)) then
   ModalResult:= mrOk
else
   Application.MessageBox(pchar('Atenção Usuário!!! Não existe Pedido com esse código'), ' Atenção !', MB_ICONINFORMATION + mb_OK + mb_DefButton1);
end;

end.
