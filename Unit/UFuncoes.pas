unit UFuncoes;

interface
Uses

  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db,DBGrids, ExtCtrls, Gauges, Math, Grids, ComObj,
  FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, FireDAC.Comp.Client,
  FireDAC.Comp.UI, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet;
  function  CarregaProduto(CodProduto: String): String;
  Function  CarregaCliente(CodCliente: String): String;
  Procedure InsereDadosGeraisPedido(numeropedido,codigo_cliente : Integer; data_emissao : TDateTime);
  Procedure InserePedidosProdutosGrid(CodProduto,NrPedido : Integer; Quantidade,vr_unitario : Real);
  Function  SomaTotal(numeropedido : Integer):Real;
  Function  AtualizaSomaTotal(numeropedido : Integer):Currency;
  Function  RetornaValor(numeroPedido : Integer):Currency;
  Function  MaxNumeroPedido: InTeger;
  Procedure ChamaGrid(numeropedido : Integer);

  implementation

uses
DModulo,Projeto;

Function CarregaProduto(CodProduto: String): String;
var
  VQry: TFDQuery;
Begin
   VQry := TFDQuery.Create(nil);
  try
  VQry.Connection := DataModulo.FDConnecta;
    VQry.Close;
    VQry.SQL.Clear;
    VQry.SQL.Add('select codigo, descricao  ');
    VQry.SQL.Add('from PRODUTOS ');
    VQry.SQL.Add('WHERE ');
    VQry.SQL.Add('  codigo = :codigo');
    VQry.ParamByName('codigo').AsInteger := StrToInt(CodProduto);
    VQry.Open;
    if not VQry.IsEmpty then
      Result := VQry.FieldByName('descricao').AsString
    else
      Application.MessageBox(pchar('Atenção usuário!!! Produto não encontrado.'), ' Atenção !', MB_ICONINFORMATION + mb_OK + mb_DefButton1);
  finally
  end;
End;

Procedure ChamaGrid(numeropedido : Integer);
Begin
with DataModulo.FQryPedidos_Produtos do
  begin
    Close;
    SQL.Clear;
    SQL.Add(' select  a.autoincrem,  a.numeropedido, a.codigo_produto,a.quantidade, ');
    SQL.Add(' a.vr_unitario, (a.vr_unitario*a.quantidade) as total, b.descricao ');
    SQL.Add(' from PEDIDOS_PRODUTOS a ');
    SQL.Add(' inner join PRODUTOS b on ');
    SQL.Add(' a.codigo_produto = b.codigo ');
    SQL.Add(' Where a.numeropedido = :numeropedido ');
    ParamByName('numeropedido').AsInteger  := numeropedido;
    Open();
    FormPedidoVenda.LabelVlrTotal.Caption:= FormatFloat('#,##0.00',(AtualizaSomaTotal(numeropedido)));
  end;
End;

Function CarregaCliente(CodCliente: String): String;
var
  VQry: TFDQuery;
Begin
   VQry := TFDQuery.Create(nil);
  try
  VQry.Connection := DataModulo.FDConnecta;
    VQry.Close;
    VQry.SQL.Clear;
    VQry.SQL.Add('select  codigo, nome, cidade, uf from CLIENTES');
    VQry.SQL.Add(' where codigo = :codigo');
    VQry.ParamByName('codigo').AsInteger := StrToInt(CodCliente);
    VQry.Open;
    if not VQry.IsEmpty then
      Result := VQry.FieldByName('nome').AsString
    else
      Application.MessageBox(pchar('Atenção usuário!!! Cliente não encontrado.'), ' Atenção !', MB_ICONINFORMATION + mb_OK + mb_DefButton1);
  finally
  end;
End;

Procedure InsereDadosGeraisPedido(numeropedido,codigo_cliente : Integer; data_emissao : TDateTime);
 begin
with DataModulo.FQryDados_Gerais_Pedidos do
    begin
    Close;
    SQL.Clear;
    SQL.Add('INSERT INTO DADOS_GERAIS_PEDIDO ');
    SQL.Add('  (numeropedido, data_emissao, codigo_cliente) ');
    SQL.add('VALUES ');
    SQL.add('  (:numeropedido, :data_emissao,:codigo_cliente)');
     Try
    ParamByName('numeropedido').AsInteger  := numeropedido;
    ParamByName('data_emissao').AsDateTime := data_emissao;
    ParamByName('codigo_cliente').AsFloat  := codigo_cliente;
    ExecSQL;
    except
     on E: Exception do
        begin
          ShowMessage('Erro ao Inserir novo Registro. ' + E.Message);
          DataModulo.FDConnecta.RollbackRetaining;
          Exit;
        end;
      End;
    end;
End;


Procedure InserePedidosProdutosGrid(CodProduto,NrPedido : Integer; Quantidade,vr_unitario : Real);
Begin
with DataModulo.FQryPedidos_Produtos do
    begin
    Close;
    SQL.Clear;
    SQL.Add('INSERT INTO PEDIDOS_PRODUTOS ');
    SQL.Add('  (numeropedido, codigo_produto, quantidade,vr_unitario) ');
    SQL.add('VALUES ');
    SQL.add('  (:numeropedido, :codigo_produto, :quantidade, :vr_unitario)');
    Try
    ParamByName('numeropedido').AsInteger    := NrPedido;
    ParamByName('codigo_produto').AsInteger  := CodProduto;
    ParamByName('quantidade').AsFloat        := Quantidade;
    ParamByName('vr_unitario').AsFloat       := vr_unitario;
    ExecSQL;
    ChamaGrid(NrPedido);
 except
     on E: Exception do
        begin
          ShowMessage('Erro ao Inserir novo Registro. ' + E.Message);
          DataModulo.FDConnecta.RollbackRetaining;
          Exit;
        end;
      End;
    end;
End;

Function  SomaTotal(numeropedido : Integer):Real;
Begin
with DataModulo.FQrySomaTotal do
    begin
    Close;
    SQL.Clear;
    SQL.Add(' select sum(vr_unitario*quantidade) as Total from PEDIDOS_PRODUTOS ');
    SQL.Add(' where numeropedido = :numeropedido ');
    ParamByName('numeropedido').AsInteger := numeropedido;
    Open;
    Result:= FieldByName('Total').AsFloat;
    end;
End;

Function  AtualizaSomaTotal(numeropedido : Integer):Currency;
Begin
with DataModulo.FQryDados_Gerais_Pedidos do
    Begin
    SQL.Clear;
    SQL.Add('UPDATE DADOS_GERAIS_PEDIDO SET');
    SQL.Add(' valor_total = :valor_total ');
    SQL.Add('WHERE numeropedido = :numeropedido  ');
    try
    ParamByName('numeropedido').AsInteger := numeropedido;
    ParamByName('valor_total').AsFloat := SomaTotal(numeropedido);
    ExecSQL;
    Result:= RetornaValor(numeropedido);
 except
     on E: Exception do
        begin
          ShowMessage('Erro ao Inserir novo Registro. ' + E.Message);
          DataModulo.FDConnecta.RollbackRetaining;
          Exit;
        end;
      End;
    end;
End;

Function MaxNumeroPedido: InTeger;
Begin
with DataModulo.FQryMaxNovoPedido do
    begin
    Close;
    SQL.Clear;
    SQL.Add(' SELECT (COALESCE(MAX(numeropedido), 0) + 1) AS numero_pedido FROM DADOS_GERAIS_PEDIDO ');
    Open;
    Result:= FieldByName('numero_pedido').AsInteger;
    end;
End;


Function RetornaValor(numeroPedido : Integer):Currency;
var
  VQry: TFDQuery;
Begin
  VQry := TFDQuery.Create(nil);
  VQry.Connection := DataModulo.FDConnecta;
    VQry.Close;
    VQry.SQL.Clear;
    VQry.SQL.Add(' select valor_total,numeropedido from  DADOS_GERAIS_PEDIDO');
    VQry.SQL.Add(' where numeropedido = :numeropedido ');
    VQry.ParamByName('numeropedido').AsInteger := numeroPedido;
    VQry.Open;
    Result:= VQry.FieldByName('valor_total').AsFloat;
End;
end.
