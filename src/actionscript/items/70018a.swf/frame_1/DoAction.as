function init()
{
   _mc.stop();
}
function putIt(Void) /*: 5 0 */
{
   _mc.gotoAndStop(2);
   item = this._parent;
   owner = item.owner;
   var _loc2_ = owner.getItemUnique(item.id);
   if(_loc2_.length > 0)
   {
      owner.lightOn({color_num: "0x000000", on_bln: false});
   }
   arrangeBugs(_loc2_);
   moveBug();
}
function dragIt(_phantom)
{
   gs.TweenMax.killTweensOf(item, false);
   this._visible = false;
   _mc.gotoAndStop(1);
   _phantom._mc.gotoAndStop(1);
}
function stopDragIt()
{
   this._visible = true;
   _mc.gotoAndStop(2);
   moveBug();
}
function removeIt(Void) /*: 4 0 */
{
   var _loc1_ = owner.getItemUnique(item.id);
   if(_loc1_.length <= 1)
   {
      owner.lightOn({color_num: "0x000000", on_bln: true});
   }
}
function arrangeBugs(_bugs)
{
   var _loc1_ = owner["0x000000"];
   if(_loc1_ != null)
   {
      _loc3_ = _loc1_.getDepth();
      _loc2_ = _loc3_ + _bugs.length + 1000;
      item.swapDepths(_loc2_);
   }
}
function moveBug() /*: 7 */
{
   var _loc1_ = 6 + random(4);
   gs.TweenMax.to(item, _loc1_, {_x: getRndCoordsX(), _y: getRndCoordsY(), bezierThrough: [{_x: getRndCoordsX(), _y: getRndCoordsY()}], ease: gs.easing.Cubic.easeInOut, onComplete: tweenCompleted});
}
function getRndCoordsY()
{
   var _loc1_ = 80 + random(400);
   return _loc1_;
}
function getRndCoordsX()
{
   var _loc1_ = 80 + random(640);
   return _loc1_;
}
function tweenCompleted()
{
   framesBeforeNewMove = 50 + random(150);
   item.onEnterFrame = mx.utils.Delegate.create(this, waitForNewMove);
}
function waitForNewMove()
{
   framesBeforeNewMove--;
   if(framesBeforeNewMove <= 0)
   {
      moveBug();
      delete item.onEnterFrame;
   }
}
stop();
var rid = "70018a";
var item;
var owner;
var framesBeforeNewMove;
init();
