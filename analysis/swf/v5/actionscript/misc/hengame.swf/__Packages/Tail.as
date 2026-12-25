class Tail extends MovieClip
{
   var owner;
   function Tail()
   {
      super();
   }
   function init(_owner, _speed)
   {
      this.owner = _owner;
      gs.TweenMax.to(this,_speed,{_alpha:0,onComplete:this.onTweenComplete,onCompleteParams:new Array(this)});
   }
   function onTweenComplete(_obj)
   {
      _obj.owner.removeTail(_obj);
   }
}
