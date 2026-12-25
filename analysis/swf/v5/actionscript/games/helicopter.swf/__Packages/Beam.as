class Beam extends MovieClip
{
   static var COUNT = 0;
   function Beam()
   {
      super();
      COUNT++;
      gs.TweenLite.to(this,1,{_x:- _root.mcBg._x + _root.helicopter._x - 500 * (1 + Math.random()) * _root.helicopter._xscale / 100,onComplete:this.__MOTION_FINISHED,onCompleteParams:[this]});
   }
   function onEnterFrame()
   {
      var _loc2_ = 0;
      while(_loc2_ < Const.ARR_ENEMIES.length)
      {
         if(Const.ARR_ENEMIES[_loc2_].hitTest(this) && Const.ARR_ENEMIES[_loc2_]._currentframe < 29)
         {
            Const.ARR_ENEMIES[_loc2_].life--;
            Const.ARR_ENEMIES[_loc2_].increaseHue();
            if(Const.ARR_ENEMIES[_loc2_].life <= 0)
            {
               Const.ARR_ENEMIES[_loc2_].tryToDead();
            }
            this.removeBeam();
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function __MOTION_FINISHED(targets)
   {
      COUNT--;
      targets.removeMovieClip();
   }
   function removeBeam()
   {
      this.removeMovieClip();
   }
}
