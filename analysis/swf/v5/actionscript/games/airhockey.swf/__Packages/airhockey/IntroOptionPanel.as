class airhockey.IntroOptionPanel extends MovieClip
{
   var _aMalletFrames;
   var _aTableFrames;
   var _bChangeMallet;
   var _bChangeTable;
   var _bMalletForward;
   var _bTableForward;
   var _nCurrentMallet;
   var _nCurrentTable;
   var _sbtMalletB;
   var _sbtMalletF;
   var _sbtPlay;
   var _sbtTableB;
   var _sbtTableF;
   var _smcMalletChoose;
   var _smcMalletRandom;
   var _smcMallets;
   var _smcName;
   var _smcPractice;
   var _smcTableChoose;
   var _smcTableRandom;
   var _smcTables;
   var _smcTournament;
   var onEnterFrame;
   function IntroOptionPanel()
   {
      super();
   }
   function onInitialize()
   {
      delete this.onEnterFrame;
      this._smcPractice.onPress = function()
      {
         this._parent.choosePractice(true);
      };
      this._smcTournament.onPress = function()
      {
         this._parent.choosePractice(false);
      };
      this._smcName._smcName._stxName.restrict = "A-Za-z0-9";
      this.setName("Guest");
      this.choosePractice(false);
      this._aTableFrames = [1,10,20,30,40];
      this._sbtTableF.onPress = function()
      {
         this._parent.changeTable(true);
      };
      this._sbtTableB.onPress = function()
      {
         this._parent.changeTable(false);
      };
      this._smcTables.gotoAndStop(1);
      this._nCurrentTable = 0;
      this._smcTableChoose.onPress = function()
      {
         this._parent.chooseTable(true);
      };
      this._smcTableRandom.onPress = function()
      {
         this._parent.chooseTable(false);
      };
      this.chooseTable(true);
      this._aMalletFrames = [1,5,10,15,20,25,30,35,40,45,50,55,60];
      this._sbtMalletF.onPress = function()
      {
         this._parent.changeMallet(true);
      };
      this._sbtMalletB.onPress = function()
      {
         this._parent.changeMallet(false);
      };
      this._smcMallets.gotoAndStop(1);
      this._nCurrentMallet = 0;
      this._smcMalletChoose.onPress = function()
      {
         this._parent.chooseMallet(true);
      };
      this._smcMalletRandom.onPress = function()
      {
         this._parent.chooseMallet(false);
      };
      this.chooseMallet(true);
      this._sbtPlay.onPress = function()
      {
         this._parent.playGame();
      };
      this.onEnterFrame = this.monitorAnimation;
   }
   function playGame()
   {
      airhockey.SoundController.getInstance().playPlayButton();
      airhockey.GlobalDataManager.getInstance()._sPlayer1Name = this._smcName._smcName._stxName.text;
      airhockey.GlobalDataManager.getInstance()._nCurrentTable = this._nCurrentTable;
      airhockey.GlobalDataManager.getInstance()._nCurrentMallet = this._nCurrentMallet;
      airhockey.GlobalDataManager.getInstance()._nMaxTables = this._aTableFrames.length - 1;
      airhockey.GlobalDataManager.getInstance()._nMaxMallets = this._aMalletFrames.length - 1;
      this._parent.playGame();
   }
   function setName(sName)
   {
      this._smcName._smcName._stxName.text = sName;
      airhockey.GlobalDataManager.getInstance()._sPlayer1Name = sName;
   }
   function choosePractice(bChoose)
   {
      airhockey.SoundController.getInstance().playRadioButton();
      this._smcPractice.gotoAndStop(!bChoose ? 2 : 1);
      this._smcTournament.gotoAndStop(bChoose ? 2 : 1);
      airhockey.GlobalDataManager.getInstance()._bPracticeMode = bChoose;
      this._smcName.gotoAndStop(bChoose ? "disabled" : "enabled");
      this._smcName._smcName._stxName.selectable = !bChoose;
   }
   function changeTable(bForward)
   {
      airhockey.SoundController.getInstance().playGeneralButton();
      this._bChangeTable = true;
      this._bTableForward = bForward;
      this._nCurrentTable = arkadium.Utility.updateLoopingIndex(bForward,this._nCurrentTable,this._aTableFrames.length);
      var _loc2_;
      if(bForward)
      {
         if(this._nCurrentTable == 0)
         {
            this._nCurrentTable = 1;
            this._smcTables.gotoAndStop(this._aTableFrames[0]);
         }
      }
      else
      {
         _loc2_ = this._aTableFrames.length - 1;
         if(this._nCurrentTable == _loc2_)
         {
            this._nCurrentTable = _loc2_ - 1;
            this._smcTables.gotoAndStop(this._aTableFrames[_loc2_]);
         }
      }
   }
   function stopTable()
   {
      this._bChangeTable = false;
   }
   function chooseTable(bChoose)
   {
      airhockey.SoundController.getInstance().playRadioButton();
      this._smcTableChoose.gotoAndStop(!bChoose ? 2 : 1);
      this._smcTableRandom.gotoAndStop(bChoose ? 2 : 1);
      this._sbtTableF.enabled = bChoose;
      this._sbtTableF._alpha = !bChoose ? 50 : 100;
      this._sbtTableB.enabled = bChoose;
      this._sbtTableB._alpha = !bChoose ? 50 : 100;
      this._smcTables._alpha = !bChoose ? 50 : 100;
   }
   function changeMallet(bForward)
   {
      airhockey.SoundController.getInstance().playGeneralButton();
      this._bChangeMallet = true;
      this._bMalletForward = bForward;
      this._nCurrentMallet = arkadium.Utility.updateLoopingIndex(bForward,this._nCurrentMallet,this._aMalletFrames.length);
      var _loc2_;
      if(bForward)
      {
         if(this._nCurrentMallet == 0)
         {
            this._nCurrentMallet = 1;
            this._smcMallets.gotoAndStop(this._aMalletFrames[0]);
         }
      }
      else
      {
         _loc2_ = this._aMalletFrames.length - 1;
         if(this._nCurrentMallet == _loc2_)
         {
            this._nCurrentMallet = _loc2_ - 1;
            this._smcMallets.gotoAndStop(this._aMalletFrames[_loc2_]);
         }
      }
   }
   function stopMallet()
   {
      this._bChangeMallet = false;
   }
   function chooseMallet(bChoose)
   {
      airhockey.SoundController.getInstance().playRadioButton();
      this._smcMalletChoose.gotoAndStop(!bChoose ? 2 : 1);
      this._smcMalletRandom.gotoAndStop(bChoose ? 2 : 1);
      this._sbtMalletF.enabled = bChoose;
      this._sbtMalletF._alpha = !bChoose ? 50 : 100;
      this._sbtMalletB.enabled = bChoose;
      this._sbtMalletB._alpha = !bChoose ? 50 : 100;
      this._smcMallets._alpha = !bChoose ? 50 : 100;
   }
   function monitorAnimation()
   {
      if(this._bChangeTable)
      {
         if(this._bTableForward)
         {
            if(this._smcTables._currentframe < this._aTableFrames[this._nCurrentTable])
            {
               this._smcTables.nextFrame();
            }
            else
            {
               this.stopTable();
            }
         }
         else if(this._smcTables._currentframe > this._aTableFrames[this._nCurrentTable])
         {
            this._smcTables.prevFrame();
         }
         else
         {
            this.stopTable();
         }
      }
      if(this._bChangeMallet)
      {
         if(this._bMalletForward)
         {
            if(this._smcMallets._currentframe < this._aMalletFrames[this._nCurrentMallet])
            {
               this._smcMallets.nextFrame();
            }
            else
            {
               this.stopMallet();
            }
         }
         else if(this._smcMallets._currentframe > this._aMalletFrames[this._nCurrentMallet])
         {
            this._smcMallets.prevFrame();
         }
         else
         {
            this.stopMallet();
         }
      }
      updateAfterEvent();
   }
}
