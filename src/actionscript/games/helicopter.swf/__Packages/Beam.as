class Beam extends MovieClip
{
   static var COUNT = 0;
   function Beam() /*: 7 */
   {
      super();
      Beam.COUNT++;
      gs.TweenLite.to(this, 1, {_x: -_root.mcBg._x + _root.helicopter._x - 500 * (1 + Math.random()) * _root.helicopter._xscale / 100, onComplete: this.__MOTION_FINISHED, onCompleteParams: [this]});
   }
   function onEnterFrame()
   {
      for(var _loc2_ = 0; _loc2_ < Const.ARR_ENEMIES.length; _loc2_++)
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
      }
   }
   function __MOTION_FINISHED(targets)
   {
      Beam.COUNT--;
      targets.removeMovieClip();
   }
   function removeBeam()
   {
      this.removeMovieClip();
   }
}
