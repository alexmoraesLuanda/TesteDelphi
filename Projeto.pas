unit Projeto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask, Vcl.Buttons, Vcl.DBCtrls, Vcl.ComCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TFormPedidoVenda = class(TForm)
    Panel1: TPanel;
    DBGResultado: TDBGrid;
    Panel2: TPanel;
    Panel3: TPanel;
    EditCodProduto: TEdit;
    LabelProduto: TLabel;
    EditDescricaodoProduto: TEdit;
    Label1: TLabel;
    EditValor: TMaskEdit;
    Label2: TLabel;
    Label3: TLabel;
    Panel4: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    SdBtNovoPedido: TSpeedButton;
    GroupBox1: TGroupBox;
    DateTimePedido: TDateTimePicker;
    EditPedido: TEdit;
    DBEditNomeCliente: TEdit;
    DBEditCodigo: TEdit;
    Label6: TLabel;
    SdBtInsereProduto: TSpeedButton;
    GroupBox2: TGroupBox;
    LabelVlrTotal: TLabel;
    EditQtd: TMaskEdit;
    SBtBuscaPedido: TSpeedButton;
    procedure DBGResultadoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure EditCodProdutoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditValorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure EditCodProdutoExit(Sender: TObject);
    procedure SdBtInsereProdutoClick(Sender: TObject);
    procedure EditCodProdutoKeyPress(Sender: TObject; var Key: Char);
    procedure DBEditCodigoKeyPress(Sender: TObject; var Key: Char);
    procedure DBEditCodigoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DateTimePedidoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SdBtNovoPedidoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EditValorExit(Sender: TObject);
    procedure DateTimePedidoKeyPress(Sender: TObject; var Key: Char);
    procedure EditQtd1Exit(Sender: TObject);
    procedure EditQtdExit(Sender: TObject);
    procedure EditQtdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGResultadoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SBtBuscaPedidoClick(Sender: TObject);
    procedure DBEditCodigoChange(Sender: TObject);

    procedure InsereNovoPedido(NrPedido : String);
    procedure DBEditCodigoExit(Sender: TObject);
    procedure HabilitaCamposNovoPedido;
    Procedure DADOS_GERAIS_PEDIDO(NrPedido : String);
    procedure DesabilitaBotaoPedido;
    function  ValidaGravacao: Boolean;




  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPedidoVenda: TFormPedidoVenda;

implementation

uses UFuncoes,DModulo,FormBuscaPedido;

{$R *.dfm}

function TFormPedidoVenda.ValidaGravacao: Boolean;
begin
Result:= True;
if TRIM(EditCodProduto.Text)= EmptyStr then
   Begin
   Application.MessageBox(pchar('Atenção Usuário!!! Campo Código Cadastrado'), ' Atenção !', MB_ICONINFORMATION + mb_OK + mb_DefButton1);
   Result:= False;
   end;
if TRIM(EditQtd.Text)= EmptyStr then
   Begin
   Application.MessageBox(pchar('Atenção Usuário!!! Campo Quantide Não Cadastrada'), ' Atenção !', MB_ICONINFORMATION + mb_OK + mb_DefButton1);
   Result:= False;
   end;
if TRIM(EditValor.Text)= EmptyStr then
   Begin
   Application.MessageBox(pchar('Atenção Usuário!!! Campo Valor Não Cadastrado'), ' Atenção !', MB_ICONINFORMATION + mb_OK + mb_DefButton1);
   Result:= False;
   end;
end;

procedure TFormPedidoVenda.DADOS_GERAIS_PEDIDO(NrPedido: String);
begin
with DataModulo.FQryDados_Gerais_Pedidos do
    begin
    Close;
    SQL.Clear;
    SQL.Add(' select a.numeropedido,  a.data_emissao,  a.codigo_cliente, ');
    SQL.Add(' a.valor_total, b.nome from DADOS_GERAIS_PEDIDO a ');
    SQL.Add(' INNER JOIN CLIENTES b on ');
    SQL.Add(' a.codigo_cliente = b.codigo ');
    SQL.Add(' where a.numeropedido = :numeropedido ');
    ParamByName('numeropedido').AsInteger  := StrToInt(NrPedido);
    Open;
    EditPedido.Text    :=  FormatFloat('0000',(FieldByName('numeropedido').AsInteger));
    DBEditCodigo.Text  :=  FormatFloat('000',(FieldByName('codigo_cliente').AsInteger));
    DBEditNomeCliente.Text:= trim(FieldByName('nome').AsString);
    DateTimePedido.DateTime := FieldByName('data_emissao').AsDateTime;
    end;
end;

procedure TFormPedidoVenda.DateTimePedidoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if key = 13 then
    EditCodProduto.SetFocus;
end;

procedure TFormPedidoVenda.DesabilitaBotaoPedido;
Begin
 SBtBuscaPedido.Visible := DBEditCodigo.Text = EmptyStr;
End;

procedure TFormPedidoVenda.DateTimePedidoKeyPress(Sender: TObject; var Key: Char);
begin
SdBtInsereProduto.Click;
end;

procedure TFormPedidoVenda.DBEditCodigoChange(Sender: TObject);
begin
DesabilitaBotaoPedido;
end;

procedure TFormPedidoVenda.DBEditCodigoExit(Sender: TObject);
begin
if trim(DBEditCodigo.Text) <> EmptyStr then
   DBEditNomeCliente.Text:=   CarregaCliente(trim(DBEditCodigo.Text));
end;

procedure TFormPedidoVenda.DBEditCodigoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key = 13 then
    DateTimePedido.SetFocus;
end;

procedure TFormPedidoVenda.DBEditCodigoKeyPress(Sender: TObject; var Key: Char);
begin
if not (Key in ['0'..'9', #8]) then
  begin
    Key := #0;
  end;
end;

procedure TFormPedidoVenda.DBGResultadoDrawColumnCell(Sender: TObject; const Rect: TRect;
  DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
if not (gdSelected in State) then
  begin
    if Odd((Sender as TDBGrid).DataSource.DataSet.RecNo) then
      (Sender as TDBGrid).Canvas.Brush.Color:= clWhite
    else
      (Sender as TDBGrid).Canvas.Brush.Color:= $00F1F2F3;

    (Sender as TDBGrid).Canvas.Font.Color:= clBlack;

    (Sender as TDBGrid).Canvas.FillRect(Rect);
    (Sender as TDBGrid).Canvas.TextOut(Rect.Left + 2, Rect.Top,
    Column.Field.DisplayText);
  end;
end;


procedure TFormPedidoVenda.DBGResultadoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if Key = VK_DELETE then
  begin
     if Application.MessageBox(' Deseja excluir este registro? ','              Exclusão de Dados de Pedido ', MB_ICONQUESTION + MB_YESNO ) = IDYES then
        DBGResultado.DataSource.DataSet.Delete
  end;
end;

procedure TFormPedidoVenda.EditCodProdutoExit(Sender: TObject);
begin
if trim(EditCodProduto.Text)<> EmptyStr then
   EditDescricaodoProduto.Text:=   CarregaProduto(trim(EditCodProduto.Text));
end;

procedure TFormPedidoVenda.EditCodProdutoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key = 13 then
    EditQtd.SetFocus;
end;

procedure TFormPedidoVenda.EditCodProdutoKeyPress(Sender: TObject;
  var Key: Char);
begin
if not (Key in ['0'..'9', #8]) then
  begin
    Key := #0;
  end;
end;

procedure TFormPedidoVenda.EditQtd1Exit(Sender: TObject);
var Valor: Double;
begin

end;

procedure TFormPedidoVenda.EditValorExit(Sender: TObject);
var Valor: Double;
begin
if (trim(EditValor.Text) <> '0.00') and (trim(EditQtd.Text) <> '0.00') then
  Begin
  InserePedidosProdutosGrid(StrToInt(trim(EditCodProduto.text)),StrToInt(trim(EditPedido.text)), StrToFloat(trim(EditQtd.Text)),StrToCurr(trim(EditValor.Text)));
  EditValor.Text:= '0.00';
  if TryStrToFloat(EditValor.Text, Valor) then
     EditValor.Text := FormatFloat('#,##0.00', Valor);
  EditQtd.Text:= '0.00';
  EditCodProduto.Clear;
  EditDescricaodoProduto.Clear;
  End
else
 Begin
 Application.MessageBox(pchar('Atenção usuário!!! Para Gravação de Pedido é necessário incluir Valores '), ' Atenção !', MB_ICONINFORMATION + mb_OK + mb_DefButton1);
 EditQtd.SetFocus;
 End;
end;

procedure TFormPedidoVenda.EditValorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if key = 13 then
    EditCodProduto.SetFocus;
end;

procedure TFormPedidoVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if Key = 27 then
   Close;
end;

procedure TFormPedidoVenda.FormShow(Sender: TObject);
begin
DesabilitaBotaoPedido;
EditCodProduto.SetFocus;
end;

procedure TFormPedidoVenda.HabilitaCamposNovoPedido;
begin
DataModulo.FQryPedidos_Produtos.Close;
DBEditCodigo.Clear;
DBEditCodigo.ReadOnly:= False;
DBEditNomeCliente.Clear;
DateTimePedido.Date:= Now;
DateTimePedido.Enabled:= True;
EditCodProduto.Clear;
EditCodProduto.ReadOnly:= False;
EditDescricaodoProduto.Clear;
EditQtd.Text:= '0.00';
EditValor.Text:= '0.00';
EditValor.ReadOnly:= False;
EditQtd.ReadOnly:= False;
LabelVlrTotal.Caption:='0.00';
DBEditCodigo.SetFocus;
end;

procedure TFormPedidoVenda.InsereNovoPedido(NrPedido: String);
begin
HabilitaCamposNovoPedido;
EditPedido.Text:= FormatFloat('000',MaxNumeroPedido);
end;

procedure TFormPedidoVenda.EditQtdExit(Sender: TObject);
var Valor: Double;
begin

if TryStrToFloat(EditQtd.Text, Valor) then
    EditQtd.Text := FormatFloat('#,##0.00', Valor);
end;

procedure TFormPedidoVenda.EditQtdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if key = 13 then
    EditValor.SetFocus;
end;



procedure TFormPedidoVenda.SBtBuscaPedidoClick(Sender: TObject);
begin
try
 Application.CreateForm(TFrmBuscaPedido, FrmBuscaPedido);
    FrmBuscaPedido.Showmodal;
  finally
 if FrmBuscaPedido.ModalResult= mrOk then
    DADOS_GERAIS_PEDIDO(trim(FrmBuscaPedido.EditBuscaPedido.Text));
    UFuncoes.ChamaGrid(StrToInt(FrmBuscaPedido.EditBuscaPedido.Text));
 end;
    FrmBuscaPedido.Free;
end;

procedure TFormPedidoVenda.SdBtInsereProdutoClick(Sender: TObject);
begin
if DBGResultado.DataSource.DataSet.IsEmpty then
   Begin
   if Application.MessageBox(' Confirma Inclusão dos Dados  ? ','              Inclusão de Dados de Pedido ', MB_ICONQUESTION + MB_YESNO ) = IDYES then
      InsereDadosGeraisPedido(StrToInt(trim(EditPedido.text)),StrToInt(trim(DBEditCodigo.text)), DateTimePedido.date);
   End;
end;


procedure TFormPedidoVenda.SdBtNovoPedidoClick(Sender: TObject);
begin
InsereNovoPedido(trim(EditPedido.Text));
end;
end.
