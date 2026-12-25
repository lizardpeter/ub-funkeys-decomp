function startFishing(Void)
{
   this._parent.startFishing();
   var _loc2_ = 0;
   while(_loc2_ < this.fish_array.length)
   {
      this.fish_array[_loc2_].root = this;
      this.fish_array[_loc2_].timeout = 100 * (_loc2_ + 1);
      this.fish_array[_loc2_].fishID = String(190 + _loc2_);
      setTimeout(this,"startMoving",1000 * (_loc2_ + 1),fish_array[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.game_mc.area_btn.enabled = true;
   if(this.game_mc.area_btn._xmouse > 0 && this.game_mc.area_btn._xmouse < 441 && this.game_mc.area_btn._ymouse > 0 && this.game_mc.area_btn._ymouse < 261)
   {
      this.initHook();
      this.game_mc.hookline_mc._visible = true;
   }
   this.game_mc.area_btn.onRollOver = function()
   {
      this._parent._parent.initHook();
      this._parent.hookline_mc._visible = true;
   };
   this.game_mc.area_btn.onRollOut = function()
   {
      root_mc.cursor_mc.setActive(true);
      root_mc.cursor_mc.setCursor("passive");
   };
   this.game_mc.area_btn.onPress = function()
   {
      crd = {x:this._parent._xmouse,y:this._parent._ymouse};
      this._parent.cross_mc._x = crd.x;
      this._parent.cross_mc._y = crd.y + 8;
      this._parent.cross_mc.gotoAndPlay("play");
      this._parent.localToGlobal(crd);
      this._parent._parent.checkHit(crd);
   };
}
function initHook(Void)
{
   root_mc.cursor_mc.setActive(false);
   Mouse.hide();
   this.game_mc.hookline_mc.onMouseMove = function()
   {
      this._parent._parent.moveHookLine();
   };
}
function moveHookLine(Void)
{
   var _loc3_ = this.game_mc.hookline_mc._xmouse;
   var _loc2_ = this.game_mc.hookline_mc._ymouse;
   _loc3_ = _loc3_ >= 45 ? _loc3_ : 45;
   _loc3_ = _loc3_ <= 490 ? _loc3_ : 490;
   _loc2_ = _loc2_ >= 109 ? _loc2_ : 109;
   _loc2_ = _loc2_ <= 370 ? _loc2_ : 370;
   this.game_mc.hookline_mc.hook_mc._x = this.game_mc.hookline_mc.line_mc._x = _loc3_;
   this.game_mc.hookline_mc.hook_mc._y = this.game_mc.hookline_mc.line_mc._y = _loc2_;
   this.game_mc.hookline_mc.line_mc._rotation = 90 + Math.atan2(4 - _loc2_,262 - _loc3_) * 180 / 3.141592653589793;
}
function checkHit(__crd)
{
   var _loc3_ = 0;
   var _loc2_;
   var _loc4_;
   while(_loc3_ < this.fish_array.length)
   {
      _loc2_ = {x:__crd.x,y:__crd.y};
      this.fish_array[_loc3_].fish_mc.ha_mc.globalToLocal(_loc2_);
      _loc4_ = Math.sqrt(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y);
      if(_loc4_ < 6)
      {
         this.game_mc.hookline_mc.hook_mc._visible = false;
         this.fish_array[_loc3_].stop();
         this.stopFishing(this.fish_array[_loc3_]);
         break;
      }
      _loc3_ = _loc3_ + 1;
   }
}
function stopFishing(__fish)
{
   this.game_mc.area_btn.enabled = false;
   this.game_mc.area_btn.onPress = null;
   this.game_mc.area_btn.onRollOver = null;
   this.game_mc.area_btn.onRollOut = null;
   this.game_mc.hookline_mc.onMouseMove = null;
   root_mc.cursor_mc.setActive(true);
   root_mc.cursor_mc.setCursor("passive");
   this.fishingcatch_sfx.playSound(1);
   this._parent.pole_mc.setFish(this._parent.pole_mc.getFish() - 1);
   var _loc3_ = ["a","b","c","d","e","f","g"];
   var _loc2_ = __fish.fishID + _loc3_[Math.floor(Math.random() * _loc3_.length)];
   prize = root_mc.DataMng.getItemData(_loc2_);
   if(prize != null)
   {
      this._parent.zone_mc.awardItem(_loc2_);
   }
   setTimeout(this,"gotoAndStop",2000,"result");
}
function startMoving(__mc)
{
   if(__mc == null)
   {
      return undefined;
   }
   var _loc3_ = Math.floor(Math.random() * cp_array.length);
   var _loc4_ = 1 - Math.floor(Math.random() * 3);
   var _loc1_ = _loc3_ - 12 + _loc4_;
   _loc1_ = _loc1_ >= 0 ? _loc1_ : 24 + _loc1_;
   _loc1_ = _loc1_ <= 23 ? _loc1_ : _loc1_ - 24;
   __mc._x = cp_array[_loc3_].x;
   __mc._y = cp_array[_loc3_].y;
   __mc.targetX = cp_array[_loc1_].x;
   __mc.targetY = cp_array[_loc1_].y;
   __mc._rotation = cp_array[_loc3_].a != null ? cp_array[_loc3_].a + 180 : cp_array[_loc1_].a;
   __mc.gotoAndPlay("swim");
}
function stopMoving(__mc)
{
   if(__mc == null)
   {
      return undefined;
   }
   setTimeout(this,"startMoving",500 + __mc.timeout,__mc);
}
var root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
var zone_mc = this._parent._parent;
this.game_mc.area_btn.useHandCursor = false;
this.game_mc.area_btn.enabled = false;
var fish_array = new Array(this.game_mc.fish1_mc,this.game_mc.fish2_mc,this.game_mc.fish3_mc);
var cp_array = new Array();
var center = {x:284,y:170,a:null};
var rx = 350;
var ry = 250;
var angle = 0;
var da = 15;
var rad = 57.29577951308232;
var r_ang = 0;
var index = 0;
var prize = new Object();
var i = 0;
while(i < 24)
{
   r_ang = angle / rad;
   cp_array.push({x:Math.round(center.x + rx * Math.cos(r_ang)),y:Math.round(center.y + ry * Math.sin(r_ang)),a:angle});
   angle += da;
   i++;
}
stop();
