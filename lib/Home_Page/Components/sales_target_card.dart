import 'package:flutter/material.dart';

class TargetAchievedCardDesign extends StatelessWidget {
  final double target;
  final double achieved;

  const TargetAchievedCardDesign({
    super.key,
    required this.target,
    required this.achieved,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (achieved / target).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Sales Performance",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.orange),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text("Target: ৳${target.toStringAsFixed(0)}",
                    style: TextStyle(color: Colors.grey.shade400)),
              ), // "Target: \$${target.toStringAsFixed(0)}"
              const SizedBox(width: 8),
              Expanded(
                child: Text("Achieved: ৳${achieved.toStringAsFixed(0)}",
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: progress < 0.3
                          ? Colors.red
                          : progress < 0.69
                              ? Colors.orange
                              : Colors.green,
                    )),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(
                progress < 0.3
                    ? Colors.red
                    : progress < 0.69
                        ? Colors.orange
                        : Colors.green,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.timelapse, color: Colors.orange),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "${(progress * 100).toStringAsFixed(1)}% of target achieved",
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade400,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
