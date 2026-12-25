class Tail extends MovieClip
{
   function Tail()
   {
      super();
   }
   function init(_owner, _speed) /*: 7 6 5 */
   {
      this.owner = _owner;
      gs.TweenMax.to(this, _speed, {_alpha: 0, onComplete: this.onTweenComplete, onCompleteParams: new Array(this)});
   }
   function onTweenComplete(_obj)
   {
      _obj.owner.removeTail(_obj);
   }
}
