if(_parent._parent == undefined)
{
   _parent.gotoAndStop(55);
}
if(_parent.blnGameOn and _parent.bln_play)
{
   _parent.stopRunning();
   if(_parent.outOfRoad(this))
   {
      _parent.moveToRoad();
      return;
   }
   x = speed;
   y = speed;
   _x += x;
   _y += y;
   _parent.showLegend(_x, _y);
   _parent.checkBounds(obj);
   if(Key.isDown(37))
   {
      _x -= newSpeed;
      this.gotoAndStop(1);
      _parent.ImDown = true;
   }
   if(Key.isDown(39))
   {
      _x += newSpeed;
      this.gotoAndStop(3);
      _parent.ImDown = true;
   }
   if(Key.isDown(32))
   {
      if(!powerUsing)
      {
         _parent.usePowerUp();
         powerUsing = true;
      }
   }
   if(Key.isDown(38))
   {
      _y -= newSpeed;
      this.gotoAndStop(2);
      _parent.ImDown = true;
   }
   if(Key.isDown(40))
   {
      _y += newSpeed;
      _parent.ImDown = true;
      this.gotoAndStop(4);
   }
}
