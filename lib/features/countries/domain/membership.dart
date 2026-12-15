/// International organisations reported by REST Countries v5
/// (`memberships.*`). [key] is the JSON key.
enum Membership {
  un('un', 'UN'),
  eu('eu', 'EU'),
  eurozone('eurozone', 'Eurozone'),
  schengen('schengen', 'Schengen'),
  g7('g7', 'G7'),
  g20('g20', 'G20'),
  nato('nato', 'NATO'),
  oecd('oecd', 'OECD'),
  commonwealth('commonwealth', 'Commonwealth'),
  asean('asean', 'ASEAN'),
  africanUnion('african_union', 'African Union'),
  arabLeague('arab_league', 'Arab League'),
  brics('brics', 'BRICS'),
  opec('opec', 'OPEC');

  const Membership(this.key, this.label);

  final String key;
  final String label;

  static Membership? fromKey(String key) {
    for (final m in values) {
      if (m.key == key) return m;
    }
    return null;
  }
}
