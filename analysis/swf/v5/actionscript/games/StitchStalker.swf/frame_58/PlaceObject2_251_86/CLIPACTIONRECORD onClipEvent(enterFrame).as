onClipEvent(enterFrame){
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
         return undefined;
      }
      x = speed;
      y = speed;
      _X = _X + x;
      _Y = _Y + y;
      _parent.showLegend(_X,_Y);
      _parent.checkBounds(obj);
      if(Key.isDown(37))
      {
         _X = _X - newSpeed;
         this.gotoAndStop(1);
         _parent.ImDown = true;
      }
      if(Key.isDown(39))
      {
         _X = _X + newSpeed;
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
         _Y = _Y - newSpeed;
         this.gotoAndStop(2);
         _parent.ImDown = true;
      }
      if(Key.isDown(40))
      {
         _Y = _Y + newSpeed;
         _parent.ImDown = true;
         this.gotoAndStop(4);
      }
   }
}
