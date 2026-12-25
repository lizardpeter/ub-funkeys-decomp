onClipEvent(enterFrame){
   if(this._name == "mcSkeet")
   {
      return undefined;
   }
   if(_global.mySkeetShoot.PlayGame)
   {
      if(left)
      {
         _X = _X + Math.cos(Math.Pi / 180 * angle) * speed;
         _Y = _Y + Math.sin(Math.Pi / 180 * angle) * speed2;
      }
      if(right)
      {
         _X = _X - Math.cos(Math.Pi / 180 * angle) * speed;
         _Y = _Y + Math.sin(Math.Pi / 180 * angle) * speed2;
      }
      if(center)
      {
         _X = _X - Math.cos(Math.Pi / 180 * angle) * speed;
         _Y = _Y + Math.sin(Math.Pi / 180 * angle) * speed2;
      }
      if(_xscale > 5)
      {
         _xscale = _xscale - 0.75;
         _yscale = _yscale - 0.75;
      }
      else
      {
         _global.mySkeetShoot.Plates -= 1;
         _global.mySkeetShoot.removeMe(this._name);
      }
      if(speed > 8)
      {
         speed -= 0.3;
         speed2 -= 0.4;
      }
   }
   if(_global.mySkeetShoot.Plates == 0)
   {
      _visible = false;
   }
   if(_global.mySkeetShoot._currentframe == 9)
   {
      _visible = false;
   }
}
