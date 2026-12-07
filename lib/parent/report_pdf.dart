// The weekly report: a clean one to two page PDF per child
// covering the dashboard highlights for the week.
//
// The builder sits behind the WeeklyReportBuilder interface
// so the dashboard data assembly can be tested without the
// PDF layer, and so a different renderer could replace this
// one without touching the parent zone screens.

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models.dart';
import 'dashboard_data.dart';

/// Builds the weekly report PDF bytes for one child.
abstract class WeeklyReportBuilder {
  Future<List<int>> buildPdf(ChildDashboard dashboard);
}

String _dateLabel(DateTime day) {
  const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  return '${months[day.month - 1]} ${day.day}, ${day.year}';
}

class PdfWeeklyReportBuilder implements WeeklyReportBuilder {
  const PdfWeeklyReportBuilder();

  @override
  Future<List<int>> buildPdf(ChildDashboard dashboard) async {
    final doc = pw.Document();
    final weekEnd = dashboard.weekStart.add(const Duration(days: 6));
    final base = pw.TextStyle(fontSize: 11, color: PdfColors.grey800);
    final heading = pw.TextStyle(
      fontSize: 14,
      fontWeight: pw.FontWeight.bold,
      color: PdfColors.grey900,
    );
    final title = pw.TextStyle(
      fontSize: 22,
      fontWeight: pw.FontWeight.bold,
      color: PdfColors.grey900,
    );

    pw.Widget statRow(String label, String value) {
      return pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 3),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(label, style: base),
            pw.Text(
              value,
              style: base.copyWith(fontWeight: pw.FontWeight.bold),
            ),
          ],
        ),
      );
    }

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.letter,
        margin: const pw.EdgeInsets.all(40),
        build: (context) => [
          pw.Text('Weekly Math Report', style: title),
          pw.SizedBox(height: 4),
          pw.Text(
            '${dashboard.childName}  ·  ${dashboard.grade.label}',
            style: heading,
          ),
          pw.Text(
            'Week of ${_dateLabel(dashboard.weekStart)} to ${_dateLabel(weekEnd)}',
            style: base,
          ),
          pw.SizedBox(height: 16),
          pw.Text('This week', style: heading),
          statRow(
            'Practice days',
            '${dashboard.practiceDaysThisWeek} of 7',
          ),
          statRow(
            'Questions answered',
            '${dashboard.questionsThisWeek}',
          ),
          statRow(
            'Estimated practice time',
            'About ${dashboard.estimatedMinutesThisWeek} minutes '
                '(estimate, based on $estimateSecondsPerQuestion '
                'seconds per question)',
          ),
          statRow('Day streak', '${dashboard.dayStreak} days'),
          statRow(
            'Best run of correct answers',
            '${dashboard.bestRun}',
          ),
          statRow(
            'Current run of correct answers',
            '${dashboard.currentRun}',
          ),
          pw.SizedBox(height: 14),
          pw.Text('Progress so far', style: heading),
          statRow(
            'Topics completed',
            '${dashboard.topicsCompleted} of ${dashboard.topicsTotal}',
          ),
          statRow(
            'Overall accuracy',
            '${dashboard.overallPercent} percent '
                '(${dashboard.totalCorrect} of '
                '${dashboard.totalAttempted})',
          ),
          statRow(
            'Word problems solved',
            '${dashboard.wordProblemsSolved} of '
                '${dashboard.wordProblemsTotal}',
          ),
          statRow('Sprites earned', '${dashboard.spritesEarned}'),
          if (dashboard.mostRecentSpriteName != null)
            statRow(
              'Most recent sprite',
              dashboard.mostRecentSpriteName!,
            ),
          statRow('Bosses beaten', '${dashboard.bossesBeaten}'),
          pw.SizedBox(height: 14),
          pw.Text('Accuracy by strand', style: heading),
          for (final row in dashboard.strandAccuracy)
            statRow(
              row.strand.label,
              row.total == 0
                  ? 'Not started yet'
                  : '${row.percent} percent (${row.correct} of '
                      '${row.total})',
            ),
          pw.SizedBox(height: 14),
          pw.Text('Encouragement', style: heading),
          pw.Text(
            dashboard.comebacks > 0
                ? '${dashboard.childName} came back from a wrong first '
                    'try to get the answer right '
                    '${dashboard.comebacks} times in total. '
                    '${dashboard.topicsPushedThrough} topics were '
                    'finished even after missed questions along the way.'
                : '${dashboard.childName} kept practising this week. '
                    'Every practice day adds up, and the day streak '
                    'shows the habit building.',
            style: base,
          ),
          pw.SizedBox(height: 14),
          pw.Text('Where more practice will help', style: heading),
          if (dashboard.struggleSpots.isEmpty)
            pw.Text(
              'No topic stands out as a struggle spot right now.',
              style: base,
            )
          else
            for (final spot in dashboard.struggleSpots.take(6))
              pw.Text(
                '${spot.topic}: ${spot.correct} of ${spot.attempted} '
                'questions correct so far.',
                style: base,
              ),
          if (dashboard.unfinishedRunTopic != null) ...[
            pw.SizedBox(height: 8),
            pw.Text(
              'One run was left unfinished: '
              '${dashboard.unfinishedRunTopic}. It is saved and can '
              'be continued from the home screen.',
              style: base,
            ),
          ],
        ],
      ),
    );
    return doc.save();
  }
}
