import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news/core/constants/category_data.dart';
import 'package:news/core/extensions/extension.dart';

class CategoryWidget extends StatefulWidget {
  final CategoryData categoryData;
  final bool isLeft;
  final Function(CategoryData value) onNavigate;
  const CategoryWidget({
    super.key,
    required this.categoryData,
    required this.isLeft,
    required this.onNavigate
  });

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> with SingleTickerProviderStateMixin {
  Offset offset = Offset.zero;
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );
    _animation = Tween<Offset>(begin: Offset.zero, end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  void resetOffset() {
    _animation = Tween<Offset>(begin: offset, end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward(from: 0);
    _controller.addListener(() {
      setState(() {
        offset = _animation.value;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      margin: EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: context.appTheme.colorScheme.secondary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        textDirection: widget.isLeft ? TextDirection.rtl : TextDirection.ltr,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(widget.categoryData.image),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(widget.categoryData.name, style: context.appTextTheme.bodyLarge),
                GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    double newX = offset.dx + details.delta.dx;
                    if (widget.isLeft) {
                      if (newX <= 0 && newX >= -106) {
                        setState(() {
                          offset = Offset(newX, 0);
                        });
                      }
                    }else{
                      if (newX >= 0 && newX <= 106) {
                        setState(() {
                          offset = Offset(newX, 0);
                        });
                      }
                    }
                  },
                  onHorizontalDragEnd: (details) {
                    widget.onNavigate(widget.categoryData);
                    resetOffset();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: context.appTheme.primaryColor.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(84),
                    ),
                    child: Row(
                      textDirection: widget.isLeft ? TextDirection.ltr : TextDirection.rtl,
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("View All", style: context.appTextTheme.labelLarge),
                        ),
                        SizedBox(width: 8),
                        Transform.translate(
                          offset: offset,
                          child: CircleAvatar(
                            radius: 24,
                            backgroundColor: context.appTheme.primaryColor,
                            child: Icon(
                              widget.isLeft ? Icons.arrow_back_ios_new_rounded : Icons.arrow_forward_ios_rounded,
                              color: context.appTheme.colorScheme.secondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
