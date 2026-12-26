  String formatDuration(Duration duration) { //includes minute and seconds 
    final minutes =
        duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds =
        duration.inSeconds.remainder(60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  
  String formatSeconds(Duration duration) { //for seconds generatetion only 1 minute  = 60sec ,2minute= 120sec
    return (duration.inMilliseconds / 1000).toStringAsFixed(3);
  }



    String formatDurationPrecise(Duration duration) { //includes minute, seconds and milliseconds too
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);
    final hundredths = duration.inMilliseconds.remainder(1000) ~/ 10;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}.'
        '${hundredths.toString().padLeft(2, '0')}';
  }
