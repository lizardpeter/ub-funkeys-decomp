class TCApplication
{
   var BDFigure;
   var PlayAreaHeight;
   var PlayAreaWidth;
   var SO;
   var Xf;
   var Yf;
   var _cblnPause;
   var _mcLoader;
   var _mcLoaderSoundManager;
   var _parent;
   var aMovingArray;
   var bGameOver;
   var blnGameOn;
   var isPractice;
   var isShowHelp;
   var mcHelp;
   var nFHeight;
   var nFWidth;
   var nGameDifficulty;
   var nLevel;
   var nLevelCount;
   var nLevelTime;
   var nScore;
   var rDC;
   var rLevel;
   var rSoundManager;
   var rTimer;
   var rWorkArea;
   var saveData;
   function TCApplication(__root)
   {
      this.mcHelp = __root._smcHelp;
      this.rDC = __root;
      this._cblnPause = false;
      this.init();
   }
   function init(Void)
   {
      _root._parent.gameStart(true);
      var _loc3_ = new Object();
      _loc3_.onKeyUp = utils.delegate.DelegateX.create(this,this.myOnKeyDown);
      Key.addListener(_loc3_);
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
      this.saveData = this.getFromDisk();
      this.isShowHelp = this.saveData.bShowHelp;
      if(this.saveData.bMusic == "0")
      {
         this.rSoundManager.turnOnOffMusic(false);
      }
      else
      {
         this.rSoundManager.turnOnOffMusic(true);
      }
      if(this.saveData.bSound == "0")
      {
         this.rSoundManager.turnOnOffSound(false);
      }
      else
      {
         this.rSoundManager.turnOnOffSound(true);
      }
      this.rDC.MC_Twinkle.swapDepths(50000);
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
      this.nLevel = this.nLevel + 1;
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
      if(this.saveData.bShowHelp == "0" || this.saveData.bShowHelp == undefined)
      {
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
      this.rDC.btnHelp.btn.onRelease = utils.delegate.DelegateX.create(this,this.showHelp);
      this.rDC.btnHelp.btn.onRollOver = utils.delegate.DelegateX.create(this.rSoundManager,this.rSoundManager.playRollOverSnd);
      this.rDC.btnTemp.onRelease = utils.delegate.DelegateX.create(this,this.typeParts);
   }
   function getFromDisk(Void)
   {
      var _loc2_ = new Object();
      this.SO = SharedObject.getLocal("tangram");
      _loc2_.bSound = this.SO.data.bSound;
      _loc2_.bMusic = this.SO.data.bMusic;
      _loc2_.bShowHelp = this.SO.data.bShowHelp;
      return _loc2_;
   }
   function saveSoundStateOnUserDisk(bsound)
   {
      this.SO = SharedObject.getLocal("tangram");
      this.SO.data.bSound = bsound;
      this.SO.flush();
   }
   function saveMusicStateOnUserDisk(bmusic)
   {
      this.SO = SharedObject.getLocal("tangram");
      this.SO.data.bMusic = bmusic;
      this.SO.flush();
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
      }
      else
      {
         this.rSoundManager.loseSnd.start();
         _root._parent.gameOver(this.nScore);
      }
      this.setScore(this.nScore);
      Mouse.show();
      this.rDC.mcCursor.stopDrag();
      this.rDC.mcCursor._x = -100;
      this.rDC.mcCursor.gotoAndStop("standard");
      this.blnGameOn = false;
      this.clearAll();
      this.rDC.attachMovie("mcGameOverScreen","mcGameOverScreen",100000);
      this.rDC.mcGameOverScreen.tfScore.text = this.nScore;
      this.rDC.mcGameOverScreen.btnReplay.onRelease = utils.delegate.DelegateX.create(this.rDC.mcGameOverScreen,this.rDC.mcGameOverScreen.play);
      this.rDC.mcGameOverScreen.btnReplay.onRollOver = utils.delegate.DelegateX.create(this.rSoundManager,this.rSoundManager.playRollOverSnd);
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
      this.nLevel = this.nLevel + 1;
      this.nLevelCount = this.nLevelCount + 1;
      this.nLevelTime = this.rWorkArea.totalTime - this.nLevelCount * 10;
      trace("nLevelTime " + this.nLevelTime);
      this.BDFigure.dispose();
      this.rTimer.clearTimer();
      Mouse.show();
      this.rDC.mcCursor.stopDrag();
      this.rDC.mcCursor._x = -100;
      this.rDC.mcCursor.gotoAndStop("standard");
   }
   function showLevelCompleteScreen(Void)
   {
      trace("showLevelCompleteScreen");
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
   function newLevel(Void)
   {
      trace("newLevel" + this.nLevel);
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
   function showHelp()
   {
      _root._parent.showHelp();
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
