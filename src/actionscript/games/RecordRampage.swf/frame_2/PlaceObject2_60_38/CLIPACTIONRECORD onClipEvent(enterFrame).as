if(this._name == "mcSkeet")
{
   return;
}
if(_root.PlayGame)
{
   if(left)
   {
      _x += Math.cos(Math.Pi / 180 * angle) * speed;
      _y += Math.sin(Math.Pi / 180 * angle) * speed2;
   }
   if(right)
   {
      _x -= Math.cos(Math.Pi / 180 * angle) * speed;
      _y += Math.sin(Math.Pi / 180 * angle) * speed2;
   }
   if(center)
   {
      _x -= Math.cos(Math.Pi / 180 * angle) * speed;
      _y += Math.sin(Math.Pi / 180 * angle) * speed2;
   }
   if(_xscale > 5)
   {
      _xscale -= 0.75;
      _yscale -= 0.75;
   }
   else
   {
      _root.Plates -= 1;
      _root.removeMe(this._name);
   }
   if(speed > 8)
   {
      speed -= 0.3;
      speed2 -= 0.4;
   }
}
if(_root.Plates == 0)
{
   _visible = false;
}
if(_root._currentframe == 9)
{
   _visible = false;
}
