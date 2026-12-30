import "dart:math";

typedef _Rows = ({List<int> before, List<int> last});

extension type const Nearness._(({int cost, int apart, String word}) how) {
  factory Nearness.between(String typed, String word) => Nearness._((
    cost: _costOf(typed, word),
    apart: typed.length - _shared(typed, word),
    word: word,
  ));

  static const _misplaced = 2;

  static const _mistaken = 3;

  static const _shortWord = 4;

  static const _further = 2;

  static int farthestFor(String typed) =>
      typed.length <= _shortWord ? _mistaken : _misplaced + _mistaken;

  bool isWithin(int cost) => how.cost <= cost;

  bool isBeside(Nearness nearest) => isWithin(nearest.how.cost + _further);

  int compareTo(Nearness other) => switch (how.cost.compareTo(other.how.cost)) {
    0 => switch (how.apart.compareTo(other.how.apart)) {
      0 => how.word.compareTo(other.how.word),
      final int apart => apart,
    },
    final int cost => cost,
  };

  static int _shared(String one, String other) =>
      Iterable<int>.generate(min(one.length, other.length))
          .takeWhile((at) => one[at] == other[at])
          .length;

  static int _costOf(String one, String other) =>
      Iterable<int>.generate(one.length)
          .fold<_Rows>(
            (
              before: const [],
              last: List.generate(other.length + 1, (at) => at * _misplaced),
            ),
            (rows, at) => (before: rows.last, last: _row(rows, one, other, at)),
          )
          .last
          .last;

  static List<int> _row(_Rows rows, String one, String other, int at) =>
      Iterable<int>.generate(other.length)
          .fold([(at + 1) * _misplaced], (row, to) {
            final isSame = one[at] == other[to];
            final isSwapped =
                at > 0 &&
                to > 0 &&
                one[at] == other[to - 1] &&
                one[at - 1] == other[to];
            final cost = [
              row.last + _misplaced,
              rows.last[to + 1] + _misplaced,
              rows.last[to] + (isSame ? 0 : _mistaken),
              if (isSwapped) rows.before[to - 1] + _misplaced,
            ].reduce(min);
            return [...row, cost];
          });
}
