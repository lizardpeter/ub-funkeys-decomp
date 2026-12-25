function startFishing(Void)
{
   this._parent.startFishing();
   var _loc2_ = 0;
   while(_loc2_ < this.fish_array.length)
   {
      this.fish_array[_loc2_].root = this;
      this.fish_array[_loc2_].timeout = 100 * (_loc2_ + 1);
      setTimeout(this,"startMoving",1000 * (_loc2_ + 1),fish_array[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.game_mc.area_btn.enabled = true;
   if(this.game_mc.area_btn._xmouse > 0 && this.game_mc.area_btn._xmouse < 441 && this.game_mc.area_btn._ymouse > 0 && this.game_mc.area_btn._ymouse < 261)
   {
      this.initNet();
      this.game_mc.net_mc._visible = true;
   }
   this.game_mc.area_btn.onRollOver = function()
   {
      this._parent._parent.initNet();
      this._parent.net_mc._visible = true;
   };
   this.game_mc.area_btn.onRollOut = function()
   {
      root_mc.cursor_mc.setActive(true);
      root_mc.cursor_mc.setCursor("passive");
   };
   this.game_mc.area_btn.onPress = function()
   {
      crd = {x:this._parent._xmouse,y:this._parent._ymouse};
      this._parent.net_mc._x = crd.x;
      this._parent.net_mc._y = crd.y;
      this._parent.net_mc.gotoAndPlay(2);
      this._parent.localToGlobal(crd);
      this._parent._parent.checkHit(crd);
   };
}
function initNet(Void)
{
   root_mc.cursor_mc.setActive(false);
   Mouse.hide();
   this.game_mc.net_mc.onMouseMove = function()
   {
      this._parent._parent.moveNet();
   };
}
function moveNet(Void)
{
   var _loc3_ = this.game_mc._xmouse;
   var _loc2_ = this.game_mc._ymouse;
   _loc3_ = _loc3_ >= 75 ? _loc3_ : 75;
   _loc3_ = _loc3_ <= 500 ? _loc3_ : 500;
   _loc2_ = _loc2_ >= 57 ? _loc2_ : 57;
   _loc2_ = _loc2_ <= 300 ? _loc2_ : 300;
   this.game_mc.net_mc._x = _loc3_;
   this.game_mc.net_mc._y = _loc2_;
}
function checkHit(__crd)
{
   this.blurp_sfx.playSound(1);
   var _loc3_ = 0;
   var _loc2_;
   var _loc4_;
   while(_loc3_ < this.fish_array.length)
   {
      _loc2_ = {x:__crd.x,y:__crd.y};
      this.fish_array[_loc3_]._mc.ha_mc.globalToLocal(_loc2_);
      _loc4_ = Math.round(Math.sqrt(_loc2_.x * _loc2_.x + _loc2_.y * _loc2_.y));
      if(_loc4_ < 10)
      {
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
   this.game_mc.net_mc.onMouseMove = null;
   root_mc.cursor_mc.setActive(true);
   root_mc.cursor_mc.setCursor("passive");
   this.fishingcatch_sfx.playSound(1);
   this._parent.pole_mc.setFish(this._parent.pole_mc.getFish() - 1);
   var _loc2_ = ["400","401","402","403","404"];
   var _loc3_ = ["a","b","c","d","e","f","g"];
   prizeId = _loc2_[Math.floor(Math.random() * _loc2_.length)] + _loc3_[Math.floor(Math.random() * _loc3_.length)];
   prize = root_mc.DataMng.getItemData(prizeId);
   CLogger.trace("prize= " + prizeId + "  " + prize);
   if(prize != null)
   {
      this._parent.zone_mc.awardItem(prizeId);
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
this.blurp_sfx.init("creepy_blurp");
this.zone_mc.addSFXSound(this.blurp_sfx);
var fish_array = new Array(this.game_mc.fish1_mc,this.game_mc.fish2_mc);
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
var prizeId;
var i = 0;
while(i < 24)
{
   r_ang = angle / rad;
   cp_array.push({x:Math.round(center.x + rx * Math.cos(r_ang)),y:Math.round(center.y + ry * Math.sin(r_ang)),a:angle});
   angle += da;
   i++;
}
startFishing();
stop();
