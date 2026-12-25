function gamePause(flag)
{
   var _loc1_ = _root;
   trace("gameflag");
   if(flag == true)
   {
      trace("Paused");
      if(_loc1_.holdEnd)
      {
         _loc1_.mcPause.play();
         _loc1_.PlayGame = false;
         ImPaused = true;
         _loc1_.ParentPaused = true;
      }
      _parent.mcSight._visible = false;
      Mouse.show();
      Pause();
   }
   else
   {
      trace("unPaused");
      ImPaused = false;
      _parent.mcSight._visible = true;
      Mouse.hide();
      startDrag(mcSight, 1, 25, 25, 725, 450);
      _loc1_.mcPause.play();
      _loc1_.PlayGame = true;
      _loc1_.ParentPaused = false;
      trace("_root.PlayGame" + _loc1_.PlayGame);
      trace(holdingOnAMSG);
   }
}
ImPaused = false;
globalSound = new Sound(this);
globalSound.attachSound();
fscommand("showmenu", "false");
stop();
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
MovieClip.prototype.tabEnabled = false;
Button.prototype.tabEnabled = false;
textField.prototype.tabEnabled = false;
