package com.netreveal.support;

import java.time.Duration;

public class DurationFormatter {

    public String format(Duration duration) {
        if (duration == null) {
            return ".00";
        }

        long seconds = duration.getSeconds();
        long nanos = duration.getNano();

        if (nanos == 0 && seconds == 0) {
            return ".00";
        }

        return String.format("%.2f", Double.valueOf(seconds + "." + nanos));
    }
}
