class airhockey.TournamentPanel extends arkadium.GUIPanel
{
   var _parent;
   var _sbtContinue;
   var _smcChalkCircle;
   var _stxOppR1_0;
   var _stxOppR2_0;
   var _stxOppR2_1;
   var _stxOppR2_2;
   var _stxOppR3_0;
   var _stxPlayerR1;
   var _stxPlayerR2;
   var _stxPlayerR3;
   var _stxWinText;
   var _nCurrentRound = 1;
   function TournamentPanel()
   {
      super.registerPanel(this,"TOURNAMENT_PANEL");
   }
   function onInitialize()
   {
      this._sbtContinue.onPress = function()
      {
         this._parent.continueTournament();
      };
      airhockey.EventBroadcaster.getInstance().addEventListener("START_TOURNAMENT",mx.utils.Delegate.create(this,this.startNewTournament));
      airhockey.EventBroadcaster.getInstance().addEventListener("SHOW_TOURNAMENT",mx.utils.Delegate.create(this,this.showTournament));
   }
   function startNewTournament()
   {
      this._nCurrentRound = 1;
      this._stxWinText._visible = false;
      this.showTournament();
   }
   function showTournament()
   {
      super.showMe(true);
      this.showCurrentRound();
   }
   function continueTournament()
   {
      if(this._smcChalkCircle._visible)
      {
         airhockey.EventBroadcaster.getInstance().broadcastMessage("END_GAME");
      }
      else
      {
         airhockey.EventBroadcaster.getInstance().broadcastMessage("NEW_GAME");
      }
      super.showMe(false);
   }
   function showCurrentRound()
   {
      if(this._nCurrentRound == 1)
      {
         this.beginRoundOne();
      }
      else if(this._nCurrentRound == 2)
      {
         this.beginRoundTwo();
      }
      else if(this._nCurrentRound == 3)
      {
         this.beginRoundThree();
      }
      else
      {
         this.showWin();
      }
   }
   function beginRoundOne()
   {
      var _loc3_ = ["Kenny","Jess","Terrance","Julia","Tom","Jeremy","Neil","Will","Simon","Daniel","Kara","Tammy","Sasha","Drew","Joseph","Matt","Silas","Maria","Mike","Chris"];
      var _loc4_ = arkadium.Utility.getRandomIndexArray(_loc3_.length);
      var _loc2_ = 0;
      while(_loc2_ < 7)
      {
         this["_stxOppR1_" + _loc2_].text = _loc3_[_loc4_[_loc2_]];
         _loc2_ = _loc2_ + 1;
      }
      this._stxPlayerR1.text = this._stxPlayerR2.text = this._stxPlayerR3.text = airhockey.GlobalDataManager.getInstance()._sPlayer1Name;
      airhockey.GlobalDataManager.getInstance()._sPlayer2Name = this._stxOppR1_0.text;
      this._stxPlayerR2._visible = false;
      this._stxOppR2_0._visible = false;
      this._stxOppR2_1._visible = false;
      this._stxOppR2_2._visible = false;
      this._stxPlayerR3._visible = false;
      this._stxOppR3_0._visible = false;
      this._smcChalkCircle._visible = false;
      this._stxWinText._visible = false;
      this.incrementRound();
   }
   function beginRoundTwo()
   {
      this._stxPlayerR1.text += "  " + airhockey.GlobalDataManager.getInstance()._nP1Score;
      this._stxOppR1_0.text += "  " + airhockey.GlobalDataManager.getInstance()._nP2Score;
      this.determineRoundWinners(1);
      this._stxPlayerR2._visible = true;
      this._stxOppR2_0._visible = true;
      this._stxOppR2_1._visible = true;
      this._stxOppR2_2._visible = true;
      this.incrementRound();
   }
   function beginRoundThree()
   {
      this._stxPlayerR2.text += "  " + airhockey.GlobalDataManager.getInstance()._nP1Score;
      this._stxOppR2_0.text += "  " + airhockey.GlobalDataManager.getInstance()._nP2Score;
      this.determineRoundWinners(2);
      this._stxPlayerR3._visible = true;
      this._stxOppR3_0._visible = true;
      this.incrementRound();
   }
   function showWin()
   {
      this._stxPlayerR3.text += "  " + airhockey.GlobalDataManager.getInstance()._nP1Score;
      this._stxOppR3_0.text += "  " + airhockey.GlobalDataManager.getInstance()._nP2Score;
      this._smcChalkCircle._visible = true;
      this._stxWinText._visible = true;
      this._nCurrentRound = 1;
   }
   function incrementRound()
   {
      this._nCurrentRound = this._nCurrentRound + 1;
      airhockey.GlobalDataManager.getInstance()._nCurrentRound = this._nCurrentRound;
   }
   function determineRoundWinners(nRound)
   {
      var _loc6_;
      var _loc8_;
      var _loc4_;
      var _loc5_;
      var _loc7_;
      var _loc3_;
      var _loc9_;
      var _loc2_;
      if(nRound == 1)
      {
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc6_ = arkadium.Utility.getRandom(3,7);
            _loc8_ = arkadium.Utility.getRandom(0,_loc6_ - 1);
            _loc4_ = "_stxOppR1_" + (_loc2_ * 2 + 1);
            _loc5_ = "_stxOppR1_" + (_loc2_ * 2 + 2);
            _loc7_ = arkadium.Utility.getRandom(0,1);
            _loc3_ = _loc7_ != 0 ? _loc5_ : _loc4_;
            _loc9_ = _loc7_ != 1 ? _loc5_ : _loc4_;
            this["_stxOppR2_" + _loc2_].text = this[_loc3_].text;
            this[_loc3_].text += "  " + _loc6_;
            this[_loc9_].text += "  " + _loc8_;
            _loc2_ = _loc2_ + 1;
         }
         airhockey.GlobalDataManager.getInstance()._sPlayer2Name = this._stxOppR2_0.text;
      }
      else if(nRound == 2)
      {
         _loc6_ = arkadium.Utility.getRandom(3,7);
         _loc8_ = arkadium.Utility.getRandom(0,_loc6_ - 1);
         _loc4_ = "_stxOppR2_1";
         _loc5_ = "_stxOppR2_2";
         _loc7_ = arkadium.Utility.getRandom(0,1);
         _loc3_ = _loc7_ != 0 ? _loc5_ : _loc4_;
         _loc9_ = _loc7_ != 1 ? _loc5_ : _loc4_;
         this._stxOppR3_0.text = this[_loc3_].text;
         this[_loc3_].text += "  " + _loc6_;
         this[_loc9_].text += "  " + _loc8_;
         airhockey.GlobalDataManager.getInstance()._sPlayer2Name = this._stxOppR3_0.text;
      }
   }
}
