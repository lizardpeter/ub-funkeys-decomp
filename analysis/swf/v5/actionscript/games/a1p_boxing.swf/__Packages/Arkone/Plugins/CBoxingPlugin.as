class Arkone.Plugins.CBoxingPlugin extends Arkone.Plugins.CMPGamePlugin
{
   var _aActions;
   var _aIndAction;
   var _aStackActions;
   var _bGameStart;
   var _bIsEnemyKnockOut;
   var _nDamageHero;
   var _nDazeDelay;
   var _nDelayAfterDodge;
   var _nDelayKick;
   var _nHP0;
   var _nHP1;
   var _nIsEnemyInZoneDamage;
   var _nLives0;
   var _nLives1;
   var _nMyScore;
   var _nOpScore;
   var _rStage;
   var _sPath;
   var sBID;
   var send2server;
   function CBoxingPlugin(app, handler, pid, bid)
   {
      super(app,handler,pid,bid);
      this.init();
   }
   function init(Void)
   {
      this._nDamageHero = 0;
      this._aActions = new Array("rest","dodgeRight","dodgeLeft","jabRight","jabLeft","roundhouseRight","roundhouseLeft","headButt","upperCut","dazed","knockedOut","powerUp","powerStop");
      this.setIndActionArray();
      this._nMyScore = 0;
      this._nOpScore = 0;
   }
   function gamePacketReceiver(xmlChild)
   {
      trace("gamePacketReceiver::" + xmlChild);
      var _loc4_;
      var _loc3_;
      switch(xmlChild.nodeName)
      {
         case "pe":
            _loc4_ = this._aActions[Number(xmlChild.attributes.e)];
            _loc3_ = new Object();
            _loc3_.sOwner = "pe";
            _loc3_.sName = _loc4_;
            _loc3_.nDamage = 0;
            this._aStackActions.push(_loc3_);
            break;
         case "oe":
            trace("oe  " + this._aActions[Number(xmlChild.attributes.e)]);
            if(Number(xmlChild.attributes.e) == 1 || Number(xmlChild.attributes.e) == 2)
            {
               this.setIsEnemyInZoneDamage(false);
            }
            _loc4_ = this._aActions[Number(xmlChild.attributes.e)];
            _loc3_ = new Object();
            _loc3_.sOwner = "oe";
            _loc3_.sName = _loc4_;
            _loc3_.nDamage = Number(xmlChild.attributes.h);
            this._aStackActions.push(_loc3_);
            break;
         case "nr":
            this._aStackActions = new Array();
            this._bIsEnemyKnockOut = false;
            this._nLives0 = Number(xmlChild.attributes.pl);
            this._nLives1 = Number(xmlChild.attributes.ol);
            this._nHP0 = Number(xmlChild.attributes.ph);
            this._nHP1 = Number(xmlChild.attributes.oh);
            if(this._bGameStart)
            {
               this._rStage.newMPRound(this._nHP0,this._nHP1,this._nLives0,this._nLives1);
            }
            break;
         case "pa":
            this._rStage.gotoAndPlay("startFrame");
            break;
         case "pr":
            this._sPath = xmlChild.attributes.p;
            this._nDelayKick = Number(xmlChild.attributes.k);
            this._nDelayAfterDodge = Number(xmlChild.attributes.d);
            this._nDazeDelay = Number(xmlChild.attributes.z);
            this._rStage.path_s = this._rStage._url.substr(0,this._rStage._url.lastIndexOf("/")) + "/";
            break;
         case "os":
            this._nOpScore = Number(xmlChild.attributes.s);
            break;
         case "ps":
            this._nMyScore = Number(xmlChild.attributes.s);
            this._rStage.pointsText.text = this._nMyScore.toString();
         default:
            return;
      }
   }
   function setIndActionArray(Void)
   {
      this._aIndAction = new Array();
      var _loc2_ = 0;
      while(_loc2_ < this._aActions.length)
      {
         this._aIndAction[this._aActions[_loc2_]] = _loc2_;
         _loc2_ = _loc2_ + 1;
      }
   }
   function sendAction(sAction, nDamage)
   {
      if(nDamage == undefined)
      {
         nDamage = 0;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("pe");
      _loc2_.attributes.bid = this.sBID;
      _loc2_.attributes.e = this._aIndAction[sAction];
      _loc2_.attributes.h = nDamage;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function getIsEnemyInZoneDamage(Void)
   {
      return this._nIsEnemyInZoneDamage;
   }
   function setIsEnemyInZoneDamage(nIsEnemyInZoneDamage)
   {
      trace("setIsEnemyInZoneDamage:" + nIsEnemyInZoneDamage);
      this._nIsEnemyInZoneDamage = nIsEnemyInZoneDamage;
   }
   function initGame(Void)
   {
      trace("initGame");
      super.initGame();
   }
   function startGame(nTimeout)
   {
      this._bGameStart = true;
      if(this._rStage.mcGameOver != null)
      {
         this._rStage.mcGameOver.removeMovieClip();
      }
      this._rStage.gotoAndPlay("fightFrame");
      this._aStackActions = new Array();
      this._rStage.startNewMPGame(this._nHP0,this._nHP1,this._nLives0,this._nLives1);
   }
   function gameOver(sReasonCode, sShowButtons)
   {
      this._rStage.blnGameOn = false;
      this._bGameStart = false;
      if(this._aStackActions.length > 0)
      {
         this._aStackActions.push({sOwner:"go",r:sReasonCode,s:sShowButtons});
         return undefined;
      }
      this._rStage.resetPowerLevel();
      this._rStage.stdDisplayMsg.gotoAndStop("removeMeFrame");
      this._rStage.heroFace._visible = false;
      this._rStage.enemyFace._visible = false;
      this._rStage.mcPower._visible = false;
      this._rStage.heroHpMeter._visible = false;
      this._rStage.enemyHpMeter._visible = false;
      this._rStage.stdDisplayMsg.removeMovieClip();
      trace("MP_BOXING GAMEOVER");
      this._rStage._parent.gameOver(this._nMyScore,this._nOpScore,sReasonCode);
   }
   function doActionFromStack(Void)
   {
      var _loc2_;
      if(this._aStackActions.length != 0 && this._aStackActions.length != null)
      {
         if(this._rStage.enemyAction == "rest" || this._rStage.enemyAction == "knockedOut")
         {
            _loc2_ = this._aStackActions.shift();
            if(_loc2_.sOwner == "oe")
            {
               if(this._aIndAction[_loc2_.sName] == 10)
               {
                  this._bIsEnemyKnockOut = true;
               }
               if(_loc2_.sName == "dodgeLeft" || _loc2_.sName == "dodgeRight")
               {
                  this.setIsEnemyInZoneDamage(false);
               }
               if(this._aIndAction[_loc2_.sName] > 2 && this._aIndAction[_loc2_.sName] < 9)
               {
                  this._rStage.enemyMc.enemyMc._isEnemyBeforeKick = true;
               }
               this._rStage.doEnemyAction(_loc2_.sName,_loc2_.nDamage);
            }
            if(_loc2_.sOwner == "pe")
            {
               this._rStage.doAction(_loc2_.sName);
            }
            if(_loc2_.sOwner == "go")
            {
               this.gameOver(_loc2_.r,_loc2_.s);
            }
         }
      }
   }
   function showEnemyPower(sPowerAction)
   {
      this._rStage.mcPower.gotoAndStop(sPowerAction);
   }
   function onLeaveGame(doc)
   {
   }
}
