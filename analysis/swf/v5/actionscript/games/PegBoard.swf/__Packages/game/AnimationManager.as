class game.AnimationManager extends MovieClip
{
   var _cDM;
   var aExtras;
   var blPauseNow;
   var currentExtras;
   function AnimationManager()
   {
      super();
      this.aExtras = new Array();
      this._cDM = game.DataManager.getInstance();
      this.stopAll();
      this.randomizeFlowers();
   }
   function registerExtra(mcExtra)
   {
      trace("mcExtra " + mcExtra.sType);
      this.aExtras.push(mcExtra);
   }
   function startRandomExtra()
   {
      if(this.blPauseNow)
      {
         return undefined;
      }
      var _loc2_ = random(this.aExtras.length);
      if(this.aExtras[_loc2_].bInGame)
      {
         this.startRandomExtra();
         return undefined;
      }
      this._cDM._aExtraOjcts.push(this.aExtras[_loc2_]);
      this.aExtras[_loc2_].go();
      this.currentExtras = this.aExtras[_loc2_];
   }
   function extraFinished(mcExtra)
   {
      this.stopExtra(mcExtra);
      var _loc2_ = 0;
      while(_loc2_ < this._cDM._aExtraOjcts.length)
      {
         if(this._cDM._aExtraOjcts[_loc2_] == mcExtra)
         {
            this._cDM._aExtraOjcts.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.startRandomExtra();
   }
   function stopExtra(mcExtra)
   {
      mcExtra.gotoAndStop(1);
   }
   function randomizeFlowers()
   {
      var _loc4_;
      var _loc3_;
      var _loc5_;
      var _loc2_ = 0;
      while(_loc2_ <= 5)
      {
         _loc4_ = "_mcFlower" + String(_loc2_);
         _loc3_ = this._parent._mcFlowers[_loc4_];
         _loc5_ = random(_loc3_._totalframes);
         _loc3_.gotoAndStop(_loc5_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function fowersGo()
   {
      var _loc3_;
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ <= 5)
      {
         _loc3_ = "_mcFlower" + String(_loc2_);
         _loc4_ = this._parent._mcFlowers[_loc3_];
         _loc4_.play();
         _loc2_ = _loc2_ + 1;
      }
   }
   function fowersStop()
   {
      var _loc3_;
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ <= 5)
      {
         _loc3_ = "_mcFlower" + String(_loc2_);
         _loc4_ = this._parent._mcFlowers[_loc3_];
         _loc4_.stop();
         _loc2_ = _loc2_ + 1;
      }
   }
   function onLevelStart()
   {
      trace("onLevelStart");
      this.resetAll();
      this.fowersGo();
      _global.setTimeout(this,"startRandomExtra",40);
   }
   function setChances()
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < this.aExtras.length)
      {
         switch(this.aExtras[_loc2_].sType)
         {
            case "MOSQUITO":
               this.aExtras[_loc2_].nStartCh = _loc3_;
               _loc3_ += Number(this._cDM._xAnimation.attributes.mosqPerc);
               this.aExtras[_loc2_].nLastCh = _loc3_;
               break;
            case "BEE":
               this.aExtras[_loc2_].nStartCh = _loc3_;
               _loc3_ += Number(this._cDM._xAnimation.attributes.beePerc);
               this.aExtras[_loc2_].nLastCh = _loc3_;
               break;
            case "SOCK":
               this.aExtras[_loc2_].nStartCh = _loc3_;
               _loc3_ += Number(this._cDM._xAnimation.attributes.sockPerc);
               this.aExtras[_loc2_].nLastCh = _loc3_;
               break;
            case "ROLLY":
               this.aExtras[_loc2_].nStartCh = _loc3_;
               _loc3_ += Number(this._cDM._xAnimation.attributes.rollyPerc);
               this.aExtras[_loc2_].nLastCh = _loc3_;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function onLevelEnd()
   {
      this.clearArray();
      this.stopAll();
   }
   function clearArray()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._cDM._aExtraOjcts.length)
      {
         this._cDM._aExtraOjcts[_loc2_].onStart();
         _loc2_ = _loc2_ + 1;
      }
      this._cDM._aExtraOjcts = new Array();
   }
   function pauseAll()
   {
      this.currentExtras.stop();
      if(this.currentExtras._mcSock0)
      {
         this.currentExtras._mcSock0.stop();
      }
      if(this.currentExtras.bee1._currentframe == 3)
      {
         this.blPauseNow = true;
      }
      else if(this.currentExtras._smcRolly._currentframe > 1)
      {
         this.blPauseNow = true;
      }
   }
   function unPauseAll()
   {
      if(this.blPauseNow)
      {
         this.blPauseNow = false;
         this.startRandomExtra();
         return undefined;
      }
      this.currentExtras.play();
      if(this.currentExtras._mcSock0)
      {
         this.currentExtras._mcSock0.play();
      }
   }
   function resetAll()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.aExtras.length)
      {
         this.aExtras[_loc2_].reset();
         _loc2_ = _loc2_ + 1;
      }
   }
   function stopAll()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.aExtras.length)
      {
         this.aExtras[_loc2_].gotoAndStop(1);
         _loc2_ = _loc2_ + 1;
      }
      this.fowersStop();
   }
}
