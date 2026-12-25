function changeRoadBlock()
{
   if(_parent.startX == x && _parent.startY == y)
   {
      this._visible = true;
   }
   else
   {
      this._visible = false;
   }
}
function getPos()
{
   with(MC_Car)
   {
      var point = new Object();
      point.x = MC_car._x;
      point.y = MC_car._y;
      localToGlobal(point);
      return point;
   }
}
