class SummaryWeekly {
  final num totalPenjualan;
  final num totalProfit;
  final int totalTx;
  final int totalProductMove;
  final String startDt;
  final String endDt;

  SummaryWeekly({
    required this.totalPenjualan,
    required this.totalProfit,
    required this.totalProductMove,
    required this.totalTx,
    required this.startDt,
    required this.endDt,
  });

  factory SummaryWeekly.fromJson(Map<String, dynamic> json) {
    return SummaryWeekly(
      totalPenjualan: json['total_penjualan'],
      totalProfit: json['total_profit_transaksi'],
      totalProductMove: json['total_produk'],
      totalTx: json['total_tx'],
      startDt: json['start_date'],
      endDt: json['end_date'],
    );
  }
}
