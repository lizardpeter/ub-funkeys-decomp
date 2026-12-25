// Works out which figure is on the hub. The unit name is original, the function and variable names are ours.
#pragma once
#include <cstdint>

const uint32_t NO_FIGURE = 0xFFF0;   // the hub is there, with nothing on it
const uint32_t UNREADABLE = 0xFFFF;  // something is on it, but the measurements fit no figure

extern uint32_t FigureId;      // 004A72F4: a number up to 999, or one of the two above
extern uint32_t LastFigureId;  // 0049F020: only ever set to UNREADABLE

void InitBands();
int ReadFigure(const uint8_t *report);
