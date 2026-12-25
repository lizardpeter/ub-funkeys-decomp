class PoolGameClasses.CGameManager
{
   var _bHelp;
   var _bMouseShow;
   var _bSound;
   var _nTimeoutId;
   var _oApp;
   var oOpponent;
   var oPlayer0;
   var oPlayer1;
   function CGameManager(oApp)
   {
      this._oApp = oApp;
      this.init();
   }
   function init()
   {
      this.oPlayer0 = this._oApp.getRoot().player0_mc;
      this.oPlayer1 = this._oApp.getRoot().player1_mc;
      this._bSound = true;
      this._bMouseShow = true;
   }
   function initPlayers(sName0, sName1)
   {
      if(this._oApp.getRoot().cGamePlugin.getMyUserName() != sName0)
      {
         this.oOpponent.name = sName0;
      }
      else
      {
         this.oOpponent.name = sName1;
      }
      this.cutFunkeyName(this._oApp.getRoot().player0_mc.txtName,sName0);
      this.cutFunkeyName(this._oApp.getRoot().player1_mc.txtName,sName1);
      this._oApp.getRoot().player0_mc.tfBalls.text = this._oApp.getRoot().player1_mc.tfBalls.text = "7";
      this._oApp.getRoot().player0_mc.name = sName0;
      this._oApp.getRoot().player1_mc.name = sName1;
      if(this._oApp.getRoot().player0_mc.name == this._oApp.getRoot()._sUserName)
      {
         this._oApp.getRoot().oPlayer = this._oApp.getRoot().player0_mc;
         this._oApp.getRoot().oPartner = this._oApp.getRoot().player1_mc;
      }
      else if(this._oApp.getRoot().player1_mc.name == this._oApp.getRoot()._sOpName)
      {
         this._oApp.getRoot().oPartner = this._oApp.getRoot().player0_mc;
         this._oApp.getRoot().oPlayer = this._oApp.getRoot().player1_mc;
      }
      this.GuiElements();
   }
   function cutFunkeyName(_textField, _funkeyName)
   {
      _textField.text = _funkeyName;
      var _loc4_;
      var _loc3_;
      var _loc2_;
      if(_textField.textWidth > _textField._width - 10)
      {
         _textField.text += "...";
         _loc4_ = _textField.textWidth;
         _loc3_ = _textField._width - 10;
         _loc2_ = _loc4_;
         while(_loc2_ >= _loc3_)
         {
            if(_textField.textWidth <= _textField._width - 10)
            {
               break;
            }
            _textField.text = _textField.text.substring(_textField.text.length - 4,0) + "...";
            _loc2_ = _loc2_ - 1;
         }
      }
   }
   function GuiElements(Void)
   {
      this._oApp.getRoot().bottomTable.swapDepths(UtilsClasses.CDepthManager.nBottomTableDepth);
      this._oApp.getRoot().onBottomTable.swapDepths(UtilsClasses.CDepthManager.nCoverButtonTableDepth);
      this._oApp.getRoot().ENGLISH.swapDepths(UtilsClasses.CDepthManager.nENGLISHDepth);
      this._oApp.getRoot().tableTop.swapDepths(UtilsClasses.CDepthManager.nTopTableDepth);
      this._oApp.getRoot().player0_mc.swapDepths(UtilsClasses.CDepthManager.nPlayers0Depth);
      this._oApp.getRoot().player1_mc.swapDepths(UtilsClasses.CDepthManager.nPlayers1Depth);
      this._oApp.getRoot().SoundBtn.swapDepths(UtilsClasses.CDepthManager.nSoundBtnDepth);
      this._oApp.getRoot().HelpBtn.swapDepths(UtilsClasses.CDepthManager.nHelpBtnDepth);
      this._oApp.getRoot().HelpBtn.inHelpBtn.onRelease = UtilsClasses.DelegateX.create(this,this.HelpBtnClicked,true);
      this._oApp.getRoot().HelpBtn.inHelpBtn.onRollOver = UtilsClasses.DelegateX.create(this,this.HelpBtnOver);
      this._oApp.getRoot().waitingForOpponent.swapDepths(UtilsClasses.CDepthManager.nWaitingForOpponentDepth);
      this._oApp.getRoot().splashScreen.swapDepths(UtilsClasses.CDepthManager.nSplashScreenDepth);
      CLogger.trace("POOL :: HelpBtn " + this._oApp.getRoot().HelpBtn.getDepth());
   }
   function MouseView(bShow)
   {
      if(bShow)
      {
         Mouse.show();
      }
      if(!this._bMouseShow && !bShow && !this._bHelp)
      {
         Mouse.hide();
      }
   }
   function SoundBtnClicked()
   {
      if(this._bSound)
      {
         this._oApp.getRoot().globalSnd.setVolume(0);
         this._bSound = false;
         this._oApp.getRoot().SoundBtn.gotoAndStop("off");
      }
      else
      {
         this._oApp.getRoot().globalSnd.setVolume(100);
         this._bSound = true;
         this._oApp.getRoot().SoundBtn.gotoAndStop("on");
      }
   }
   function HelpBtnClicked(bOpen)
   {
      if(this._oApp.getRoot().sGameMode == "single")
      {
         this._bHelp = true;
      }
      this._oApp.getRoot()._parent.showHelp();
   }
   function HelpBtnOver()
   {
      this._oApp.getRoot().sndRollOver.start();
   }
   function getOpponentName(Void)
   {
      this._oApp._oLogger.writeToLog("DEBUG:: getOpponentName " + this.oOpponent.name);
      return this.oOpponent.name;
   }
   function setStepRight(nUserId)
   {
      trace("setStepRight::" + nUserId);
      this._oApp.getRoot().SetStepRight(nUserId);
   }
   function clearUpAfterStep()
   {
   }
   function sendMyStepToOpponent(packet)
   {
      this._oApp.getRoot().cGamePlugin.sendToServer(packet);
   }
   function startGame(_timePerShot)
   {
      CLogger.trace("POOL DEBUG:: ___________startGame ");
      this._oApp.getRoot().waitingForOpponent.removeMovieClip();
      this._oApp.getRoot().splashScreen.removeMovieClip();
      this._oApp.getRoot().table.mcHeadLine._visible = true;
      this._oApp.getRoot().StartGame(_timePerShot);
   }
   function lockGame(bLock)
   {
   }
   function GameOver(reason, isShowPlAg)
   {
      this._oApp.getRoot().radicaReason = reason;
      this._oApp.getRoot().radicaPlayAgain = isShowPlAg;
      var _loc2_ = "";
      if(reason == 1)
      {
         _loc2_ = "You win!";
      }
      if(reason == 0)
      {
         _loc2_ = "You lose!";
      }
      if(reason == 2)
      {
         _loc2_ = "Draw";
      }
      if(reason == 3)
      {
         _loc2_ = "You win!\nYour opponent has resigned";
      }
      if(reason == 4)
      {
         _loc2_ = "Game Over!\nYour opponent has exited.";
      }
      if(reason == 6)
      {
         _loc2_ = "You win\nYour opponent\'s time is over";
      }
      if(reason == 8)
      {
         _loc2_ = "You lose!\nYour time is over";
      }
      if(reason == 7)
      {
         _loc2_ = "ERROR";
      }
      this.lockGame(true);
      var _loc5_ = 30000;
      this._oApp.getRoot().mes.removeMovieClip();
      this._oApp.getRoot().endgame = true;
      this._oApp.getRoot().ENGLISH.Helper.Point_Eng.gotoAndStop(1);
      this._oApp.getRoot().vector.cue.onPress = null;
      this._oApp.getRoot().vector.cue.onRelease = null;
      this._oApp.getRoot().vector.cue.onReleaseOutside = null;
      this._oApp.getRoot()._b[1].onPress = null;
      this._oApp.getRoot()._b[1].onRelease = null;
      this._oApp.getRoot()._b[1].onReleaseOutside = null;
      this._oApp.getRoot().vector.removeMovieClip();
      this._oApp.getRoot().CueIsDown = false;
      this._oApp.getRoot().CueBallIsDown = false;
      this._oApp.getRoot().DissconnectScreen.removeMovieClip();
      this._oApp.getRoot().ReconnectScreen.removeMovieClip();
      this._oApp.getRoot().oPlayer.mcAvatar.gotoAndStop(1);
      this._oApp.getRoot().oPartner.mcAvatar.gotoAndStop(1);
      if(!this._oApp.getRoot().cueballplace)
      {
         this._oApp.getRoot()._b[1]._visible = false;
         this._oApp.getRoot()._s[1]._visible = false;
         this._oApp.getRoot().forcueball.removeMovieClip();
      }
      this._oApp.getRoot().gotoAndStop("gameEndFrame");
      var _loc4_ = this._oApp.getRoot().attachMovie("GameOverScreen","GameOverScreen",UtilsClasses.CDepthManager.nGameOverScreenDepth);
   }
   function preRollUpdate(xmlPacket)
   {
      trace("preRollUpdate::" + xmlPacket);
      var _loc5_ = xmlPacket.attributes.wx;
      var _loc4_ = xmlPacket.attributes.wy;
      var _loc3_ = xmlPacket.attributes.a;
      var _loc7_ = xmlPacket.attributes.f;
      var _loc6_ = xmlPacket.attributes.cx;
      this._oApp.getRoot().VisualCueRotation(_loc3_,_loc5_,_loc4_,_loc7_,_loc6_);
   }
   function clearMovieClips(Void)
   {
   }
   function animationComplete(nScratch, nPocket0, nPocket1, bRightpocket)
   {
      var _loc3_ = new Object();
      _loc3_.action = "AnimComplete";
      _loc3_.scratch = nScratch;
      _loc3_.pocket0 = nPocket0;
      _loc3_.pocket1 = nPocket1;
      _loc3_.rightpocket = bRightpocket;
      _loc3_.ballMatrix = "";
      var _loc2_ = 1;
      while(_loc2_ <= this._oApp.getRoot().NUMBERBALLS)
      {
         _loc3_.ballMatrix += this._oApp.getRoot()._b[_loc2_].vid + "," + this._oApp.getRoot()._b[_loc2_].SaveX + "," + this._oApp.getRoot()._b[_loc2_].SaveY + "," + _loc2_ + "," + Number(this._oApp.getRoot()._b[_loc2_].isPocketed) + ":";
         _loc2_ = _loc2_ + 1;
      }
      this._oApp.getRoot().cGamePlugin.sendToServer(_loc3_);
   }
   function playersChooseTheBall(nPl0Ball, nPl1Ball)
   {
      var _loc2_ = "<ba bid=\"" + this._oApp.getRoot().cGamePlugin.getTableId() + "\" u=\"" + this._oApp.getRoot().cGamePlugin.getMyUserId() + "\" p=\"" + nPl0Ball + "\">";
      CLogger.trace("POOL :: sSend " + _loc2_);
      CLogger.trace("POOL :: _oApp.getRoot().cGamePlugin.sendToServer " + this._oApp.getRoot().cGamePlugin.sendToServer);
      this._oApp.getRoot().cGamePlugin.sendToServer(_loc2_);
   }
   function PlayAgain(mcGameOverScreen)
   {
      _global.clearTimeout(this._nTimeoutId);
      mcGameOverScreen.btnPlayAgain._visible = false;
      mcGameOverScreen.btnToLobby._x -= 60;
      mcGameOverScreen.tfReason.text = "Please wait for your opponent response for replay game.";
      mcGameOverScreen.tfReason._y = 300 - mcGameOverScreen.tfReason.textHeight / 2;
      this._oApp.getRoot().cGamePlugin.sendToServer("<pa bid=\"" + this._oApp.getRoot().cGamePlugin.getTableId() + "\">");
   }
}
