if(_parent.ImPaused)
{
   _visible = false;
   stopDrag();
   Mouse.show();
}
else
{
   _visible = true;
   _x = _root._xmouse;
   _y = _root._ymouse;
}
