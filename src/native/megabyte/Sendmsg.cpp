// See Sendmsg.h.
#include "Sendmsg.h"
#include "Calcid.h"
#include <cstdio>

// First half of 0040477C: two groups of eight digits. The second half looks for the game's window (class and title from
// Config.ini) and sends it the text, its closing zero included, with WM_COPYDATA
std::string HubText(int message)
{
	char id[9];

	switch (message) {
	case NO_HUB:
		return "0000000000000000";
	case READ_ERROR:
		return "FFFFFFFFFFFFFFFF";
	case BAD_FIGURE:
		return "FFFFFFF0FFFFFFFF";
	case EMPTY_HUB:
		return "FFFFFFF000000000";
	default:
		snprintf(id, sizeof id, "%08X", FigureId);
		return std::string("FFFFFFF0") + id;
	}
}
