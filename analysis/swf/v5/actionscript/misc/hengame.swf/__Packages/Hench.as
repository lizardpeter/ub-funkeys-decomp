class Hench extends MovieClip
{
   var owner;
   var speed;
   var tween;
   function Hench()
   {
      super();
   }
   function init(_owner)
   {
      this.owner = _owner;
   }
   function getSpeed()
   {
      this.speed = 1 + random(4);
   }
   function startMove(_firstTime)
   {
      var _loc5_ = !_firstTime ? random(5) : 1;
      var _loc2_ = new Object();
      var _loc3_ = new Object();
      var _loc4_;
      if(_loc5_ != 0)
      {
         _loc2_ = this.owner.findEmptyPoint();
         _loc3_ = this.owner.findEmptyPoint();
         this.getSpeed();
      }
      else
      {
         _loc4_ = {x:this._x,y:this._y};
         _loc2_.x = this.owner.funk_mc._x;
         _loc2_.y = this.owner.funk_mc._y;
         _loc3_ = Utils.findPathLastPoint(_loc4_,_loc2_);
         this.speed = 3;
      }
      this.move(_loc2_,_loc3_);
   }
   function pauseMove(_state)
   {
      if(_state)
      {
         this.tween.pause();
      }
      else
      {
         this.tween.resume();
      }
   }
   function stopMove()
   {
      gs.TweenMax.killTweensOf(this,true);
      this.owner.moveToCenter(this);
      this.startMove();
   }
   function move(_point1, _point2)
   {
      this.tween = gs.TweenMax.to(this,this.speed,{_x:_point1.x,_y:_point1.y,bezier:[{_x:_point2.x,_y:_point2.y}],orientToBezier:true,ease:gs.easing.Linear.easeNone,onComplete:this.tweenCompleted,onCompleteParams:new Array(this)});
   }
   function tweenCompleted(_obj)
   {
      _obj.startMove();
   }
}
