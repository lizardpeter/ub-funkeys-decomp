function init()
{
   this.attachMovie("soundfx_mc", "throw_sfx", this.getNextHighestDepth());
   this.throw_sfx.init("stones_throw");
   zone_mc.addSFXSound(throw_sfx);
   this._btn.addHint(this.zone_mc.message_cl.getMsgById("dis_skipstone_over"));
}
function clickOnIt() /*: 6 */
{
   var _loc3_ = {x: this.mcStonesHeap._x - 30, y: this.mcStonesHeap._y - 20};
   this.localToGlobal(_loc3_);
   var _loc2_ = this.zone_mc.grid_mc.getNodeAtCrd(_loc3_);
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startDistraction();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_skipstone_click"));
      this.bitty_mc.walkToNode(_loc2_);
   }
}
function startDistraction() /*: 4 */
{
   if(bStoneGrabbed || nLandStage != 0 || nStones <= 0)
   {
      return;
   }
   this.bitty_mc.addAction({name: "rotateTo", arg: "right_down"});
   _btn.enabled = false;
   this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_skipstone_held"));
   nStones--;
   this.attachMovie("mcStone", "mcStone", 20);
   mcStonesHeap.gotoAndStop(nMaxStones - nStones + 1);
   bStoneGrabbed = true;
   Mouse.addListener(listener);
   this.onEnterFrame = processGrabbing;
}
function stopDistraction()
{
   mcStone.removeMovieClip();
   _btn.enabled = nStones > 0;
}
function processGrabbing()
{
   mcStone._x = this._xmouse;
   mcStone._y = this._ymouse;
   arrX.push(this._xmouse);
   arrY.push(this._ymouse);
   if(arrX.length > 7)
   {
      arrX.shift();
   }
   if(arrY.length > 7)
   {
      arrY.shift();
   }
}
function throwStone()
{
   var _loc2_ = arrX[arrX.length - 1] - arrX[0];
   var _loc1_ = arrY[arrY.length - 1] - arrY[0];
   var _loc3_ = Math.sqrt(_loc2_ * _loc2_ + _loc1_ * _loc1_);
   if(_loc3_ < 10)
   {
      nLandStage = 0;
      bStoneGrabbed = false;
      nStones++;
      stopDistraction();
      mcStonesHeap.gotoAndStop(nMaxStones - nStones + 1);
   }
   if(nStones <= 0)
   {
      _btn.addHint("");
      _btn.enabled = false;
   }
   nMaxLandStage = Math.floor(_loc3_ / 15);
   if(nMaxLandStage > 7)
   {
      nMaxLandStage = 7;
   }
   rot = Math.atan2(_loc1_, _loc2_);
   mcStone._x = mcStonesHeap._x + 15;
   mcStone._y = mcStonesHeap._y + 15;
   if(rot > 0 && rot < 1.5707963267948966 || rot <= 0 && rot > -1.5707963267948966)
   {
      mcStone._xscale *= -1;
      mcStone._rotation = (rot - 0.8726646259971648) * 57.29577951308232;
   }
   else
   {
      mcStone._rotation = (rot - 2.2689280275926285) * 57.29577951308232;
   }
   mcStone.play();
   if(mcStone._xscale > 0)
   {
      mcStone.mcInsStone.mcRotableCore._rotation = -mcStone._rotation;
   }
   else
   {
      mcStone.mcInsStone.mcRotableCore._rotation = mcStone._rotation;
   }
   nLandStage = 0;
   bStoneGrabbed = false;
}
function removeRipple()
{
   nRipples--;
}
function processLanding() /*: 12 */
{
   nLandStage++;
   var _loc2_ = new Object({x: mcStone.mcInsStone._x, y: mcStone.mcInsStone._y});
   mcStone.localToGlobal(_loc2_);
   var _loc3_ = new Object({x: _loc2_.x, y: _loc2_.y});
   this.globalToLocal(_loc2_);
   if(mcWaterArea.hitTest(_loc3_.x, _loc3_.y, true))
   {
      nRipples++;
      this.attachMovie("mcRipple", "mcRipple" + nRipples, 100 + nRipples, {_x: _loc2_.x, _y: _loc2_.y});
      if(nLandStage >= nMaxLandStage)
      {
         nLandStage = 0;
         stopDistraction();
      }
   }
   else if(nLandStage >= 2 || nLandStage == 1 && random(2) == 1)
   {
      mcStone.stop();
      nLyingStones++;
      _loc5_ = _loc2_.x + 3 * Math.cos(rot);
      _loc4_ = _loc2_.y + 3 * Math.sin(rot);
      this.attachMovie("mcLyingStone", "mcLyingStone" + nLyingStones, nLyingStones, {_x: _loc5_, _y: _loc4_, _xscale: 70, _yscale: 70});
      nLandStage = 0;
      stopDistraction();
   }
}
var zone_mc = this._parent._parent;
var grid_mc = zone_mc.grid_mc;
var user = zone_mc.user_cls;
var bitty_mc = zone_mc.bitty_mc;
var nMaxStones = 15;
var nStones = nMaxStones;
var nMaxLandStage = 0;
var nLandStage = 0;
var nLyingStones = 0;
var nRipples = 0;
var rot = 0;
var bBittyIsHere = false;
var bStoneGrabbed = false;
var listener = new Object();
var arrX = new Array();
var arrY = new Array();
setTimeout(this, "init", 10000);
listener.onMouseUp = function()
{
   if(bStoneGrabbed)
   {
      throwStone();
      delete onEnterFrame;
   }
};
