// See Calcid.h. A figure holds four resistors, one digit each. Three make up its number, the fourth is a check digit.
#include "Calcid.h"

uint32_t FigureId;
uint32_t LastFigureId = UNREADABLE;
static uint32_t Digits[4];               // 004A72F8
static uint32_t Low[10], High[10];       // 004A730C, 004A7334

// 0040448C. The range of measured values for each digit
void InitBands()
{
	static const uint32_t low[10] = {7820, 23460, 42780, 69460, 108100, 154100, 227700, 338100, 522100, 844100};
	static const uint32_t high[10] = {19180, 37540, 60220, 91540, 136900, 190900, 277300, 406900, 642900, 1035900};

	for (int i = 0; i < 10; i++) {
		Low[i] = low[i];
		High[i] = high[i];
	}
}

// 0040455C. The hub's report: four 10-bit measurements (low bytes in 0 to 3, high bits in 4) and the zero level in 5 and 6.
// Returns 2 for an empty hub, 1 for a figure, 0 for something unreadable
int ReadFigure(const uint8_t *report)
{
	uint32_t value[4];

	value[0] = (report[4] & 3) * 256 + report[0];
	value[1] = (report[4] >> 2 & 3) * 256 + report[1];
	value[2] = (report[4] >> 4 & 3) * 256 + report[2];
	value[3] = (report[4] >> 6 & 3) * 256 + report[3];
	uint32_t zero = report[6] * 256 + report[5];
	if (zero < 10) {
		FigureId = NO_FIGURE;
		return 2;
	}
	for (uint32_t i = 0; i < 4; i++) {
		if (value[i] == 1023)
			value[i] = 0;
		else  // below the zero level this wraps around to a large number that is in no range
			value[i] = (value[i] - zero) * 100000 / (1023 - value[i]);
		uint32_t digit;
		for (digit = 0; digit < 10; digit++)
			if (value[i] >= Low[digit] && value[i] <= High[digit]) {
				Digits[i] = digit;
				break;
			}
		if (digit == 10)
			Digits[i] = 255;
	}
	if (Digits[0] == 255 || Digits[1] == 255 || Digits[2] == 255 || Digits[3] == 255 ||
			(int)(Digits[0] + Digits[1] + Digits[2]) % 10 != (int)Digits[3]) {
		FigureId = UNREADABLE;
		LastFigureId = UNREADABLE;
		return 0;
	}
	FigureId = Digits[2] * 100 + Digits[1] * 10 + Digits[0];
	return 1;
}
