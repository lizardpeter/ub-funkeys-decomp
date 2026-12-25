function hitWorm(__worm)
{
   __worm.isHit = true;
   this.hit_sfx.playSound(1);
   if(this.hintMes != null)
   {
      _root.toolBar_mc.showMessage(this.hintMes);
   }
   if(this.zone_mc != null)
   {
      this.zone_mc.changeMoney(1);
   }
   this.hitCnt++;
}
function showWorm(__t)
{
   clearInterval(this.showWormInt);
   var _loc2_ = Math.floor(Math.random() * 3) + 1;
   this.whakamole_mc["worm" + _loc2_ + "_mc"].gotoAndPlay("show");
   this.whakamole_mc["bubbles" + _loc2_ + "_mc"].gotoAndPlay("start");
   this.out_sfx.playSound(1);
   this.showWormInt = setInterval(this, "showWorm", __t * 1000, __t - 0.05);
}
function startGame() /*: 7 */
{
   this.whakamole_mc._btn._visible = false;
   this.whakamole_mc.area_btn.enabled = true;
   _root.cursor_mc.setCursor("mallet");
   this.whakamole_mc.area_btn.onRollOver = function()
   {
      _root.cursor_mc.setCursor("mallet");
   };
   this.whakamole_mc.area_btn.onRollOut = function()
   {
      _root.cursor_mc.setCursor("passive");
   };
   this.whakamole_mc.area_btn.onPress = function() /*: 7 */
   {
      crd = {x: this._parent._parent._xmouse + _root.cursor_mc.container_mc.mallet_mc.mallet_mc._x, y: this._parent._parent._ymouse + _root.cursor_mc.container_mc.mallet_mc.mallet_mc._y};
      this._parent._parent.localToGlobal(crd);
      _root.cursor_mc.container_mc.mallet_mc.gotoAndPlay(2);
      if(this._parent.worm1_mc.hit_mc.hitTest(crd.x, crd.y, true) == true)
      {
         this._parent._parent.hitWorm(this._parent.worm1_mc);
         return;
      }
      else if(this._parent.worm2_mc.hit_mc.hitTest(crd.x, crd.y, true) == true)
      {
         this._parent._parent.hitWorm(this._parent.worm2_mc);
         return;
      }
      else if(this._parent.worm3_mc.hit_mc.hitTest(crd.x, crd.y, true) == true)
      {
         this._parent._parent.hitWorm(this._parent.worm3_mc);
         return;
      }
      if(this._parent._parent.zone_mc != null)
      {
         this._parent._parent.zone_mc.bitty_mc.addAction({name: "rotateTo", arg: "right_up"});
      }
   };
   this.hitCnt = 0;
   this.stopGameInt = setTimeout(this, "stopGame", 22000);
   setTimeout(this, "showWorm", 2000, 2);
}
function stopGame()
{
   clearInterval(this.showWormInt);
   this.whakamole_mc._btn._visible = true;
   this.whakamole_mc.area_btn.enabled = false;
   this.whakamole_mc.area_btn.onPress = null;
   this.whakamole_mc.area_btn.onRollOver = null;
   this.whakamole_mc.area_btn.onRollOut = null;
}
var hitCnt = 0;
this.whakamole_mc.area_btn.useHandCursor = false;
this.whakamole_mc.area_btn.enabled = false;
if(this.hit_sfx == null)
{
   this.attachMovie("soundfx_mc", "hit_sfx", this.getNextHighestDepth());
   this.hit_sfx.init("wam_hit");
}
if(this.in_sfx == null)
{
   this.attachMovie("soundfx_mc", "in_sfx", this.getNextHighestDepth());
   this.in_sfx.init("wam_in");
}
if(this.out_sfx == null)
{
   this.attachMovie("soundfx_mc", "out_sfx", this.getNextHighestDepth());
   this.out_sfx.init("wam_out");
}
