function getPos()
{
   with(MC_Car)
   {
      var point = new Object();
      point.x = MC_yosemiteCar._x;
      point.y = MC_yosemiteCar._y;
      localToGlobal(point);
      return point;
   }
}
