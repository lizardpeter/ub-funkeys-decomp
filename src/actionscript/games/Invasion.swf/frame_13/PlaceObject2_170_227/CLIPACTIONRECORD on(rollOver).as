if(_parent.pausedPlay)
{
}
else
{
   _parent.targetCursor.swapDepths(12045);
   _parent.targetCursor._alpha = 100;
   Mouse.hide();
   startDrag(_parent.targetCursor, 1, 0, 0, 800, 600);
}
