// Province packs. The engine is province agnostic: content is
// data keyed by province id, so a new province is a content
// pack, never a rebuild. Ontario ships in full. Alberta ships
// as a working sample in this test run, proving a second pack
// loads and remaps cleanly. The rest are listed so families
// can see the roadmap.

class ProvincePack {
  final String id;
  final String name;

  /// The provincial assessment families practise for.
  final String testName;

  /// True when content ships for this province in this build.
  final bool live;

  final String note;

  const ProvincePack({
    required this.id,
    required this.name,
    required this.testName,
    required this.live,
    required this.note,
  });
}

const List<ProvincePack> provincePacks = [
  ProvincePack(
    id: 'ontario',
    name: 'Ontario',
    testName: 'EQAO',
    live: true,
    note: 'Full math content, grades 1 to 12.',
  ),
  ProvincePack(
    id: 'alberta',
    name: 'Alberta',
    testName: 'PAT',
    live: true,
    note: 'Sample pack in this test run. Full pack in Phase 3.',
  ),
  ProvincePack(
    id: 'bc',
    name: 'British Columbia',
    testName: 'FSA',
    live: false,
    note: 'Coming in Phase 3.',
  ),
  ProvincePack(
    id: 'saskatchewan',
    name: 'Saskatchewan',
    testName: 'Provincial assessments',
    live: false,
    note: 'On the roadmap.',
  ),
  ProvincePack(
    id: 'manitoba',
    name: 'Manitoba',
    testName: 'Provincial assessments',
    live: false,
    note: 'On the roadmap.',
  ),
  ProvincePack(
    id: 'atlantic',
    name: 'Atlantic Canada',
    testName: 'Provincial assessments',
    live: false,
    note: 'On the roadmap.',
  ),
  ProvincePack(
    id: 'quebec',
    name: 'Quebec',
    testName: 'Ministerial examinations',
    live: false,
    note: 'A separate French first project, planned last.',
  ),
];

ProvincePack provinceById(String id) {
  for (final pack in provincePacks) {
    if (pack.id == id) return pack;
  }
  return provincePacks.first;
}
