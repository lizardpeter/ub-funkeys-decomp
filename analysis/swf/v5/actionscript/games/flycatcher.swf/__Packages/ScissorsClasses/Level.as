class ScissorsClasses.Level
{
   var Listener;
   var _tranMtrx;
   var aAnswerLetters;
   var aEnemies;
   var aLevel;
   var aPuzzle;
   var arrEnemyTimeout;
   var arrNumEnemies;
   var arrNumEnemiesSpeedsMax;
   var arrNumEnemiesSpeedsMin;
   var arrPercent;
   var awards;
   var blnLevelLoaded;
   var blnPuzzleLoaded;
   var currentSelectedLetter;
   var imageBG;
   var imageCover;
   var nBoardH;
   var nBoardW;
   var nEnemyTimeout;
   var nGridSize;
   var nLevel;
   var nPercent;
   var oBoardCreator;
   var pXml;
   var rApp;
   var sAnswer;
   var sImageBg;
   var sXml;
   var tranMtrx;
   function Level(_app)
   {
      this.rApp = _app;
   }
   function init(Void)
   {
      this.aLevel = new Array();
      this.aPuzzle = new Array();
      this.aEnemies = new Array();
      this.tranMtrx = new flash.geom.Matrix();
      this.tranMtrx.translate(this.rApp.X0,this.rApp.Y0);
      this._tranMtrx = new flash.geom.Matrix();
      this._tranMtrx.translate(-1 * this.rApp.X0,-1 * this.rApp.Y0);
      this.nBoardH = 71;
      this.nBoardW = 101;
      this.nGridSize = 7;
      this.rApp.nAllGrid = this.nBoardW * this.nBoardH - (2 * this.nBoardW + 2 * this.nBoardH - 4);
      this.nEnemyTimeout = 10;
      this.arrPercent = [70,75,80,85,90,95,100,100,100,100];
      this.awards = [50,75,100,125,150,175,200,225,250,300];
      this.arrNumEnemies = [2,2,3,4,4,5,5,6,6,6];
      this.arrNumEnemiesSpeedsMin = [3,5,8,10,14,16,17,20,21,15];
      this.arrNumEnemiesSpeedsMax = [7,10,14,20,25,26,27,28,30,30];
      this.arrEnemyTimeout = [10,5,3,3,3,3,3,3,3,3];
      this.rApp.allLoaded();
   }
   function LoadXml(levelPathXml, puzzlePathXml)
   {
      this.blnLevelLoaded = false;
      this.blnPuzzleLoaded = false;
      this.sXml = new XML();
      this.sXml.ignoreWhite = true;
      this.sXml.onLoad = UtilsClasses.DelegateX.create(this,this.ParseLevelXml);
      this.sXml.load(levelPathXml);
      this.pXml = new XML();
      this.pXml.ignoreWhite = true;
      this.pXml.onLoad = UtilsClasses.DelegateX.create(this,this.ParsePuzzleXml);
      this.pXml.load(puzzlePathXml);
   }
   function ParseLevelXml(success)
   {
      var _loc3_;
      var _loc4_;
      var _loc2_;
      if(success)
      {
         _loc3_ = this.sXml.firstChild;
         _loc4_ = Number(_loc3_.childNodes.length);
         this.nBoardH = Number(_loc3_.attributes.height);
         this.nBoardW = Number(_loc3_.attributes.width);
         if(this.nBoardH % 2 != 1)
         {
            this.nBoardH -= 1;
         }
         if(this.nBoardW % 2 != 1)
         {
            this.nBoardW -= 1;
         }
         this.nGridSize = Number(_loc3_.attributes.gridsize);
         this.rApp.nAllGrid = this.nBoardW * this.nBoardH - (2 * this.nBoardW + 2 * this.nBoardH - 4);
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            this.aLevel[_loc2_] = _loc3_.childNodes[_loc2_];
            _loc2_ = _loc2_ + 1;
         }
         this.blnLevelLoaded = true;
         if(this.blnLevelLoaded && this.blnPuzzleLoaded)
         {
            this.rApp.allLoaded();
         }
      }
   }
   function ParsePuzzleXml(success)
   {
      var _loc3_;
      var _loc4_;
      var _loc2_;
      if(success)
      {
         _loc3_ = this.pXml.firstChild;
         _loc4_ = Number(_loc3_.childNodes.length);
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            this.aPuzzle[_loc2_] = _loc3_.childNodes[_loc2_];
            _loc2_ = _loc2_ + 1;
         }
         this.blnPuzzleLoaded = true;
         if(this.blnLevelLoaded && this.blnPuzzleLoaded)
         {
            this.rApp.allLoaded();
         }
      }
   }
   function ParseLevel(_nLevel)
   {
      this.nPercent = this.arrPercent[_nLevel];
      this.nEnemyTimeout = this.arrEnemyTimeout[_nLevel];
      this.sImageBg = "Images/web.jpg";
      var _loc2_ = 0;
      while(_loc2_ < this.aLevel[_nLevel].childNodes.length)
      {
         if(this.aLevel[_nLevel].childNodes[_loc2_].nodeName != "enemy" || this.aLevel[_nLevel].childNodes[_loc2_].nodeName == null)
         {
            return undefined;
         }
         this.aEnemies[_loc2_] = {};
         this.aEnemies[_loc2_].type = 0;
         this.aEnemies[_loc2_].num = this.arrNumEnemies[_nLevel];
         _loc2_ = _loc2_ + 1;
      }
   }
   function getLevel(Void)
   {
      return this.nLevel;
   }
   function setLevel(num)
   {
      this.nLevel = num;
   }
   function createLevel(Void)
   {
      var _loc2_ = this.nLevel;
      if(_loc2_ > 0)
      {
         this.oBoardCreator.ClearAllBeforeNewRound();
      }
      this.nLevel = _loc2_;
      this.ParseLevel(_loc2_);
      this.LoadImages(this.sImageBg);
      this.Listener = new Object();
      this.Listener.onKeyDown = UtilsClasses.DelegateX.create(this,this.OnKeyDown);
      Key.addListener(this.Listener);
      this.FillOrangeLine();
      if(!this.rApp.bPause)
      {
         this.rApp.oTimer.startTimer(0);
      }
   }
   function FillOrangeLine(Void)
   {
      this.rApp.root.orange._visible = true;
      var _loc2_ = this.rApp.nLives;
      while(_loc2_ <= 3)
      {
         this.rApp.root.orange["life" + _loc2_]._visible = false;
         _loc2_ = _loc2_ + 1;
      }
      this.rApp.root.orange.scoreTF.text = this.rApp.nScore;
      this.rApp.root.orange.roundTF.text = this.nLevel + 1;
      this.rApp.root.orange.percentTF.text = "0/" + this.nPercent + "%";
   }
   function removeAnswerField(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.sAnswer.length)
      {
         this.rApp.root.Answer["letter" + _loc2_].removeMovieClip();
         this.rApp.root.Answer["uLetter" + _loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
   }
   function OnKeyDown()
   {
   }
   function resetAnswer()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.sAnswer.length)
      {
         if(this.rApp.root.Answer["letter" + this.aAnswerLetters[_loc2_]].isBlocked != true)
         {
            this.rApp.root.Answer["letter" + this.aAnswerLetters[_loc2_]].txt.text = "";
         }
         _loc2_ = _loc2_ + 1;
      }
      this.currentSelectedLetter = 0;
      this.rApp.root.smbAnswer._visible = false;
   }
   function LoadImages(sImageBG)
   {
      this.AfterLoad();
   }
   function AfterLoad()
   {
      this.imageCover = new flash.display.BitmapData(this.nBoardW * this.nGridSize - 2 * this.nGridSize,this.nBoardH * this.nGridSize - 2 * this.nGridSize);
      this.imageCover.draw(this.rApp.root.paper);
      this.imageBG = flash.display.BitmapData.loadBitmap("web");
   }
}
