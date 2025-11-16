import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show FilteringTextInputFormatter, LengthLimitingTextInputFormatter, HapticFeedback;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:motor/motor.dart';

double defaultHeight = 60.0;

const int kAnimDuration = 250;
const double kContainerRadius = 24.0;

const EdgeInsets kHorizontalPadding = EdgeInsets.symmetric(horizontal: 12.0);
const EdgeInsets kInnerPadding = EdgeInsets.symmetric(horizontal: 6);

class SplitEditPicker extends StatefulWidget {
  const SplitEditPicker({super.key});

  @override
  State<SplitEditPicker> createState() => _SplitEditPickerState();
}

class _SplitEditPickerState extends State<SplitEditPicker> {
  bool isExpanded = false;

  final double hourExpanded = 120.0;
  final double hourCollapsed = 64.0;

  final double minuteExpanded = 220.0;
  final double minuteCollapsed = 103.0;

  final double iconExpanded = 80.0;
  final double iconCollapsed = 40.0;

  final EdgeInsets collapsedIconMargin = EdgeInsets.zero;
  final EdgeInsets expandedIconMargin = const EdgeInsets.only(left: 10.0);
  final EdgeInsets expandedMinuteMargin = const EdgeInsets.only(left: 10.0);

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Container(
        padding: kHorizontalPadding,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible( child: _buildHourContainer()),
            Flexible( child: _buildMinuteContainer()),
      
                        _buildIconContainer(),
          ],
        ),
      ),
    );
  }

  Widget _textLabel(String label) => Text(
        label,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w300,
          color: CupertinoColors.systemGrey,
        ),
      );

  Widget _textValue(String value, String key) => 
  isExpanded ? TextFormField(
        key: ValueKey(key),
        readOnly: !isExpanded,
        maxLines: 1,
        decoration: InputDecoration.collapsed(
          enabled: isExpanded,
          border: InputBorder.none,
          hintText: value,
          hintStyle: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: CupertinoColors.black,
          ),
        ),
        
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(2),
        ],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: const TextStyle(
            fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
      ):Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black));

  Widget _buildEditIcon() =>
      Icon(Icons.edit, size: 32, color: CupertinoColors.systemGrey)
          .animate()
          .scale(begin: const Offset(1, 1), end: const Offset(0.9, 0.9))
          .fadeIn();

  Widget _buildConfirmIcon() =>
      Icon(Icons.check, size: 36, color: CupertinoColors.black)
          .animate()
          .scale(begin: const Offset(1, 1), end: const Offset(0.9, 0.9))
          .fadeIn();

  Widget _buildHourContainer() {
    return SingleMotionBuilder(
      motion: CupertinoMotion.bouncy(),
      value: isExpanded ? hourExpanded : hourCollapsed,
      builder: (context, width, child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: kInnerPadding,
          width: width,
          height: defaultHeight,
          decoration: BoxDecoration(
            color: CupertinoColors.systemGrey6,
            borderRadius: isExpanded
                ? BorderRadius.circular(kContainerRadius)
                : const BorderRadius.only(
                    topLeft: Radius.circular(kContainerRadius),
                    bottomLeft: Radius.circular(kContainerRadius),
                  ),
          ),
          child: child,
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //Flexible(child: _textValue("2", "hours")),
          isExpanded ? Flexible(child: _textValue("2", "hours")) : _textValue("2", "hours"),
          _textLabel(" hr."),
        ],
      ),
    );
  }

  Widget _buildMinuteContainer() {
    return SingleMotionBuilder(
      motion: CupertinoMotion.bouncy(),
      value: isExpanded ? minuteExpanded : minuteCollapsed,
      builder: (context, width, child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
         margin: isExpanded ? expandedMinuteMargin : EdgeInsets.zero,
         padding: kInnerPadding,
          width: width,
          height: defaultHeight,
          decoration: BoxDecoration(
            color: CupertinoColors.systemGrey6,
            borderRadius:
                isExpanded ? BorderRadius.circular(kContainerRadius) : null,
          ),
          child: child,
        );
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isExpanded ? Flexible(child: _textValue("30", "minutes")) : _textValue("30", "minutes"),
          _textLabel(" min."),
        ],
      ),
    );
  }

  Widget _buildIconContainer() {
    return InkWell(
      onTap: () => {
              HapticFeedback.lightImpact(),
        setState(() => isExpanded = !isExpanded),
      },
      child: SingleMotionBuilder(
        motion: CupertinoMotion.bouncy(),
        value: isExpanded ? iconExpanded : iconCollapsed,
        builder: (context, width, child) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: isExpanded ? expandedIconMargin : collapsedIconMargin,
            padding: kInnerPadding,
            width: width,
            height: defaultHeight,
            decoration: BoxDecoration(
              color: CupertinoColors.systemGrey6,
              borderRadius: isExpanded
                  ? BorderRadius.circular(kContainerRadius)
                  : const BorderRadius.only(
                      topRight: Radius.circular(kContainerRadius),
                      bottomRight: Radius.circular(kContainerRadius),
                    ),
            ),
            child: child,
          );
        },
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: kAnimDuration),
          child: isExpanded ? _buildConfirmIcon() : _buildEditIcon(),
        ),
      ),
    );
  }
}
