import 'package:flutter/material.dart';

import 'app_modules.dart';

circularProgressIndicator(double target, double progress) {
  return Stack(
    alignment: Alignment.center,
    children: [
      SizedBox(
        height: 80,
        width: 80,
        child: CircularProgressIndicator(
          value: progress / target,
          color: appColor1,
          backgroundColor: appColor2,
          strokeWidth: 10,
        ),
      ),
      Text(
        '${progress.toStringAsFixed(0)}%',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    ],
  );
}

linearProgressIndicator(var context, double target, double progress) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      SizedBox(
        width: screenWidth * 0.7,
        child: LinearProgressIndicator(
          color: appColor1,
          backgroundColor: appColor2,
          value: progress / target,
          minHeight: 18,
        ),
      ),
      Text(
        '${progress.toStringAsFixed(0)}%',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    ],
  );
}

Widget buildSegmentedProgressCard(
    {required BuildContext context, required double progressPercent}) {
  double containerWidth = MediaQuery.of(context).size.width;
  double progressWidth = containerWidth * progressPercent;

  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.grey[850],
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Performance Tracker",
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 231, 8, 8)),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            /* const Icon(Icons.timelapse, color: Colors.orange),
            const SizedBox(width: 8), */
            Expanded(
              child: Text(
                "Left: ${100 - (progressPercent * 100).toInt()}%",
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const Spacer(),
            Expanded(
              child: Text(
                "${(progressPercent * 100).toInt()}%",
                textAlign: TextAlign.end,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Background bar
        Container(
          width: containerWidth,
          height: 12,
          decoration: BoxDecoration(
            color: Colors.grey[700],
            borderRadius: BorderRadius.circular(4),
          ),
          child: Stack(
            children: [
              Container(
                width: progressWidth,
                decoration: BoxDecoration(
                  gradient: progressPercent <= 0.3
                      ? const LinearGradient(
                          colors: [Colors.red],
                          stops: [0.3],
                        )
                      : progressPercent >= 0.31 && progressPercent <= 0.7
                          ? LinearGradient(
                              colors: const [Colors.red, Colors.orange],
                              stops: [0.3, progressWidth],
                            )
                          : LinearGradient(
                              colors: const [
                                Colors.red,
                                Colors.orange,
                                Colors.green
                              ],
                              stops: [0.25, 0.65, progressWidth],
                            ),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(Icons.timelapse,
                color: progressPercent <= 0.3
                    ? Colors.red
                    : progressPercent >= 0.31 && progressPercent <= 0.7
                        ? Colors.orange
                        : Colors.green),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                "${(progressPercent * 100).toStringAsFixed(1)}% of Target Achieved ...",
                style: TextStyle(
                    fontSize: 14,
                    color: progressPercent <= 0.3
                        ? Colors.red
                        : progressPercent >= 0.31 && progressPercent <= 0.7
                            ? Colors.orange
                            : Colors.green,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget buildSegmentedProgressBar(var context, double progressPercent) {
  const double redSegment = 0.2; // 0-20%
  const double blueSegment = 0.4; // 20-60%
  const double greenSegment = 0.4; // 60-100%

  // Determine actual widths based on progress
  double containerWidth = MediaQuery.of(context).size.width * 0.8;
  double redWidth = containerWidth *
      (progressPercent >= redSegment ? redSegment : progressPercent);
  double blueWidth = containerWidth *
      (progressPercent >= redSegment + blueSegment
          ? blueSegment
          : (progressPercent - redSegment > 0
              ? progressPercent - redSegment
              : 0));
  double greenWidth = containerWidth *
      (progressPercent >= redSegment + blueSegment + greenSegment
          ? greenSegment
          : (progressPercent - redSegment - blueSegment > 0
              ? progressPercent - redSegment - blueSegment
              : 0));

  return Container(
    height: 8,
    decoration: BoxDecoration(
      color: Colors.grey,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Row(
      children: [
        // Segment 1 (Red, up to 20%)
        Container(
          width: redWidth,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(4),
              bottomLeft: const Radius.circular(4),
              topRight: redWidth == containerWidth * progressPercent
                  ? const Radius.circular(4)
                  : Radius.zero,
              bottomRight: redWidth == containerWidth * progressPercent
                  ? const Radius.circular(4)
                  : Radius.zero,
            ),
          ),
        ),

        // Segment 2 (Blue, up to 60%)
        if (blueWidth > 0)
          Container(
            width: blueWidth,
            color: Colors.blue,
          ),

        // Segment 3 (Green, up to 79%)
        if (greenWidth > 0)
          Container(
            width: greenWidth,
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.only(
                topRight: greenWidth ==
                        containerWidth *
                            (progressPercent - redSegment - blueSegment)
                    ? const Radius.circular(4)
                    : Radius.zero,
                bottomRight: greenWidth ==
                        containerWidth *
                            (progressPercent - redSegment - blueSegment)
                    ? const Radius.circular(4)
                    : Radius.zero,
              ),
            ),
          ),
      ],
    ),
  );
}

  /* Widget circularProgress() {
    return Padding(
      padding:
          EdgeInsets.symmetric(horizontal: screenWidth * 0.01, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: screenWidth * 0.27,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: screenWidth * 0.25,
                  width: screenWidth * 0.25,
                  child: CircularProgressIndicator(
                    value: progress / target,
                    color: appColor1,
                    backgroundColor: Colors.grey.shade300,
                    strokeWidth: 5,
                  ),
                ),
                SizedBox(
                  height: screenWidth * 0.18,
                  width: screenWidth * 0.18,
                  child: CircularProgressIndicator(
                    value: progress / target,
                    color: appColor2,
                    backgroundColor: Colors.grey.shade300,
                    strokeWidth: 5,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: screenWidth * 0.03),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(
                      height: screenWidth * 0.03,
                      width: screenWidth * 0.03,
                      child: const CircularProgressIndicator(
                        backgroundColor: appColor1,
                        value: 0,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Expanded(
                      child: Text(
                        "Total Sales $progress",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    SizedBox(
                      height: screenWidth * 0.03,
                      width: screenWidth * 0.03,
                      child: const CircularProgressIndicator(
                        backgroundColor: appColor2,
                        value: 0,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.02),
                    Expanded(
                      child: Text(
                        "Shop Added $progress",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  } */