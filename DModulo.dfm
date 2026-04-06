object DataModulo: TDataModulo
  OldCreateOrder = False
  Height = 288
  Width = 472
  object FDConnecta: TFDConnection
    Params.Strings = (
      'Database=PEDIDOS'
      'User_Name=root'
      'Password=@116800M0zfv8'
      'DriverID=MySQL')
    Connected = True
    LoginPrompt = False
    Left = 40
    Top = 32
  end
  object MySQLDriverLink: TFDPhysMySQLDriverLink
    VendorLib = 'C:\TesteCitel\PedidoVenda\dll\LIBMYSQL.DLL'
    Left = 104
    Top = 32
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 200
    Top = 32
  end
  object FQryClientes: TFDQuery
    Connection = FDConnecta
    SQL.Strings = (
      'select '
      '     codigo,'
      '     nome,'
      '     cidade,'
      '     uf '
      'from CLIENTES')
    Left = 24
    Top = 112
  end
  object FQryProdutos: TFDQuery
    Connection = FDConnecta
    SQL.Strings = (
      'select '
      '     autoincrem,'
      '     codigo,'
      '     descricao,'
      '     preco_venda'
      'from PRODUTOS')
    Left = 112
    Top = 104
    object FQryProdutosautoincrem: TFDAutoIncField
      FieldName = 'autoincrem'
      Origin = 'autoincrem'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FQryProdutoscodigo: TIntegerField
      FieldName = 'codigo'
      Origin = 'codigo'
      Required = True
    end
    object FQryProdutosdescricao: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      Size = 100
    end
    object FQryProdutospreco_venda: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'preco_venda'
      Origin = 'preco_venda'
      EditFormat = '#,##0.00'
      Precision = 10
      Size = 2
    end
  end
  object FQryDados_Gerais_Pedidos: TFDQuery
    Connection = FDConnecta
    SQL.Strings = (
      'select '
      #10'     a.numeropedido,'
      #10'     a.data_emissao,'#10' '
      '     a.codigo_cliente,'#10' '
      '     a.valor_total,'#10' '
      '     b.nome'#10'  '
      'from DADOS_GERAIS_PEDIDO a '
      #10'INNER JOIN CLIENTES b on'
      #10'a.codigo_cliente = b.codigo'#10)
    Left = 224
    Top = 104
    object FQryDados_Gerais_Pedidosnumeropedido: TIntegerField
      FieldName = 'numeropedido'
      Origin = 'numeropedido'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object FQryDados_Gerais_Pedidosdata_emissao: TDateField
      FieldName = 'data_emissao'
      Origin = 'data_emissao'
      Required = True
    end
    object FQryDados_Gerais_Pedidoscodigo_cliente: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'codigo_cliente'
      Origin = 'codigo_cliente'
    end
    object FQryDados_Gerais_Pedidosvalor_total: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'valor_total'
      Origin = 'valor_total'
      DisplayFormat = '#,##0.00'
      Precision = 10
      Size = 2
    end
    object FQryDados_Gerais_Pedidosnome: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'nome'
      Origin = 'nome'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object FQryPedidos_Produtos: TFDQuery
    Connection = FDConnecta
    SQL.Strings = (
      'select '#10' '
      '   a.autoincrem,'#10
      '   a.numeropedido,'#10
      '   a.codigo_produto,'#10
      '   a.quantidade,'#10' '
      '   a.vr_unitario,'#10' '
      '   (a.vr_unitario*a.quantidade) as total,'
      '   b.descricao'#10
      'from PEDIDOS_PRODUTOS a'#10' '
      'inner join PRODUTOS b on'
      'a.codigo_produto = b.codigo'#10' ')
    Left = 384
    Top = 104
    object FQryPedidos_Produtosautoincrem: TFDAutoIncField
      FieldName = 'autoincrem'
      Origin = 'autoincrem'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object FQryPedidos_Produtosnumeropedido: TIntegerField
      FieldName = 'numeropedido'
      Origin = 'numeropedido'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object FQryPedidos_Produtosdescricao: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'descricao'
      Origin = 'descricao'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object FQryPedidos_Produtoscodigo_produto: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'codigo_produto'
      Origin = 'codigo_produto'
    end
    object FQryPedidos_Produtosquantidade: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'quantidade'
      Origin = 'quantidade'
    end
    object FQryPedidos_Produtosvr_unitario: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'vr_unitario'
      Origin = 'vr_unitario'
      DisplayFormat = '#,##0.00'
      Precision = 10
      Size = 2
    end
    object FQryPedidos_Produtostotal: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'total'
      Origin = 'total'
      ProviderFlags = []
      ReadOnly = True
      DisplayFormat = '#,##0.00'
      Precision = 20
      Size = 2
    end
  end
  object DSPedidosGeraisProdutos: TDataSource
    DataSet = FQryDados_Gerais_Pedidos
    Left = 224
    Top = 169
  end
  object DSPedidosProdutos: TDataSource
    DataSet = FQryPedidos_Produtos
    Left = 384
    Top = 169
  end
  object FQryMaxNovoPedido: TFDQuery
    Connection = FDConnecta
    SQL.Strings = (
      
        'SELECT (COALESCE(MAX(numeropedido), 0) + 1) AS numero_pedido '#10'FR' +
        'OM PEDIDOS_PRODUTOS;')
    Left = 16
    Top = 168
    object FQryMaxNovoPedidonumero_pedido: TLargeintField
      AutoGenerateValue = arDefault
      FieldName = 'numero_pedido'
      Origin = 'numero_pedido'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object FQrySomaTotal: TFDQuery
    Connection = FDConnecta
    SQL.Strings = (
      'select '
      '      sum(vr_unitario*quantidade) as Total '
      'from PEDIDOS_PRODUTOS'#10
      'where numeropedido = :numeropedido')
    Left = 88
    Top = 168
    ParamData = <
      item
        Name = 'NUMEROPEDIDO'
        ParamType = ptInput
      end>
    object FQrySomaTotalTotal: TFMTBCDField
      AutoGenerateValue = arDefault
      FieldName = 'Total'
      Origin = 'Total'
      ProviderFlags = []
      ReadOnly = True
      Precision = 42
      Size = 2
    end
  end
  object FQryPequisaPedido: TFDQuery
    Connection = FDConnecta
    SQL.Strings = (
      'select '
      #10'     numeropedido'
      'from DADOS_GERAIS_PEDIDO'
      '')
    Left = 376
    Top = 48
    object IntegerField1: TIntegerField
      FieldName = 'numeropedido'
      Origin = 'numeropedido'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
  end
end
