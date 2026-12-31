# Sixteen small indicators, one for each question

Paste one into MetaEditor as a new Custom Indicator, press F7, drag it onto a chart. Every one builds with 0 errors and 0 warnings. The pictures are gold, one hour.

## Write your first custom indicator

One buffer, one line. OnCalculate gets the prices, fills the buffer and returns how many candles it has seen, so the next call only does what is new.

[`custom-indicator-with-one-line.mq5`](custom-indicator-with-one-line.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/custom-indicator-with-one-line)

![Write your first custom indicator](custom-indicator-with-one-line.webp)

## Make a line change its color

Use DRAW_COLOR_LINE with two buffers: one for the value, one for the number of the color. The list of colors stands in indicator_color1.

[`line-that-changes-color.mq5`](line-that-changes-color.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/line-that-changes-color)

![Make a line change its color](line-that-changes-color.webp)

## Draw buy and sell arrows

Two buffers of the type DRAW_ARROW, one below the candle and one above it. Empty places get EMPTY_VALUE, so nothing is drawn there.

[`draw-arrows-on-the-chart.mq5`](draw-arrows-on-the-chart.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/draw-arrows-on-the-chart)

![Draw buy and sell arrows](draw-arrows-on-the-chart.webp)

## Draw a histogram in two colors

A window of its own, DRAW_COLOR_HISTOGRAM and a second buffer with the number of the color. Here each column shows how far a candle went.

[`histogram-in-two-colors.mq5`](histogram-in-two-colors.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/histogram-in-two-colors)

![Draw a histogram in two colors](histogram-in-two-colors.webp)

## Fill the space between two lines

DRAW_FILLING takes two buffers and two colors. MetaTrader changes the color by itself when the lines cross.

[`fill-between-two-lines.mq5`](fill-between-two-lines.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/fill-between-two-lines)

![Fill the space between two lines](fill-between-two-lines.webp)

## Color single candles by a rule

DRAW_COLOR_CANDLES needs four buffers for the prices and one for the color. Candles outside of the rule get EMPTY_VALUE and keep their own color.

[`color-candles-by-a-rule.mq5`](color-candles-by-a-rule.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/color-candles-by-a-rule)

![Color single candles by a rule](color-candles-by-a-rule.webp)

## Put levels into a window of its own

indicator_separate_window opens the window, indicator_minimum and indicator_maximum hold its height, and each indicator_level draws one dotted line.

[`levels-in-a-separate-window.mq5`](levels-in-a-separate-window.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/levels-in-a-separate-window)

![Put levels into a window of its own](levels-in-a-separate-window.webp)

## Show a higher timeframe on a lower chart

Ask for the average on H4, find for each candle of your chart the H4 candle it lies in, and copy that value. The line comes in steps, and that is right.

[`higher-timeframe-line-on-the-chart.mq5`](higher-timeframe-line-on-the-chart.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/higher-timeframe-line-on-the-chart)

![Show a higher timeframe on a lower chart](higher-timeframe-line-on-the-chart.webp)

## Leave a gap in a line

Give the buffer EMPTY_VALUE where nothing should be drawn. The line stops there and begins again behind it.

[`gap-in-a-line.mq5`](gap-in-a-line.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/gap-in-a-line)

![Leave a gap in a line](gap-in-a-line.webp)

## Draw a horizontal line

Create an OBJ_HLINE once, move it with ObjectSetDouble, and remove everything of yours in OnDeinit. Here: the high and the low of yesterday.

[`horizontal-line-with-a-name.mq5`](horizontal-line-with-a-name.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/horizontal-line-with-a-name)

![Draw a horizontal line](horizontal-line-with-a-name.webp)

## Draw a trend line by code

Find the two points, create an OBJ_TREND with their times and prices, and let OBJPROP_RAY_RIGHT carry it on into the future.

[`trend-line-between-two-lows.mq5`](trend-line-between-two-lows.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/trend-line-between-two-lows)

![Draw a trend line by code](trend-line-between-two-lows.webp)

## Draw a box around a trading session

One OBJ_RECTANGLE for each day, from the first hour to the last and from the highest high to the lowest low. OBJPROP_FILL fills it, OBJPROP_BACK puts it behind the candles.

[`boxes-for-a-session.mq5`](boxes-for-a-session.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/boxes-for-a-session)

![Draw a box around a trading session](boxes-for-a-session.webp)

## Write text into a corner of the chart

An OBJ_LABEL does not move with the prices. Choose the corner, then give the distance in pixels. Here: spread, and what the day has done so far.

[`text-in-the-corner.mq5`](text-in-the-corner.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/text-in-the-corner)

![Write text into a corner of the chart](text-in-the-corner.webp)

## Count down to the next candle

A timer that rings every second, and TimeTradeServer for the clock. The end of the candle is its start plus PeriodSeconds.

[`countdown-to-the-next-candle.mq5`](countdown-to-the-next-candle.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/countdown-to-the-next-candle)

![Count down to the next candle](countdown-to-the-next-candle.webp)

## Put a button on the chart

Create an OBJ_BUTTON and listen in OnChartEvent for CHARTEVENT_OBJECT_CLICK with its name. OBJPROP_STATE tells whether it is pressed.

[`button-on-the-chart.mq5`](button-on-the-chart.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/button-on-the-chart)

![Put a button on the chart](button-on-the-chart.webp)

## Write text beside a candle

OBJ_TEXT hangs on a time and a price and moves with the chart. The anchor says which side of the text sits on that point.

[`write-text-beside-a-candle.mq5`](write-text-beside-a-candle.mq5) · [the usual mistake](https://joshautomated.com/mql5-code/write-text-beside-a-candle)

![Write text beside a candle](write-text-beside-a-candle.webp)

MIT, like the rest of this repository. MetaTrader is a trademark of MetaQuotes.
