program PedidoVenda;

uses
  Vcl.Forms,
  Projeto in 'Projeto.pas' {FormPedidoVenda},
  DModulo in 'DModulo.pas' {DataModulo: TDataModule},
  UFuncoes in 'Unit\UFuncoes.pas',
  FormBuscaPedido in 'Unit\FormBuscaPedido.pas' {FrmBuscaPedido};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormPedidoVenda, FormPedidoVenda);
  Application.CreateForm(TDataModulo, DataModulo);
  Application.Run;
end.
