function initGame()
{
   rndIndex1 = Math.floor(Math.random() * 3);
   rndIndex2 = Math.floor(Math.random() * 3);
   initTextField(this.popup_mc.help_mc._mc._txt);
   this.popup_mc.help_mc._mc._txt.text = "CHOOSE CAREFULLY!";
   clickOnHelp();
   nTimeRunOut = setTimeout(this,"closeHelp",20000);
}
function timeRunOut()
{
   trace("timeRunOut: ");
   isTimeRunOut = true;
   nResult = -5;
   showGameOver();
}
function showGameOver()
{
   trace("showGameOver: " + nResult);
   clearTimeout(nTimeRunOut);
   nTimeRunOut = setTimeout(this,"clickOnClose",60000);
   var _loc2_;
   if(nResult < 0)
   {
      _loc2_ = this._parent.user_cls.getBalance();
      nResult = Math.abs(nResult) <= _loc2_ ? nResult : -1 * _loc2_;
   }
   if(nResult != 0)
   {
      this._parent.zone_mc.changeMoney(nResult,"coins");
   }
   this.popup_mc.gotoAndPlay("result");
   this._parent.popUp_cls.playPopUpSFX();
}
function clickOnClose(Void)
{
   trace("clickOnClose: ");
   clearTimeout(nTimeRunOut);
   this._parent.popUp_cls.playClickSFX();
   this._parent.gameOver(nResult);
}
function clickOnCap(__cap)
{
   trace("clickOnCap:: " + __cap);
   select_sfx.playSound(1);
   __cap.gotoAndPlay("up_selected");
   this.popup_mc.cap0_mc._btn.enabled = false;
   this.popup_mc.cap1_mc._btn.enabled = false;
   this.popup_mc.cap2_mc._btn.enabled = false;
   if(__cap == this.popup_mc["cap" + rndIndex2 + "_mc"])
   {
      win_sfx.playSound(1);
      this.popup_mc.coin_mc.play();
      nResult = 10;
      showGameOver();
   }
   else
   {
      lose_sfx.playSound(1);
      nResult = -5;
      showGameOver();
   }
}
function closeHelp(Void)
{
   this._parent.popUp_cls.playClickSFX();
   this.popup_mc.help_mc.gotoAndStop(1);
   this.popup_mc.help_mc._visible = false;
   if(!isGameStarted)
   {
      clearTimeout(nTimeRunOut);
      nTimeRunOut = setTimeout(this,"timeRunOut",60000);
      this.popup_mc.gotoAndPlay("start");
   }
}
function clickOnHelp(Void)
{
   if(this.popup_mc.help_mc._visible == false)
   {
      this._parent.popUp_cls.playClickSFX();
      this.popup_mc.help_mc.gotoAndPlay(1);
      this.popup_mc.help_mc._visible = true;
   }
}
function initTextField(msg_txt)
{
   var _loc1_ = msg_txt.getTextFormat();
   _loc1_.font = "DefFont_b";
   msg_txt.setTextFormat(_loc1_);
   msg_txt.setNewTextFormat(_loc1_);
   msg_txt.embedFonts = true;
   false;
}
if(this._parent == null)
{
   this.stop();
   this.popup_mc._visible = false;
}
var isGameStarted = false;
var isGameOver = false;
var isTimeRunOut = false;
var rndIndex1;
var rndIndex2;
var nResult = 0;
var nTimeRunOut;
