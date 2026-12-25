class Blaster extends MovieClip
{
   var enemy;
   var targets;
   var ind = 0;
   var abbleToTween = true;
   var _X_ = 5;
   function Blaster()
   {
      super();
      this._X_ = this._X_;
      this.tweenToHelicoper(this);
   }
   function onEnterFrame()
   {
      if(!Const.GAME_START)
      {
         return undefined;
      }
      if(Const.isDistanceSmaller(this._x + this._parent._x,_root.helicopter._x,40) && Const.isDistanceSmaller(this._y,_root.helicopter._y,40))
      {
         _root.helicopter.attachMovie("damage","damage" + Const.getRand(0,10),Const.getRand(0,10),{_y:_root.helicopter._y - this._y - 50,_x:this._x + this._parent._x - _root.helicopter._x - 20});
         _root.helicopter.takingDamage();
      }
   }
   function tweenToHelicoper(target)
   {
      var _loc3_ = this.enemy;
      var _loc4_ = _root.helicopter._x - _root.mcBg._x;
      var _loc5_ = _root.helicopter._y;
      var _loc7_ = this.targets._x;
      var _loc6_ = this.targets._y;
      if(this.targets._y == undefined)
      {
         return undefined;
      }
      var _loc8_ = Math.floor(Math.atan2(_loc5_ - _loc6_,- _loc4_ + _loc7_) / 3.141592653589793 * 180);
      target._rotation = 90 - _loc8_;
      var _loc13_ = (Math.abs(durationX) + Math.abs(durationY)) / 50;
      var _loc9_ = (finishX - (_loc3_._x - mcBg._x)) / (finishY - _loc3_._y);
      gs.TweenLite.to(this,1,{_x:_loc4_,_y:_loc5_,overwrite:false,ease:mx.transitions.easing.Back.easeOut,onComplete:this.__MOTION_FINISHED,onCompleteParams:[this],onUpdateParams:[this]});
      Snd.blaster1.start();
   }
   function __MOTION_FINISHED(targets)
   {
      Const.ARR_BLASTERS.splice(Const.mcInArray(targets,Const.ARR_BLASTERS));
      targets.removeMovieClip();
   }
}
