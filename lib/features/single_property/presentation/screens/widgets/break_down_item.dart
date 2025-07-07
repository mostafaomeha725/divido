class BreakdownItem {
  final String label;
  final String amount;
  final bool highlight;

  const BreakdownItem({
    required this.label,
    required this.amount,
    this.highlight = false,
  });
}
