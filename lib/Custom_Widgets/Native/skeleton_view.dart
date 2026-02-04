import 'package:flutter/material.dart';

class SkeletonListView extends StatefulWidget {
  final int itemCount;
  final Widget skeletonItemsDesign;
  const SkeletonListView(
      {super.key, required this.itemCount, required this.skeletonItemsDesign});

  @override
  State<SkeletonListView> createState() => _SkeletonListViewState();
}

class _SkeletonListViewState extends State<SkeletonListView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.4, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildSkeletonItem() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) => Opacity(
          opacity: _animation.value,
          child: widget.skeletonItemsDesign,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.itemCount,
      itemBuilder: (_, __) => buildSkeletonItem(),
    );
  }
}


/* 
Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 14,
                    color: Colors.grey.shade300,
                    margin: const EdgeInsets.only(bottom: 8),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.5,
                    height: 14,
                    color: Colors.grey.shade300,
                  )
                ],
              )
            ],
          ) */