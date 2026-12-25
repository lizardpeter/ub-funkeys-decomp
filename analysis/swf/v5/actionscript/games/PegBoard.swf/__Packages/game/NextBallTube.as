class game.NextBallTube extends MovieClip
{
   var _aBallsInTube;
   var _cDM;
   var _mcTube;
   var bEmpty;
   var bStackEmpty;
   var _nMaxBalls = 20;
   var bReady = false;
   var bCharged = false;
   function NextBallTube()
   {
      super();
      this._cDM = game.DataManager.getInstance();
      this._mcTube._mcStack.stop();
      this._mcTube._mcNewBall.stop();
      this._mcTube._mcPrepare.gotoAndStop(1);
      this._mcTube._mcStack.gotoAndStop("down");
      this._mcTube._mcNewBall.gotoAndStop("down");
   }
   function initOnNewLevel()
   {
      var _loc3_ = new XMLNode();
      _loc3_ = this._cDM._oCurData.xNumBalls;
      var _loc4_ = Number(_loc3_.attributes.numBlue);
      var _loc5_ = Number(_loc3_.attributes.numSteel);
      var _loc6_ = Number(_loc3_.attributes.numGreen);
      var _loc8_ = Number(_loc3_.attributes.numRed);
      var _loc9_ = Number(_loc3_.attributes.numPink);
      var _loc7_ = Number(_loc3_.attributes.numSuper);
      this._aBallsInTube = new Array();
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this._aBallsInTube.push("blue");
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         this._aBallsInTube.push("steel");
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < _loc6_)
      {
         this._aBallsInTube.push("green");
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < _loc8_)
      {
         this._aBallsInTube.push("red");
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < _loc9_)
      {
         this._aBallsInTube.push("pink");
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < _loc7_)
      {
         this._aBallsInTube.push("super");
         _loc2_ = _loc2_ + 1;
      }
      this.shuffleArray();
      this.setLeftShots();
      this.renderTube();
      this.bStackEmpty = false;
      this.bCharged = false;
      this.bEmpty = false;
      this.getReady();
   }
   function newBall(color)
   {
      this._cDM.nBallsLeft++;
      this._mcTube._mcNewBall._mBall.gotoAndStop(color);
      this._mcTube._mcStack.play();
      this._mcTube._mcNewBall.play();
      this._aBallsInTube.unshift(color);
   }
   function addNewBallToStack()
   {
      this._mcTube._mcStack.gotoAndStop("down");
      this._mcTube._mcNewBall.gotoAndStop("down");
      this.renderTube();
      if(this._aBallsInTube.length != 1)
      {
         this.correctRender();
      }
      else
      {
         this.getReady();
      }
      if(!this.bCharged)
      {
         this.getReady();
      }
   }
   function correctRender()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._cDM.nBallsLeft - 1)
      {
         _loc3_ = "_ball" + _loc2_.toString();
         this._mcTube._mcStack[_loc3_]._visible = true;
         if(this._mcTube._mcStack[_loc3_] == "super")
         {
            this._mcTube._mcStack[_loc3_].play();
         }
         else
         {
            this._mcTube._mcStack[_loc3_].gotoAndStop(this._aBallsInTube[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = this._aBallsInTube.length - 1;
      while(_loc2_ < this._nMaxBalls)
      {
         _loc3_ = "_ball" + _loc2_.toString();
         this._mcTube._mcStack[_loc3_]._visible = false;
         _loc2_ = _loc2_ + 1;
      }
   }
   function renderTube()
   {
      this.setVis();
      this.setInvis();
   }
   function setVis()
   {
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this._aBallsInTube.length)
      {
         _loc2_ = "_ball" + _loc3_.toString();
         this._mcTube._mcStack[_loc2_]._visible = true;
         if(this._mcTube._mcStack[_loc2_] == "super")
         {
            this._mcTube._mcStack[_loc2_].play();
         }
         else
         {
            this._mcTube._mcStack[_loc2_].gotoAndStop(this._aBallsInTube[_loc3_]);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function setInvis()
   {
      var _loc2_ = this._aBallsInTube.length;
      var _loc3_;
      while(_loc2_ < this._nMaxBalls)
      {
         _loc3_ = "_ball" + _loc2_.toString();
         this._mcTube._mcStack[_loc3_]._visible = false;
         _loc2_ = _loc2_ + 1;
      }
   }
   function setLeftShots()
   {
      this._cDM.nBallsLeft = this._aBallsInTube.length;
   }
   function shuffleArray()
   {
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < this._aBallsInTube.length)
      {
         _loc4_ = this._aBallsInTube[_loc2_];
         _loc3_ = random(this._aBallsInTube.length);
         this._aBallsInTube[_loc2_] = this._aBallsInTube[_loc3_];
         this._aBallsInTube[_loc3_] = _loc4_;
         _loc2_ = _loc2_ + 1;
      }
   }
   function getReady()
   {
      var _loc2_ = this._aBallsInTube.length - 1;
      var _loc4_ = "_ball" + _loc2_.toString();
      if(this._aBallsInTube[_loc2_] == "super")
      {
         this._mcTube._mcPrepare._ballCharge.play();
      }
      else
      {
         this._mcTube._mcPrepare._ballCharge.gotoAndStop(this._aBallsInTube[_loc2_]);
      }
      var _loc3_ = "p" + _loc2_.toString();
      this._mcTube._mcPrepare.gotoAndStop(_loc3_);
      this._mcTube._mcStack[_loc4_]._visible = false;
      this._mcTube._mcPrepare.gotoAndPlay(_loc3_);
      this.bReady = false;
   }
   function ready()
   {
      this.bReady = true;
      if(this.bCharged)
      {
         return undefined;
      }
      this.moveBallToShooter();
   }
   function moveBallToShooter()
   {
      if(!this.bReady && this.bEmpty)
      {
         return undefined;
      }
      this._mcTube._mcPrepare.play();
   }
   function charge()
   {
      this.bCharged = true;
      if(this._aBallsInTube.length < 1)
      {
         return undefined;
      }
      var _loc2_ = this._aBallsInTube.pop().toString();
      this.renderTube();
      this.getReady();
      if(this._aBallsInTube.length == 0)
      {
         this.bEmpty = true;
         this._parent.attachBall(_loc2_,this.bEmpty);
      }
      else
      {
         this._parent.attachBall(_loc2_);
      }
      this._parent.shooterCharged();
   }
}
