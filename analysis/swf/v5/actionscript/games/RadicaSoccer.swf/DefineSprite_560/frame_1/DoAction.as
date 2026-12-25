function inc()
{
   ball._width = ball._height += incr;
}
function dec()
{
   ball._width = ball._height -= incr;
}
stop();
var incr = 4;
backGround.goal._visible = true;
ball._visible = false;
backGround.cas._visible = true;
