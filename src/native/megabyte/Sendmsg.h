// Tells the game what is on the hub. The unit name is original, the function and constant names are ours.
#pragma once
#include <string>

enum Message {
	NO_HUB = 1,         // no hub found
	READ_ERROR = 2,     // the hub does not answer
	BAD_FIGURE = 3,     // Calcid: UNREADABLE
	FIGURE = 4,         // Calcid: the number of a figure
	EMPTY_HUB = 5,      // Calcid: NO_FIGURE
	QUIT = 6            // this program is closing: ask the game to close too (WM_QUIT), without a text
};

const unsigned COPY_DATA_ID = 0x0E321AB2;  // dwData of the WM_COPYDATA message; UBFunkeys.exe checks it (004C6544)

std::string HubText(int message);
