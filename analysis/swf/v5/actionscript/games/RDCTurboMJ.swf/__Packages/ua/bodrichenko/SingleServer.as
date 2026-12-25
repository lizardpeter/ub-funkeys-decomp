class ua.bodrichenko.SingleServer
{
   var ROOT;
   var isPlayerMove;
   var mahjongg;
   var mcEnterFramer;
   var mcGamePlugin;
   var numCompletedMoves;
   var numStartCounter;
   var numStartStep = 90;
   var numStep = ua.bodrichenko.SingleServer.prototype.numStartStep;
   var arrSpeeds = [50,40,60,80];
   var blnDeviation = false;
   var numPlayerScore = 0;
   var numOpponentScore = 0;
   var isGamePause = false;
   function SingleServer($stage)
   {
      this.ROOT = $stage;
      this.mcGamePlugin = this.ROOT.cGamePlugin;
      this.mcEnterFramer = this.ROOT.mcEnterFramer;
      this.mahjongg = new ua.bodrichenko.Mahjongg(this.ROOT);
   }
   function joinGame()
   {
      this.recieveRequest(this.generateNode("jn",{bid:"6007"}));
      this.recieveRequest(this.generateNode("pi",{s:"0",l:"3"}));
      this.recieveRequest(this.generateNode("oj",{n:"Guest_7402"}));
      this.recieveRequest(this.generateNode("oi",{s:"0",l:"3"}));
      this.recieveRequest(this.generateNode("pi",{s:"0",l:"3"}));
      this.recieveRequest(this.generateNode("ts",{s:this.mahjongg.strPole}));
      this.recieveRequest(this.generateNode("rp",{bid:"6008"}));
      this.recieveRequest(this.generateNode("sg",{t:"0"}));
      this.ROOT.mcAvatar1.mcLives.gotoAndStop(3);
      this.ROOT.mcAvatar2.mcLives.gotoAndStop(3);
   }
   function shuffle()
   {
      trace("shuffle");
      do
      {
         this.ROOT.fQuickReshuffle(0);
      }
      while(this.ROOT.fCheckNoMoreMatches());
   }
   function generateNode($strNodeName, $objAttributes)
   {
      var _loc2_ = new XMLNode(1,$strNodeName);
      var _loc4_ = new XML();
      for(var _loc3_ in $objAttributes)
      {
         _loc2_.attributes[_loc3_] = $objAttributes[_loc3_];
      }
      _loc4_ = new XML(_loc2_.toString());
      return _loc4_;
   }
   function setTime($bln, $numTime)
   {
      this.isPlayerMove = $bln;
      var _loc2_;
      if(this.numCompletedMoves == 0)
      {
         this.ROOT.mcAvatar1.numLives--;
         this.ROOT.mcAvatar1.mcLives.gotoAndStop(this.ROOT.mcAvatar1.numLives);
         this.ROOT.showAlert("Time\'s up\nYou lost a life because you didn\'t make a match.");
         this.ROOT.sndLoseLife.start();
         if(this.ROOT.mcAvatar1.numLives <= 0)
         {
            trace("shit happens");
            this.ROOT.fGameOver("Out of lives! Game Over");
            return undefined;
         }
      }
      this.numCompletedMoves = 0;
      if($bln)
      {
         _loc2_ = "pt";
         this.mcEnterFramer.onEnterFrame = null;
         gs.TweenLite.to(this.ROOT.mcCursor,2,{_x:780,_y:300});
         this.ROOT.fShowTileSelected(this.ROOT.checkHint()[0],false);
         this.ROOT.fShowTileSelected(this.ROOT.checkHint()[1],false);
      }
      else
      {
         _loc2_ = "ot";
         this.numStartCounter = 80;
         if(this.ROOT.mcAvatar1 == undefined)
         {
            this.mcEnterFramer.onEnterFrame = null;
            return undefined;
         }
         this.mcEnterFramer.onEnterFrame = ru.Delegater.create(this,this.cpuMove);
      }
      this.recieveRequest(this.generateNode(_loc2_,{t:$numTime}));
   }
   function recieveRequest($node)
   {
      this.mcGamePlugin.receiveXML($node);
   }
   function sendRequest($node)
   {
      this.mcGamePlugin.sendXML($node);
   }
   function cpuMove()
   {
      if(this.isGamePause == false && this.ROOT.isFreeze == false)
      {
         this.numStartCounter = this.numStartCounter + 1;
      }
      var _loc3_;
      var _loc2_;
      if(this.numStartCounter > this.numStep)
      {
         if(this.numStartCounter % this.numStep == Math.floor(this.numStep * 0.2))
         {
            _loc3_ = this.ROOT.checkHint()[0];
            this.ROOT.mcCursor.swapDepths(this.ROOT.getNextHighestDepth());
            gs.TweenLite.to(this.ROOT.mcCursor,this.numStep * 0.006,{_x:_loc3_._x + 30,_y:_loc3_._y + 30});
         }
         if(this.numStartCounter % this.numStep == Math.floor(this.numStep * 0.4))
         {
            _loc2_ = this.ROOT.checkHint()[0];
            if(_loc2_.match == "shuffle")
            {
               this.ROOT.fRemovePairOfTiles(_loc2_,_loc2_);
               this.shuffle();
               this.numStartCounter = this.numStep - 2;
            }
            else if(_loc2_.match == "freeze")
            {
               this.ROOT.fRemovePairOfTiles(_loc2_,_loc2_);
               this.ROOT.fFreezeGame(8000);
               this.numStartCounter = -120;
            }
            this.ROOT.fShowTileSelected(_loc2_,true);
         }
         if(this.numStartCounter % this.numStep == Math.floor(this.numStep * 0.6))
         {
            _loc3_ = this.ROOT.checkHint()[1];
            this.ROOT.mcCursor.swapDepths(this.ROOT.getNextHighestDepth());
            gs.TweenLite.to(this.ROOT.mcCursor,this.numStep * 0.006,{_x:_loc3_._x + 30,_y:_loc3_._y + 30});
         }
         if(this.numStartCounter % this.numStep == Math.floor(this.numStep * 0.8))
         {
            this.ROOT.fShowTileSelected(this.ROOT.checkHint()[1],true);
            this.hint();
            gs.TweenLite.to(this.ROOT.mcCursor,this.numStep * 0.5,{_x:300 + random(200),_y:200 + random(200)});
         }
         if(this.numStartCounter % this.numStep == this.numStep - 2)
         {
         }
      }
   }
   function hint()
   {
      var _loc4_ = this.ROOT.checkHint();
      var _loc3_ = _loc4_[0];
      var _loc2_ = _loc4_[1];
      var _loc6_ = new XML("<tr bid=\"" + this.mcGamePlugin._nBoardId + "\">" + this.generateNode("t",{x:_loc3_.arrSet[0].x,y:_loc3_.arrSet[0].y,z:_loc3_.numLayer - 1}) + this.generateNode("t",{x:_loc2_.arrSet[0].x,y:_loc2_.arrSet[0].y,z:_loc2_.numLayer - 1}) + "</tr>");
      var _loc5_ = new XML("<tr>" + this.generateNode("t",{x:_loc3_.arrSet[0].x,y:_loc3_.arrSet[0].y,z:_loc3_.numLayer - 1}) + this.generateNode("t",{x:_loc2_.arrSet[0].x,y:_loc2_.arrSet[0].y,z:_loc2_.numLayer - 1}) + "</tr>");
      this.sendRequest(_loc6_);
      this.recieveRequest(_loc5_);
      this.numCompletedMoves = this.numCompletedMoves + 1;
   }
}
