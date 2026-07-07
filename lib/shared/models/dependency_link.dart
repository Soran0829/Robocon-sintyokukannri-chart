class DependencyLink {
  const DependencyLink({
    required this.id,
    required this.fromTeamId,
    required this.toTeamId,
    required this.reason,
    required this.impact,
    required this.isBlocking,
  });

  final String id;
  final String fromTeamId;
  final String toTeamId;
  final String reason;
  final String impact;
  final bool isBlocking;
}
