const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// "Sat 28 Nov".
String dateline(DateTime d) => '${_weekdays[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';

/// "28 Nov".
String shortDate(DateTime d) => '${d.day} ${_months[d.month - 1]}';

/// The edition number: days since the learner joined, starting at 1.
int editionNumber(DateTime? memberSince, DateTime today) {
  if (memberSince == null) return 1;
  final start = DateTime(memberSince.year, memberSince.month, memberSince.day);
  final now = DateTime(today.year, today.month, today.day);
  final days = now.difference(start).inDays;
  return days < 0 ? 1 : days + 1;
}
