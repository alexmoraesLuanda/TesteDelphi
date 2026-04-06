unit DModulo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Comp.UI, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDataModulo = class(TDataModule)
    FDConnecta: TFDConnection;
    MySQLDriverLink: TFDPhysMySQLDriverLink;
    FDGUIxWaitCursor1: TFDGUIxWaitCursor;
    FQryClientes: TFDQuery;
    FQryProdutos: TFDQuery;
    FQryDados_Gerais_Pedidos: TFDQuery;
    FQryPedidos_Produtos: TFDQuery;
    FQryProdutosautoincrem: TFDAutoIncField;
    FQryProdutoscodigo: TIntegerField;
    FQryProdutosdescricao: TStringField;
    FQryProdutospreco_venda: TBCDField;
    FQryDados_Gerais_Pedidosnumeropedido: TIntegerField;
    FQryDados_Gerais_Pedidosdata_emissao: TDateField;
    FQryDados_Gerais_Pedidoscodigo_cliente: TIntegerField;
    FQryDados_Gerais_Pedidosvalor_total: TBCDField;
    DSPedidosGeraisProdutos: TDataSource;
    FQryDados_Gerais_Pedidosnome: TStringField;
    DSPedidosProdutos: TDataSource;
    FQryMaxNovoPedido: TFDQuery;
    FQryMaxNovoPedidonumero_pedido: TLargeintField;
    FQrySomaTotal: TFDQuery;
    FQrySomaTotalTotal: TFMTBCDField;
    FQryPequisaPedido: TFDQuery;
    IntegerField1: TIntegerField;
    FQryPedidos_Produtosautoincrem: TFDAutoIncField;
    FQryPedidos_Produtosnumeropedido: TIntegerField;
    FQryPedidos_Produtoscodigo_produto: TIntegerField;
    FQryPedidos_Produtosquantidade: TIntegerField;
    FQryPedidos_Produtosvr_unitario: TBCDField;
    FQryPedidos_Produtosdescricao: TStringField;
    FQryPedidos_Produtostotal: TFMTBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModulo: TDataModulo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
