// Runs the reconstructed units of MegaByte.exe for tests/native/test_hub.py. Input: reports of 8 bytes. Output, per report:
// what ReadFigure returned, the number it found, and the text of each message, as lines.
#include "Calcid.h"
#include "Sendmsg.h"
#include <cstdio>

int main()
{
	uint8_t report[8];

	InitBands();
	while (fread(report, 1, 8, stdin) == 8) {
		LastFigureId = 0;
		int result = ReadFigure(report);
		printf("%d %u %u", result, FigureId, LastFigureId);
		for (int message = NO_HUB; message <= EMPTY_HUB; message++)
			printf(" %s", HubText(message).c_str());
		printf("\n");
	}
}
