function gamePause(flag)
{
   var _loc1_ = _global;
   if(flag == true)
   {
      if(_loc1_.mySkeetShoot.holdEnd)
      {
         _loc1_.mySkeetShoot.mcPause.play();
         _loc1_.mySkeetShoot.PlayGame = false;
         ImPaused = true;
      }
      _parent.mcSight._visible = false;
      Mouse.show();
      Pause();
   }
   else
   {
      ImPaused = false;
      _parent.mcSight._visible = true;
      Mouse.hide();
      startDrag(mcSight,1,25,25,725,450);
      _loc1_.mySkeetShoot.mcPause.play();
      _loc1_.mySkeetShoot.PlayGame = true;
   }
}
_global.mySkeetShoot = this;
ImPaused = false;
globalSound = new Sound(this);
globalSound.attachSound();
fscommand("showmenu","false");
stop();
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
MovieClip.prototype.tabEnabled = false;
Button.prototype.tabEnabled = false;
textField.prototype.tabEnabled = false;
