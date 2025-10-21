import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/utils/extension.dart';

class AppCalendar extends StatefulWidget {
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final bool isCustom;
  final Function(DateTime, DateTime?)? onDateChange;

  const AppCalendar({
    super.key,
    this.initialStartDate,
    this.initialEndDate,
    this.onDateChange,
    this.isCustom = false,
  });

  @override
  State<AppCalendar> createState() => _AppCalendarState();
}

class _AppCalendarState extends State<AppCalendar> {
  final List<DateTime> _dateList = [];
  DateTime _currentMonthDate = DateTime.now();
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isCustom = false;

  @override
  void initState() {
    super.initState();
    _isCustom = widget.isCustom;
    _startDate = widget.initialStartDate;
    _endDate = widget.initialEndDate;
    _generateDateList(_currentMonthDate);
  }

  void _generateDateList(DateTime monthDate) {
    _dateList.clear();
    final firstDayOfGrid = DateTime(monthDate.year, monthDate.month, 0);
    final weekdayOffset = firstDayOfGrid.weekday % 7;

    for (int i = 1; i <= weekdayOffset; i++) {
      _dateList.add(firstDayOfGrid.subtract(Duration(days: weekdayOffset - i)));
    }

    for (int i = 0; i < 42 - weekdayOffset; i++) {
      _dateList.add(firstDayOfGrid.add(Duration(days: i + 1)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(),
        16.sizedHeight,
        Row(children: _buildWeekdayLabels()),
        Column(children: _buildDateCells()),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap:
              () => setState(() {
                _currentMonthDate = DateTime(
                  _currentMonthDate.year,
                  _currentMonthDate.month,
                  0,
                );
                _generateDateList(_currentMonthDate);
              }),
          child: AppAsset.icons.icArrowLeft.svg(
            colorFilter: AppColor.coolgray60.colorFilter,
          ),
        ),
        30.sizedWidth,
        Expanded(
          child: Text(
            DateFormat('MMMM yyyy').format(_currentMonthDate).toCapitalized,
            style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        ),
        30.sizedWidth,
        GestureDetector(
          onTap:
              () => setState(() {
                _currentMonthDate = DateTime(
                  _currentMonthDate.year,
                  _currentMonthDate.month + 2,
                  0,
                );
                _generateDateList(_currentMonthDate);
              }),
          child: AppAsset.icons.icArrowRight.svg(
            colorFilter: AppColor.coolgray80.colorFilter,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildWeekdayLabels() {
    return List.generate(7, (i) {
      return Expanded(
        child: Center(
          child: Text(
            DateFormat('E').format(_dateList[i]),
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: AppColor.primary100,
            ),
          ),
        ),
      );
    });
  }

  List<Widget> _buildDateCells() {
    final rows = <Widget>[];
    int index = 0;

    for (int i = 0; i < _dateList.length ~/ 7; i++) {
      final weekRow = <Widget>[];

      for (int j = 0; j < 7; j++) {
        final date = _dateList[index++];
        weekRow.add(
          Expanded(
            child: AspectRatio(
              aspectRatio: 1,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  _buildBackgroundHighlight(date),
                  _buildDateButton(date),
                ],
              ),
            ),
          ),
        );
      }

      rows.add(
        Row(mainAxisAlignment: MainAxisAlignment.center, children: weekRow),
      );
    }

    return rows;
  }

  Widget _buildBackgroundHighlight(DateTime date) {
    final bool isStart = _isStartDateRadius(date);
    final bool isEnd = _isEndDateRadius(date);

    return Container(
      margin: EdgeInsets.only(
        left: isStart ? 4 : 0,
        right: isEnd ? 4 : 0,
        top: 4,
        bottom: 4,
      ),
      decoration: BoxDecoration(
        color:
            (_startDate != null && _endDate != null)
                ? (_isStartOrEndDate(date) || _isInRange(date)
                    ? AppColor.primary100
                    : Colors.transparent)
                : Colors.transparent,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(isStart ? 50 : 0),
          topLeft: Radius.circular(isStart ? 50 : 0),
          topRight: Radius.circular(isEnd ? 50 : 0),
          bottomRight: Radius.circular(isEnd ? 50 : 0),
        ),
      ),
    );
  }

  Widget _buildDateButton(DateTime date) {
    final bool isSelected = _isStartOrEndDate(date);
    final isCurrentMonth = _currentMonthDate.month == date.month;

    return GestureDetector(
      onTap: () => _onDateClick(date),
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: isSelected ? AppColor.white : Colors.transparent,
        ),
        child: Center(
          child: Text(
            '${date.day}',
            style: TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
              color:
                  isSelected
                      ? AppColor.primary100
                      : isCurrentMonth
                      ? AppColor.primaryText
                      : AppColor.black,
            ),
          ),
        ),
      ),
    );
  }

  bool _isInRange(DateTime date) {
    return _startDate != null &&
        _endDate != null &&
        date.isAfter(_startDate!) &&
        date.isBefore(_endDate!);
  }

  bool _isStartOrEndDate(DateTime date) {
    return (date.year == _startDate?.year &&
            date.month == _startDate?.month &&
            date.day == _startDate?.day) ||
        (date.year == _endDate?.year &&
            date.month == _endDate?.month &&
            date.day == _endDate?.day);
  }

  bool _isStartDateRadius(DateTime date) {
    return (_startDate != null &&
            _startDate!.day == date.day &&
            _startDate!.month == date.month) ||
        date.weekday == DateTime.monday;
  }

  bool _isEndDateRadius(DateTime date) {
    return (_endDate != null &&
            _endDate!.day == date.day &&
            _endDate!.month == date.month) ||
        date.weekday == DateTime.sunday;
  }

  void _onDateClick(DateTime date) {
    if (!_isCustom) {
      _startDate = date;
      _endDate = date;
    } else {
      if (_startDate == null) {
        _startDate = date;
      } else if (_startDate != date && _endDate == null) {
        _endDate = date;
      } else if (_startDate == date) {
        _startDate = null;
      } else if (_endDate == date) {
        _endDate = null;
      }

      if (_startDate == null && _endDate != null) {
        _startDate = _endDate;
        _endDate = null;
      }

      if (_startDate != null && _endDate != null) {
        if (!_endDate!.isAfter(_startDate!)) {
          final temp = _startDate!;
          _startDate = _endDate;
          _endDate = temp;
        }

        final center = _startDate!.add(
          Duration(days: _endDate!.difference(_startDate!).inDays ~/ 2),
        );

        if (date.isBefore(center)) {
          _startDate = date;
        } else {
          _endDate = date;
        }
      }
    }

    setState(() {
      try {
        widget.onDateChange?.call(_startDate!, _endDate);
      } catch (_) {}
    });
  }
}
