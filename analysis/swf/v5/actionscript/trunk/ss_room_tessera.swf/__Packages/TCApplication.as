class TCApplication
{
   var BDFigure;
   var PlayAreaHeight;
   var PlayAreaWidth;
   var Xf;
   var Yf;
   var _cblnPause;
   var _mcLoader;
   var _mcLoaderSoundManager;
   var _nIdInterval;
   var _parent;
   var aMovingArray;
   var bGameOver;
   var blnGameOn;
   var chatStatus;
   var isPractice;
   var isShowHelp;
   var mcHelp;
   var nFHeight;
   var nFWidth;
   var nGameDifficulty;
   var nInterval;
   var nLevel;
   var nLevelCount;
   var nLevelTime;
   var nScore;
   var rDC;
   var rLevel;
   var rSoundManager;
   var rTimer;
   var rWorkArea;
   var root;
   var saveData;
   function TCApplication(__root)
   {
      this.mcHelp = __root._smcHelp;
      this.rDC = __root;
      this._cblnPause = false;
      this.init();
   }
   function initMusic(Void)
   {
      var _loc2_ = this.rDC.attachMovie("music_mc","music_mc",2364532);
      var _loc3_ = this.root.User._DataMng.getMusicData("ssl");
      _loc2_.init(_loc3_.url);
      _loc2_.startMusic();
      _loc2_.setVolume(this.root.User.getMusicVolume());
   }
   function init(Void)
   {
      trace("::     tessera 16.12.08      ::");
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this.initMusic();
      this.rDC._parent.loaded();
      this.rDC._parent.ready();
      var _loc3_ = new Sound(this.rDC);
      this.root.toolBar_mc._visible = false;
      this.chatStatus = this.root.toolBar_mc.chatMng_mc.getStatus();
      this.root.toolBar_mc.chatMng_mc.setStatus(2);
      var _loc2_;
      if(!firstR.getInstance().fR)
      {
         _loc2_ = new Object();
         _loc2_.onKeyUp = utils.delegate.DelegateX.create(this,this.myOnKeyDown);
         Key.addListener(_loc2_);
         firstR.getInstance().fR = true;
      }
      this.aMovingArray = new Array();
      this.rLevel = new TCLevel(this);
      this.rTimer = new TCTimer(this);
      this.rWorkArea = new TCWorkArea(this);
      this.rSoundManager = new TCSoundManager(this);
      this.nLevel = random(5);
      this.nLevelCount = 0;
      this.nScore = 0;
      this.PlayAreaWidth = 500;
      this.PlayAreaHeight = 500;
      this.isShowHelp = this.saveData.bShowHelp;
      this.rSoundManager.turnOnOffMusic(true);
      this.rSoundManager.turnOnOffSound(true);
      this.rDC.btnHelp.btn.onRelease = utils.delegate.DelegateX.create(this,this._showHelp);
      this.rDC.btnHelp.btn.onRollOver = utils.delegate.DelegateX.create(this.rSoundManager,this.rSoundManager.playRollOverSnd);
      this.rDC.MC_Twinkle.swapDepths(50000);
   }
   function onExitRelease()
   {
      trace("exit release_");
      trace("_nIdInterval::" + this._nIdInterval);
      clearInterval(this._nIdInterval);
      this.rTimer.stopTimer();
      delete this.rTimer;
      Mouse.hide();
      this.root.toolBar_mc._visible = true;
      this.root.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
      this.root.screenMng_mc.closeScreen(this.rDC._parent);
   }
   function setScore(score)
   {
      this.rDC.mcBg.tfScore.text = score;
   }
   function Pause(_this)
   {
      var _loc3_ = _this.showMessage("PAUSE");
      _this.rTimer.stopTimer();
      clearInterval(_this.rLevel.idLevelInterval);
      var __this = _this;
      _loc3_.btnOk.onRelease = function()
      {
         __this.rTimer.startTimer(__this.rTimer.gettimer());
         this._parent.removeMovieClip();
      };
   }
   function showMessage(str)
   {
      var _loc2_ = this.rDC.attachMovie("message","message",10000,{_x:248.5,_y:203});
      _loc2_.tfMes.text = str;
      _loc2_.BtnBack.useHandCursor = false;
      return _loc2_;
   }
   function roundFinished()
   {
      trace("roundFinished");
      clearInterval(this.rLevel.idLevelInterval);
      this.nLevel++;
      var _loc2_ = this.showMessage("Congratulations.");
      _loc2_.btnOk.onRelease = function()
      {
         this._parent.removeMovieClip();
      };
   }
   function startNewRound(__nLevel)
   {
      trace("startNewRound" + __nLevel);
      this.bGameOver = false;
      this.rWorkArea.init();
      this.initGUI();
      this.blnGameOn = true;
      this.rWorkArea.LoadPart();
      this.rLevel.decodeLevel(__nLevel);
      this.rTimer.startTimer(0);
      this.setScore(this.nScore);
      this.customCursor();
      if(this.rDC.oParams.is_first == 1)
      {
         this._showHelp();
      }
      this.rSoundManager.backgroundmusic.start(0,999);
   }
   function initGUI()
   {
      this.rDC.mcDeepBg.swapDepths(1240);
      this.rDC.mcBg.swapDepths(12000);
      this.rDC.mcVisualFigure.swapDepths(1241);
      this.rDC.btnSound.swapDepths(12420);
      this.rDC.btnHelp.swapDepths(12430);
      this.rDC.mcLogo.swapDepths(12440);
      this.rDC.exit_mc.swapDepths(12450);
      this.rDC.exit_mc.exit_btn.onRelease = utils.delegate.DelegateX.create(this,this.onExitRelease);
      this.rDC.btnHelp.btn.onRelease = utils.delegate.DelegateX.create(this,this._showHelp);
      this.rDC.btnHelp.btn.onRollOver = utils.delegate.DelegateX.create(this.rSoundManager,this.rSoundManager.playRollOverSnd);
      this.rDC.btnTemp.onRelease = utils.delegate.DelegateX.create(this,this.typeParts);
   }
   function _showHelp()
   {
      trace("_show help");
      this.rDC.attachMovie("help_mc","mcHelpScreen",101000);
      this.rDC.mcHelpScreen.help_txt = this.rDC.oParams.data.help;
      this.rDC.mcHelpScreen._x = -130;
      this.rDC.mcHelpScreen._y = -100;
      this.rTimer.stopTimer();
      this._cblnPause = !this._cblnPause;
      this.rDC.mcHelpScreen.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.closeHelp);
   }
   function closeHelp()
   {
      this.rDC.mcHelpScreen.removeMovieClip();
      this.rTimer.startTimer(this.rTimer.gettimer());
      this._cblnPause = !this._cblnPause;
   }
   function ToBitmap(Void)
   {
      this.nFWidth = this.rDC.ContainerFigure._width;
      this.nFHeight = this.rDC.ContainerFigure._height;
      this.BDFigure = new flash.display.BitmapData(this.nFWidth,this.nFHeight,true,1355599052);
      var _loc2_ = this.rDC.createEmptyMovieClip("mc1",500);
      _loc2_._x = this.Xf;
      _loc2_._y = this.Yf;
      _loc2_.attachBitmap(this.BDFigure,100);
      this.BDFigure.draw(this.rDC.ContainerFigure);
      this.rDC.ContainerFigure._visible = false;
   }
   function gameOver(nWin)
   {
      this.bGameOver = true;
      if(nWin == 1)
      {
         this.rSoundManager.victorySnd.start();
         this.nInterval = setInterval(this,"showInvisible",50,true);
         this.rDC.mcVisualFigure._visible = false;
      }
      else
      {
         this.rSoundManager.loseSnd.start();
         this.nInterval = setInterval(this,"showInvisible",50,true);
         this.rDC.mcVisualFigure._visible = false;
      }
      this.setScore(this.nScore);
      this.rDC.mcCursor.stopDrag();
      this.rDC.mcCursor._x = -100;
      this.rDC.mcCursor.gotoAndStop("standard");
      this.blnGameOn = false;
      this.clearAll();
      var _loc2_ = this.rDC.attachMovie("mcGameOverScreen","mcGameOverScreen",100000);
      _loc2_.gnost.useHandCursor = false;
      clearInterval(this._nIdInterval);
      this._nIdInterval = setInterval(this,"onExitRelease",10000);
      this.rDC.mcGameOverScreen.mc_gameOver.mc_gameOver.score_txt = this.nScore;
      this.rSoundManager.backgroundmusic.stop("StnHng_Loop");
   }
   function clearAll()
   {
      this.rWorkArea.ContainerPart.removeMovieClip();
   }
   function ColorMc(mc, color)
   {
      var _loc1_ = new Color(mc);
      _loc1_.setRGB(color);
   }
   function nextLevel(Void)
   {
      trace("nextLevel");
      var _loc2_ = this.rWorkArea.aFigure[this.nLevel].bonus * (this.nLevelTime - this.rTimer.gettimer());
      this.nScore += this.rWorkArea.aFigure[this.nLevel].score;
      this.rDC.mcBg.bonus.nBonusValue = _loc2_;
      this.rDC.mcBg.bonus.gotoAndPlay(2);
      this.setScore(this.nScore);
      this.nScore += _loc2_;
      this.nLevel++;
      this.nLevelCount++;
      this.nLevelTime = this.rWorkArea.totalTime - this.nLevelCount * 10;
      trace("nLevelTime " + this.nLevelTime);
      this.BDFigure.dispose();
      this.rTimer.clearTimer();
      this.rDC.mcCursor.stopDrag();
      this.rDC.mcCursor._x = -100;
      this.rDC.mcCursor.gotoAndStop("standard");
   }
   function showLevelCompleteScreen(Void)
   {
      trace("showLevelCompleteScreen");
      this.nInterval = setInterval(this,"showInvisible",50,true);
      if(!this.bGameOver)
      {
         this.rSoundManager.victorySnd.start();
         this.rDC.attachMovie("mcLevelCompleteScreen","mcLevelCompleteScreen",100000);
         this.rDC.mcLevelCompleteScreen.btnContinue.onRelease = utils.delegate.DelegateX.create(this,this.newLevel);
         this.rDC.mcLevelCompleteScreen.btnContinue.onRollOver = utils.delegate.DelegateX.create(this.rSoundManager,this.rSoundManager.playRollOverSnd);
      }
   }
   function restartGame(Void)
   {
      this.bGameOver = false;
      this.rSoundManager.playClickSnd();
      this.BDFigure.dispose();
      this.rWorkArea.ContainerPart = this.rDC.createEmptyMovieClip("ContainerPart",5000);
      this.rWorkArea.createParts();
      this.rTimer.clearTimer();
      this.nScore = 0;
      this.nLevelCount = 0;
      this.setScore(this.nScore);
      this.nLevel = random(5);
      this.customCursor();
      this.newLevel();
      if(this.rDC.mcGameOverScreen != undefined)
      {
         this.rDC.mcGameOverScreen.removeMovieClip();
      }
   }
   function showInvisible(flag)
   {
      if(flag)
      {
         this.rDC.mcDeepBg.mcFunkeyHead._alpha -= 25;
         if(this.rDC.mcDeepBg.mcFunkeyHead._alpha <= 0)
         {
            this.rDC.mcDeepBg.mcFunkeyHead._alpha = 0;
            clearInterval(this.nInterval);
         }
      }
      else
      {
         this.rDC.mcDeepBg.mcFunkeyHead._alpha += 10;
         if(this.rDC.mcDeepBg.mcFunkeyHead._alpha >= 100)
         {
            this.rDC.mcDeepBg.mcFunkeyHead._alpha = 100;
            clearInterval(this.nInterval);
         }
      }
   }
   function newLevel(Void)
   {
      trace("newLevel" + this.nLevel);
      this.nInterval = setInterval(this,"showInvisible",50,false);
      this.rDC.mcLevelCompleteScreen.removeMovieClip();
      this.customCursor();
      this.setScore(this.nScore);
      this.rWorkArea.createFigures(this.nLevel);
      new mx.transitions.Tween(this.rDC.ContainerPart,"_alpha",mx.transitions.easing.None.easeNone,0,100,0.5,true);
      new mx.transitions.Tween(this.rDC.mcVisualFigure,"_alpha",mx.transitions.easing.None.easeNone,0,100,0.5,true);
      this.rTimer.startTimer(0);
   }
   function loaderSaysStartGame(mcLoader, loaderSoundManager, gameDifficulty)
   {
      trace("loaderSaysStartGame::" + gameDifficulty);
      this._mcLoader = mcLoader;
      this._mcLoaderSoundManager = loaderSoundManager;
      mcLoader.currentGameName = "SOLSTICE SHADOW";
      this.isPractice = mcLoader.practicingNow;
      this.nGameDifficulty = gameDifficulty;
      this.startNewRound();
   }
   function customCursor()
   {
      Mouse.hide();
      trace("customCursor " + this.rDC.mcCursor);
      this.rDC.mcCursor.swapDepths(300000);
      this.rDC.mcCursor.startDrag(true);
   }
   function typeParts()
   {
      var _loc2_ = 0;
      while(_loc2_ < 7)
      {
         trace("type= " + this.rDC.ContainerPart["PartTangram" + _loc2_].type);
         trace("sx=\"" + this.rDC.ContainerPart["PartTangram" + _loc2_]._x + "\"" + " sy=\"" + this.rDC.ContainerPart["PartTangram" + _loc2_]._y + "\"" + " sf=\"" + this.rDC.ContainerPart["PartTangram" + _loc2_].Partnew._currentframe + "\"" + " sr=\"" + this.rDC.ContainerPart["PartTangram" + _loc2_].mPart._rotation + "\"");
         trace("");
         _loc2_ = _loc2_ + 1;
      }
   }
   function myOnKeyDown()
   {
      if(Key.getCode() == 32)
      {
         this.rDC.mActivePart.rotateMe();
      }
   }
}
