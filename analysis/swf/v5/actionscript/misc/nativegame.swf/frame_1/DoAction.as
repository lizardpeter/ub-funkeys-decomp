function fightStart(Void)
{
   this.nStartT = getTimer();
   this.bStart = true;
   this.nClicks = 0;
   this.nCoins = 0;
   this.onEnterFrame = function()
   {
      var _loc2_ = getTimer() - this.nStartT;
      if(_loc2_ > this.nTotalT)
      {
         this.fightOver(false);
      }
   };
   this.game_mc._btn.onPress = mx.utils.Delegate.create(this,onClick);
   this.rotateSpear();
}
function rotateSpear(Void)
{
   _global.clearTimeout(this.nRotateInt);
   if(!this.bStart)
   {
      return undefined;
   }
   this.game_mc._btn.enabled = true;
   this.game_mc.spear_mc.play();
}
function onClick(Void)
{
   this.nClicks = this.nClicks + 1;
   Selection.setFocus("msg_txt");
   this.game_mc.spear_mc.stop();
   this.game_mc._btn.enabled = false;
   this._parent._mcRoot.cursor_mc.setCursor("passive");
   this._parent._mcPopupMng.playClickSFX();
   var _loc3_ = this.game_mc.spear_mc._currentframe;
   CLogger.trace("CNativePopUp::onClick: " + _loc3_);
   if(_loc3_ == 1 || _loc3_ == 2 || _loc3_ == 8)
   {
      this.fightOver(true);
      return undefined;
   }
   if(_loc3_ == 3 || _loc3_ == 7)
   {
      this.nCoins = this.nCoins + 1;
   }
   else
   {
      this.nCoins = this.nCoins - 1;
   }
   this.game_mc.light_mc._rotation = (1 - _loc3_) * 45;
   this.game_mc.light_mc.gotoAndPlay(2);
   if(this.nClicks >= this.MAX_CLICKS)
   {
      this.fightOver(false);
   }
   else
   {
      this.nRotateInt = _global.setTimeout(this,"rotateSpear",400);
   }
}
function fightOver(__won)
{
   CLogger.trace("CNativePopUp::fightOver: " + getTimer() + " result=" + __won);
   this.onEnterFrame = null;
   _global.clearTimeout(this.nRotateInt);
   this.game_mc._btn.onPress = null;
   this.game_mc.spear_mc.stop();
   if(__won == true)
   {
      this.game_mc.hint_mc.sMsg = this._parent._MsgMng.getMsgById("native_2");
      this.nCoins = 1;
      this.wonOrDraw();
   }
   else
   {
      this.nCoins -= this.MAX_CLICKS - this.nClicks;
      CLogger.trace("CNativePopUp::fightOver: nCoins " + nCoins);
      if(this.nCoins < 0)
      {
         this.game_mc.hint_mc.sMsg = this._parent._MsgMng.getMsgById("native_3");
         this._parent.zone_mc.fightIsOver(20,this);
         this._parent.zone_mc.user_cls.addHenchmanStats("native",false);
         loseCoins(- this.nCoins);
      }
      else
      {
         this.game_mc.hint_mc.sMsg = this._parent._MsgMng.getMsgById("native_4");
         this.nCoins = 0;
         this.wonOrDraw();
      }
   }
   this.game_mc.hint_mc.gotoAndPlay(2);
}
function wonOrDraw(Void)
{
   if(this.nCoins > 0)
   {
      this._parent.zone_mc.popupMng_mc.openPopup("coconut",this._parent._MsgMng.getMsgById("native_popup"),5);
      this._parent.zone_mc.changeMoney(this.nCoins,"coconuts");
   }
   this._parent.zone_mc.henchmanFreesBitty(this.nCoins);
   this._parent.zone_mc.user_cls.addHenchmanStats("native",true);
   _global.setTimeout(this._parent._mcPopupMng,"closePopup",3000,this._parent._mcPopup);
}
function loseCoins(__coins)
{
   CLogger.trace("CNativePopUp::loseCoins: " + __coins);
   this.nCoins = __coins;
   if(this._parent.zone_mc != null)
   {
      this._parent.zone_mc.henchman_mc.steal_sfx.playSound(1000);
   }
   this.game_mc.coins_mc.coins1_mc.play();
   this.game_mc.coins_mc.coins2_mc.play();
   this.game_mc.coins_mc.counting1_mc.num = this.nCoins;
   this.game_mc.coins_mc.counting1_mc.gotoAndPlay(1);
   if(this.nCoins > 1)
   {
      this.game_mc.coins_mc.counting2_mc.num = this.nCoins - 1;
      _global.setTimeout(this.game_mc.coins_mc.counting2_mc,"gotoAndPlay",350,1);
   }
   if(this.nCoins > 2)
   {
      this.game_mc.coins_mc.counting3_mc.num = this.nCoins - 2;
      _global.setTimeout(this.game_mc.coins_mc.counting3_mc,"gotoAndPlay",700,1);
   }
}
function stopCoins(Void)
{
   CLogger.trace("CNativePopUp::stopCoins: " + this.bStart + "  " + this._parent._mcPopupMng + "  " + this._parent._mcPopup);
   if(this.bStart == false)
   {
      return undefined;
   }
   this.bStart = false;
   this.game_mc.coins_mc.coins1_mc.gotoAndStop(1);
   this.game_mc.coins_mc.coins2_mc.gotoAndStop(1);
   this._parent.zone_mc.henchman_mc.steal_sfx.stopSound();
   this._parent.zone_mc.changeMoney(-1 * this.nCoins);
   this._parent.zone_mc.henchmanFreesBitty(this.nCoins);
   _global.setTimeout(this._parent._mcPopupMng,"closePopup",3000,this._parent._mcPopup);
}
var nTotalT = 15000;
var nStartT = 0;
var bStart = false;
var nClicks = 0;
var nCoins = 0;
var nRotateInt;
var MAX_CLICKS = 3;
