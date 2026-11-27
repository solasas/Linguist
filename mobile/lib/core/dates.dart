const _weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
const _months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'];

/// "SAT 28 NOV".
String dateline(DateTime d) => '${_weekdays[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';

/// "28 NOV".
String shortDate(DateTime d) => '${d.day} ${_months[d.month - 1]}';

/// The edition number: days since the learner joined, starting at 1.
int editionNumber(DateTime? memberSince, DateTime today) {
  if (memberSince == null) return 1;
  final start = DateTime(memberSince.year, memberSince.month, memberSince.day);
  final now = DateTime(today.year, today.month, today.day);
  final days = now.difference(start).inDays;
  return days < 0 ? 1 : days + 1;
}
