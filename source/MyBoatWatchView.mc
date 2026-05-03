import Toybox.Graphics;
import Toybox.Lang;
import Toybox.WatchUi;
using Toybox.Math as Math;
using Toybox.Time;
using Toybox.Time.Gregorian;

class MyBoatWatchView extends WatchUi.View {

    function initialize() {
        View.initialize();
    }

    function onShow() as Void {
    }

    function onHide() as Void {
    }

    function onUpdate(dc) {
        var width = dc.getWidth();
        var height = dc.getHeight();
        var app = getApp();
        var selectedIndex = app.getSelectedTideIndex();
        var isTodayGraphPage = app.isTodayGraphPage();

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();
        drawBackgroundWatermark(dc, width, height);

        drawTideDay(dc, width, height, getTideInfoAt(selectedIndex), isTodayGraphPage);
    }

    function drawBackgroundWatermark(dc, width, height) {
        var watermark = WatchUi.loadResource(Rez.Drawables.ThelmacitaWatermark);
        dc.drawBitmap((width - watermark.getWidth()) / 2, (height - watermark.getHeight()) / 2, watermark);
    }

    function drawTideDay(dc, width, height, tideInfo as Dictionary?, isFirstPage) {
        var dateY = isFirstPage ? 4 : 18;
        var rowStartY = isFirstPage ? 48 : 80;
        var separatorY = 150;

        if (tideInfo == null) {
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawText(width / 2, height / 2, Graphics.FONT_SMALL, "Aucune donnee", Graphics.TEXT_JUSTIFY_CENTER);
            return;
        }

        dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(width / 2, dateY, Graphics.FONT_LARGE, isFirstPage ? "Today" : formatDisplayDateWithWeekday(tideInfo[:date]), Graphics.TEXT_JUSTIFY_CENTER);

        drawChronologicalTideRows(dc, width, rowStartY, tideInfo, isFirstPage);

        if (isFirstPage) {
            dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
            dc.drawLine(36, separatorY, width - 36, separatorY);
            drawTideWatermark(dc, width, 176, height - 26, tideInfo);
        }
    }

    function drawChronologicalTideRows(dc, width, rowStartY, tideInfo as Dictionary, isFirstPage) {
        var labels = ["H", "H", "B", "B"];
        var times = [tideInfo[:HHmatin], tideInfo[:HHsoir], tideInfo[:BHmatin], tideInfo[:BHsoir]];
        var heights = [tideInfo[:HHmatinHeight], tideInfo[:HHsoirHeight], tideInfo[:BHmatinHeight], tideInfo[:BHsoirHeight]];
        var coefficients = [tideInfo[:HCmatin], tideInfo[:HCsoir], null, null];
        var sortTimes = [
            tideTimeToMinutes(times[0]),
            tideTimeToMinutes(times[1]),
            tideTimeToMinutes(times[2]),
            tideTimeToMinutes(times[3])
        ];

        sortTideRows(labels, times, heights, coefficients, sortTimes);

        var nextTideIndex = getNextTideRowIndex(sortTimes, isFirstPage);

        if (isFirstPage) {
            var previousTideIndex = getPreviousTideRowIndex(sortTimes);

            if (previousTideIndex >= 0) {
                drawTideRow(dc, width, rowStartY, labels[previousTideIndex], formatTideTime(times[previousTideIndex]), coefficients[previousTideIndex], false);
            }

            if (nextTideIndex >= 0) {
                drawTideRow(dc, width, rowStartY + 44, labels[nextTideIndex], formatTideTime(times[nextTideIndex]), coefficients[nextTideIndex], true);
            } else {
                drawNextDayTideRow(dc, width, rowStartY + 44, tideInfo);
            }
        } else {
            for (var i = 0; i < labels.size(); i += 1) {
                drawTideRow(dc, width, rowStartY + (i * 58), labels[i], formatTideTime(times[i]), coefficients[i], false);
            }
        }
    }

    function drawNextDayTideRow(dc, width, y, tideInfo as Dictionary) {
        var tideIndex = getTideIndex(tideInfo[:date]);

        if (tideIndex < 0) {
            return;
        }

        var nextDayInfo = getTideInfoAt(tideIndex + 1);

        if (nextDayInfo == null) {
            return;
        }

        var labels = ["H", "H", "B", "B"];
        var times = [nextDayInfo[:HHmatin], nextDayInfo[:HHsoir], nextDayInfo[:BHmatin], nextDayInfo[:BHsoir]];
        var heights = [nextDayInfo[:HHmatinHeight], nextDayInfo[:HHsoirHeight], nextDayInfo[:BHmatinHeight], nextDayInfo[:BHsoirHeight]];
        var coefficients = [nextDayInfo[:HCmatin], nextDayInfo[:HCsoir], null, null];
        var sortTimes = [
            tideTimeToMinutes(times[0]),
            tideTimeToMinutes(times[1]),
            tideTimeToMinutes(times[2]),
            tideTimeToMinutes(times[3])
        ];

        sortTideRows(labels, times, heights, coefficients, sortTimes);

        var firstTideIndex = getFirstValidTideRowIndex(sortTimes);
        if (firstTideIndex >= 0) {
            drawTideRow(dc, width, y, labels[firstTideIndex], formatTideTime(times[firstTideIndex]), coefficients[firstTideIndex], true);
        }
    }

    function drawTideRow(dc, width, y, label, timeText, coefficient, isNextTide) {
        dc.setColor(isNextTide ? Graphics.COLOR_GREEN : Graphics.COLOR_BLUE, Graphics.COLOR_TRANSPARENT);
        dc.drawText(68, y - 4, Graphics.FONT_LARGE, label, Graphics.TEXT_JUSTIFY_CENTER);

        dc.setColor(isNextTide ? Graphics.COLOR_GREEN : Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
        dc.drawText((width / 2) - 4, y - 8, Graphics.FONT_NUMBER_MILD, timeText, Graphics.TEXT_JUSTIFY_CENTER);

        if (coefficient != null) {
            dc.setColor(0xFF9900, Graphics.COLOR_TRANSPARENT);
            dc.drawText(width - 58, y - 8, Graphics.FONT_NUMBER_MILD, coefficient, Graphics.TEXT_JUSTIFY_RIGHT);
        }
    }

    function drawTideWatermark(dc, width, top, bottom, tideInfo as Dictionary) {
        var eventTimes = [
            tideTimeToMinutes(tideInfo[:HHmatin]),
            tideTimeToMinutes(tideInfo[:HHsoir]),
            tideTimeToMinutes(tideInfo[:BHmatin]),
            tideTimeToMinutes(tideInfo[:BHsoir])
        ];
        var eventHeights = [
            tideHeightToMeters(tideInfo[:HHmatinHeight]),
            tideHeightToMeters(tideInfo[:HHsoirHeight]),
            tideHeightToMeters(tideInfo[:BHmatinHeight]),
            tideHeightToMeters(tideInfo[:BHsoirHeight])
        ];

        sortTideEvents(eventTimes, eventHeights);

        var eventCount = countTideEvents(eventTimes);
        if (eventCount < 2) {
            return;
        }

        var minHeight = eventHeights[0];
        var maxHeight = eventHeights[0];
        for (var i = 1; i < eventCount; i += 1) {
            if (eventHeights[i] < minHeight) {
                minHeight = eventHeights[i];
            }
            if (eventHeights[i] > maxHeight) {
                maxHeight = eventHeights[i];
            }
        }

        var plotLeft = (width / 2) - 112;
        var plotRight = (width / 2) + 112;
        var plotTop = top + 6;
        var plotBottom = bottom - 28;
        var currentMinute = getCurrentMinuteOfDay();
        var halfWindowMinutes = 720;

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);

        drawHeightGuides(dc, plotLeft, plotRight, plotTop, plotBottom, minHeight, maxHeight);
        drawCenteredGraphTimeLabels(dc, plotLeft, plotRight, plotBottom, currentMinute, halfWindowMinutes);
        drawCenteredTideCurve(dc, plotLeft, plotRight, plotTop, plotBottom, currentMinute, halfWindowMinutes, eventTimes, eventHeights, eventCount, minHeight, maxHeight);

        var currentHeight = interpolateTideHeight(currentMinute, eventTimes, eventHeights, eventCount);
        if (currentHeight != null) {
            var markerX = (plotLeft + plotRight) / 2;
            var markerY = heightToY(currentHeight, minHeight, maxHeight, plotTop, plotBottom);

            dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_TRANSPARENT);
            dc.drawLine(markerX, plotTop, markerX, plotBottom);

            dc.setColor(Graphics.COLOR_BLUE, Graphics.COLOR_TRANSPARENT);
            dc.fillCircle(markerX, markerY, 10);
        }
    }

    function drawHeightGuides(dc, left, right, top, bottom, minHeight, maxHeight) {
        var maxY = heightToY(maxHeight, minHeight, maxHeight, top, bottom);
        var minY = heightToY(minHeight, minHeight, maxHeight, top, bottom);

        var labelX = right + 42;
        var lineRight = right + 4;

        dc.setColor(Graphics.COLOR_DK_GRAY, Graphics.COLOR_TRANSPARENT);
        drawDashedHorizontalLine(dc, left, lineRight, maxY);
        drawDashedHorizontalLine(dc, left, lineRight, minY);

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        dc.drawText(labelX, maxY - 34, Graphics.FONT_SMALL, formatGraphHeight(maxHeight), Graphics.TEXT_JUSTIFY_RIGHT);
        dc.drawText(labelX, minY - 36, Graphics.FONT_SMALL, formatGraphHeight(minHeight), Graphics.TEXT_JUSTIFY_RIGHT);
    }

    function drawCenteredGraphTimeLabels(dc, left, right, bottom, centerMinute, halfWindowMinutes) {
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        var startMinute = centerMinute - halfWindowMinutes;
        var endMinute = centerMinute + halfWindowMinutes;
        var markers = [0, 360, 720, 1080];

        for (var markerIndex = 0; markerIndex < markers.size(); markerIndex += 1) {
            var markerMinute = getMarkerInWindow(markers[markerIndex], startMinute, endMinute);
            var x = windowMinuteToX(markerMinute, startMinute, endMinute, left, right);
            dc.drawLine(x, bottom - 8, x, bottom + 8);
            dc.drawLine(x + 1, bottom - 8, x + 1, bottom + 8);
            dc.drawText(x, bottom + 2, Graphics.FONT_SMALL, formatHourNumber(markers[markerIndex]), Graphics.TEXT_JUSTIFY_CENTER);
        }
    }

    function getMarkerInWindow(markerMinute, startMinute, endMinute) {
        while (markerMinute < startMinute) {
            markerMinute += 1440;
        }
        while (markerMinute > endMinute) {
            markerMinute -= 1440;
        }

        return markerMinute;
    }

    function formatHourNumber(minute) {
        return "" + (normalizeMinute(minute) / 60);
    }

    function drawFullDayGraphTimeLabels(dc, left, right, bottom) {
        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);
        var markers = [360, 720, 1080];

        for (var i = 0; i < markers.size(); i += 1) {
            var x = timeToX(markers[i], left, right);
            dc.drawText(x, bottom + 2, Graphics.FONT_XTINY, formatHourMarker(markers[i]), Graphics.TEXT_JUSTIFY_CENTER);
        }
    }

    function getNearestSixHourMarker(minute) {
        return ((minute + 180) / 360) * 360;
    }

    function formatHourMarker(minute) {
        var normalizedMinute = normalizeMinute(minute);
        return pad2(normalizedMinute / 60) + "h";
    }

    function drawCenteredTideCurve(dc, left, right, top, bottom, centerMinute, halfWindowMinutes, eventTimes as Array, eventHeights as Array, eventCount, minHeight, maxHeight) {
        var startMinute = centerMinute - halfWindowMinutes;
        var endMinute = centerMinute + halfWindowMinutes;
        var previousX = left;
        var previousMinute = normalizeMinute(startMinute);
        var previousHeight = interpolateTideHeight(previousMinute, eventTimes, eventHeights, eventCount);
        var previousY = heightToY(previousHeight, minHeight, maxHeight, top, bottom);

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);

        for (var step = 1; step <= 36; step += 1) {
            var windowMinute = startMinute + (((endMinute - startMinute) * step) / 36);
            var minute = normalizeMinute(windowMinute);
            var tideHeight = interpolateTideHeight(minute, eventTimes, eventHeights, eventCount);
            var x = windowMinuteToX(windowMinute, startMinute, endMinute, left, right);
            var y = heightToY(tideHeight, minHeight, maxHeight, top, bottom);

            drawThickLine(dc, previousX, previousY, x, y);
            previousX = x;
            previousY = y;
        }
    }

    function drawFullDayTideCurve(dc, left, right, top, bottom, eventTimes as Array, eventHeights as Array, eventCount, minHeight, maxHeight) {
        var previousX = left;
        var previousMinute = 0;
        var previousHeight = interpolateTideHeight(previousMinute, eventTimes, eventHeights, eventCount);
        var previousY = heightToY(previousHeight, minHeight, maxHeight, top, bottom);

        dc.setColor(Graphics.COLOR_LT_GRAY, Graphics.COLOR_TRANSPARENT);

        for (var step = 1; step <= 72; step += 1) {
            var minute = (1440 * step) / 72;
            var tideHeight = interpolateTideHeight(minute, eventTimes, eventHeights, eventCount);
            var x = timeToX(minute, left, right);
            var y = heightToY(tideHeight, minHeight, maxHeight, top, bottom);

            drawThickLine(dc, previousX, previousY, x, y);
            previousX = x;
            previousY = y;
        }
    }

    function drawDashedHorizontalLine(dc, left, right, y) {
        var x = left;
        while (x < right) {
            var endX = x + 8;
            if (endX > right) {
                endX = right;
            }
            dc.drawLine(x, y, endX, y);
            x += 14;
        }
    }

    function drawTideDayBoundarySegments(dc, left, right, top, bottom, eventTimes as Array, eventHeights as Array, eventCount, minHeight, maxHeight) {
        var firstTime = eventTimes[0];
        var firstHeight = eventHeights[0];
        var lastTime = eventTimes[eventCount - 1];
        var lastHeight = eventHeights[eventCount - 1];

        if (firstTime > 0) {
            var startHeight = easedHeight(lastHeight, firstHeight, (1440 - lastTime).toFloat() / (1440 - lastTime + firstTime).toFloat());
            drawTideSegment(dc, left, right, top, bottom, 0, startHeight, firstTime, firstHeight, minHeight, maxHeight);
        }

        if (lastTime < 1440) {
            var endHeight = easedHeight(lastHeight, firstHeight, (1440 - lastTime).toFloat() / (1440 - lastTime + firstTime).toFloat());
            drawTideSegment(dc, left, right, top, bottom, lastTime, lastHeight, 1440, endHeight, minHeight, maxHeight);
        }
    }

    function drawTideSegment(dc, left, right, top, bottom, startMinute, startHeight, endMinute, endHeight, minHeight, maxHeight) {
        var previousX = timeToX(startMinute, left, right);
        var previousY = heightToY(startHeight, minHeight, maxHeight, top, bottom);

        for (var step = 1; step <= 16; step += 1) {
            var minute = startMinute + (((endMinute - startMinute) * step) / 16);
            var tideHeight = easedHeight(startHeight, endHeight, step / 16.0);
            var x = timeToX(minute, left, right);
            var y = heightToY(tideHeight, minHeight, maxHeight, top, bottom);

            drawThickLine(dc, previousX, previousY, x, y);
            previousX = x;
            previousY = y;
        }
    }

    function drawThickLine(dc, x1, y1, x2, y2) {
        dc.drawLine(x1, y1, x2, y2);
        dc.drawLine(x1, y1 - 1, x2, y2 - 1);
        dc.drawLine(x1, y1 + 1, x2, y2 + 1);
        dc.drawLine(x1 - 1, y1, x2 - 1, y2);
        dc.drawLine(x1 + 1, y1, x2 + 1, y2);
    }

    function sortTideEvents(eventTimes as Array, eventHeights as Array) {
        for (var i = 0; i < eventTimes.size(); i += 1) {
            for (var j = 0; j < eventTimes.size() - 1; j += 1) {
                if (shouldSwapEvents(eventTimes[j], eventTimes[j + 1])) {
                    var time = eventTimes[j];
                    var tideHeight = eventHeights[j];

                    eventTimes[j] = eventTimes[j + 1];
                    eventHeights[j] = eventHeights[j + 1];
                    eventTimes[j + 1] = time;
                    eventHeights[j + 1] = tideHeight;
                }
            }
        }
    }

    function sortTideRows(labels as Array, times as Array, heights as Array, coefficients as Array, sortTimes as Array) {
        for (var i = 0; i < sortTimes.size(); i += 1) {
            for (var j = 0; j < sortTimes.size() - 1; j += 1) {
                if (shouldSwapEvents(sortTimes[j], sortTimes[j + 1])) {
                    var sortTime = sortTimes[j];
                    var label = labels[j];
                    var time = times[j];
                    var tideHeight = heights[j];
                    var coefficient = coefficients[j];

                    sortTimes[j] = sortTimes[j + 1];
                    labels[j] = labels[j + 1];
                    times[j] = times[j + 1];
                    heights[j] = heights[j + 1];
                    coefficients[j] = coefficients[j + 1];

                    sortTimes[j + 1] = sortTime;
                    labels[j + 1] = label;
                    times[j + 1] = time;
                    heights[j + 1] = tideHeight;
                    coefficients[j + 1] = coefficient;
                }
            }
        }
    }

    function shouldSwapEvents(leftTime, rightTime) {
        if (leftTime == null) {
            return rightTime != null;
        }
        if (rightTime == null) {
            return false;
        }

        return leftTime > rightTime;
    }

    function getNextTideRowIndex(sortTimes as Array, isFirstPage) {
        if (!isFirstPage) {
            return 0;
        }

        var currentMinute = getCurrentMinuteOfDay();
        for (var i = 0; i < sortTimes.size(); i += 1) {
            if (sortTimes[i] != null && sortTimes[i] >= currentMinute) {
                return i;
            }
        }

        return -1;
    }

    function getPreviousTideRowIndex(sortTimes as Array) {
        var currentMinute = getCurrentMinuteOfDay();
        var previousIndex = -1;

        for (var i = 0; i < sortTimes.size(); i += 1) {
            if (sortTimes[i] != null && sortTimes[i] < currentMinute) {
                previousIndex = i;
            }
        }

        return previousIndex;
    }

    function getFirstValidTideRowIndex(sortTimes as Array) {
        for (var i = 0; i < sortTimes.size(); i += 1) {
            if (sortTimes[i] != null) {
                return i;
            }
        }

        return -1;
    }

    function countTideEvents(eventTimes as Array) {
        var count = 0;
        for (var i = 0; i < eventTimes.size(); i += 1) {
            if (eventTimes[i] != null) {
                count += 1;
            }
        }

        return count;
    }

    function interpolateTideHeight(minute, eventTimes as Array, eventHeights as Array, eventCount) {
        for (var i = 0; i < eventCount - 1; i += 1) {
            if (minute >= eventTimes[i] && minute <= eventTimes[i + 1]) {
                var ratio = (minute - eventTimes[i]).toFloat() / (eventTimes[i + 1] - eventTimes[i]).toFloat();
                return easedHeight(eventHeights[i], eventHeights[i + 1], ratio);
            }
        }

        var firstTime = eventTimes[0];
        var firstHeight = eventHeights[0];
        var lastTime = eventTimes[eventCount - 1];
        var lastHeight = eventHeights[eventCount - 1];

        if (minute < firstTime) {
            var earlyRatio = (minute + 1440 - lastTime).toFloat() / (firstTime + 1440 - lastTime).toFloat();
            return easedHeight(lastHeight, firstHeight, earlyRatio);
        }

        if (minute > lastTime) {
            var lateRatio = (minute - lastTime).toFloat() / (firstTime + 1440 - lastTime).toFloat();
            return easedHeight(lastHeight, firstHeight, lateRatio);
        }

        return null;
    }

    function easedHeight(startHeight, endHeight, ratio) {
        var easedRatio = (1 - Math.cos(Math.PI * ratio)) / 2;
        return startHeight + ((endHeight - startHeight) * easedRatio);
    }

    function tideTimeToMinutes(timeValue) {
        if (timeValue == null) {
            return null;
        }

        var numericTime = timeValue.toNumber();
        return ((numericTime / 100) * 60) + (numericTime % 100);
    }

    function tideHeightToMeters(heightValue) {
        if (heightValue == null) {
            return null;
        }

        return heightValue.toFloat();
    }

    function formatGraphHeight(heightValue) {
        return Lang.format("$1$m", [heightValue.format("%.1f")]);
    }

    function getCurrentMinuteOfDay() {
        var dateInfo = Gregorian.info(Time.now(), Time.FORMAT_SHORT);
        return (dateInfo.hour * 60) + dateInfo.min;
    }

    function timeToX(minute, left, right) {
        return left + (((right - left) * minute) / 1440);
    }

    function windowMinuteToX(minute, startMinute, endMinute, left, right) {
        return left + (((right - left) * (minute - startMinute)) / (endMinute - startMinute));
    }

    function normalizeMinute(minute) {
        while (minute < 0) {
            minute += 1440;
        }
        while (minute >= 1440) {
            minute -= 1440;
        }

        return minute;
    }

    function heightToY(tideHeight, minHeight, maxHeight, top, bottom) {
        if (maxHeight == minHeight) {
            return (top + bottom) / 2;
        }

        var ratio = (tideHeight - minHeight) / (maxHeight - minHeight);
        return bottom - ((bottom - top) * ratio).toNumber();
    }
}


