function init()
{
   bFull = Math.random() * 5 <= 3;
   if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) && bFull)
   {
      _btn.enabled = true;
      this.gotoAndStop("full");
      this._btn.addHint(this.zone_mc.message_cl.getMsgById("dis_goldpot_over"));
   }
   else
   {
      _btn.enabled = false;
      this.gotoAndStop("empty");
   }
}
function clickOnIt() /*: 10 */
{
   var _loc3_ = {x: 0, y: 260};
   this.localToGlobal(_loc3_);
   var _loc2_ = this.zone_mc.grid_mc.getNodeAtCrd(_loc3_);
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startDistraction();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "startDistraction", arg: null});
   }
}
function startDistraction()
{
   if(!bFull)
   {
      return;
   }
   _btn.enabled = false;
   this.bitty_mc.rotate("right_up");
   this.gotoAndStop("empty");
   this.zone_mc.changeMoney(10, "coins");
}
function stopDistraction()
{
   _btn.enabled = true;
   bFull = false;
}
function playIt()
{
   if(bFull && _currentframe == 1)
   {
      this.pot_mc.play();
   }
}
function stopIt()
{
   if(bFull && _currentframe == 1)
   {
      this.pot_mc.gotoAndStop(1);
   }
}
stop();
var root_mc = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var bFull = true;
setTimeout(this, "init", 10000);
