class game.GamePanel
{
   var _MsgMng;
   var _parent;
   var chatStatus;
   var exit_btn;
   var help_btn;
   var help_mc;
   var m_nSequenceID;
   var m_pXML;
   var root;
   var stg_btClearBoard;
   var stg_btInstructions;
   var stg_btPreview;
   var stg_btQuitGame;
   var stg_btReset;
   var stg_btSaveScore;
   var stg_btSendToFriend;
   var stg_dtDominoCount;
   var stg_dtLoading;
   var stg_dtText;
   var stg_mcCamera;
   var stg_mcInstructionPanel;
   var stg_mcToolBar;
   var stg_txHint;
   var thisGameRoot;
   function GamePanel()
   {
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this._MsgMng = this.root.MsgMng;
      this.chatStatus = this.root.toolBar_mc.chatMng_mc.getStatus();
      this.root.toolBar_mc.chatMng_mc.setStatus(2);
      this.stg_mcInstructionPanel._visible = false;
      this.stg_mcInstructionPanel.stg_mcScrim.onPress = function()
      {
         this._parent._visible = false;
      };
      this.stg_mcInstructionPanel.stg_mcScrim.onRollOver = function()
      {
      };
      this.stg_mcInstructionPanel.stg_mcScrim.useHandCursor = false;
      this.stg_btInstructions.onPress = function()
      {
         this._parent.showInstructions();
      };
      this.stg_btSendToFriend.onPress = function()
      {
         this._parent.sendToFriend();
      };
      this.stg_btSaveScore.onPress = function()
      {
         this._parent.saveScore();
      };
      this.stg_btQuitGame.onPress = function()
      {
         this._parent.quitGame();
      };
      this.exit_btn.onRelease = mx.utils.Delegate.create(this,this.onExitRelease);
      this.help_mc.ok_btn.onRelease = mx.utils.Delegate.create(this,this.onHelpExit);
      this.help_btn.onRelease = mx.utils.Delegate.create(this,this.onHelpRelease);
      this.help_btn._visible = false;
      this.updateDominoCount(0);
      this.stg_btPreview.onPress = function()
      {
         this._parent.showPlayMode(true);
      };
      this.stg_btPreview.onRollOver = function()
      {
         this._parent.setHintMessage("ss_domino_hint_play");
      };
      this.stg_btPreview.onRollOut = function()
      {
         this._parent.setHintMessage("");
      };
      this.stg_btClearBoard.onPress = function()
      {
         this._parent.clearSequence();
      };
      this.stg_btClearBoard.onRollOver = function()
      {
         this._parent.setHintMessage("ss_domino_hint_clear");
      };
      this.stg_btClearBoard.onRollOut = function()
      {
         this._parent.setHintMessage("");
      };
      this.stg_btReset.onPress = function()
      {
         this._parent.showPlayMode(false);
      };
      this.stg_btReset.onRollOver = function()
      {
         this._parent.setHintMessage("ss_domino_hint_reset");
      };
      this.stg_btReset.onRollOut = function()
      {
         this._parent.setHintMessage("");
      };
      this.showPlayUI(false);
      this.activateStartPiece(false);
      this.m_pXML = new XML();
      this.m_pXML.ignoreWhite = true;
      this.m_nSequenceID = 0;
      this.stg_dtLoading._visible = false;
   }
   function onHelpExit()
   {
      this.help_btn._visible = true;
      this.help_mc._visible = false;
   }
   function onExitRelease()
   {
      this.root.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
      this.root.toolBar_mc._visible = true;
      this.root.screenMng_mc.closeScreen(this.thisGameRoot._parent);
   }
   function onHelpRelease()
   {
      this.help_btn._visible = false;
      this.help_mc._visible = true;
   }
   function onInitialize(mcStage)
   {
      this.thisGameRoot = mcStage;
      this.setMessage(this.thisGameRoot.oParams.data.help,this.help_mc.help_txt);
      if(this.thisGameRoot.oParams.is_first == 1)
      {
         this.onHelpExit();
      }
      this.stg_mcToolBar.onInitialize();
      this.stg_mcCamera.onInitialize();
      if(Number(_level0.sequenceID) > 0 || this.m_nSequenceID)
      {
         this.startLoadSequence();
      }
      else
      {
         this.showInstructions();
      }
   }
   function updateDominoCount(nDominos)
   {
      this.stg_dtDominoCount.text = nDominos.toString();
   }
   function enablePlayButton(bEnable)
   {
   }
   function startSequence()
   {
      this.enablePlayButton(false);
      this.stg_mcCamera.startSequence();
   }
   function resetSequence()
   {
      this.stg_mcCamera.resetSequence();
      this.enablePlayButton(true);
   }
   function clearSequence()
   {
      this.stg_mcCamera.clearSequence();
   }
   function showPlayMode(bShow)
   {
      this.enablePlayButton(true);
      this.showPlayUI(bShow);
      this.stg_mcCamera.showPlayMode(bShow);
      if(bShow)
      {
         this.startSequence();
      }
   }
   function startLoadSequence()
   {
      this.enablePlayButton(false);
      this.showPlayUI(true);
      this.stg_mcCamera.startLoadSequence();
      this.stg_btReset.enabled = false;
      this.stg_btReset._alpha = true ? 50 : 100;
      this.stg_dtLoading._visible = true;
      this.loadSequence();
   }
   function endLoadSequence()
   {
      this.enablePlayButton(true);
      this.stg_btReset.enabled = true;
      this.stg_btReset._alpha = false ? 50 : 100;
      this.stg_dtLoading._visible = false;
   }
   function showPlayUI(bShow)
   {
   }
   function activateStartPiece(bActivate, bPiecesLeft)
   {
      this.stg_btPreview.enabled = bActivate;
      this.stg_btPreview._alpha = !bActivate ? 50 : 100;
   }
   function showInstructions()
   {
      this.stg_mcInstructionPanel._visible = true;
   }
   function sendToFriend()
   {
      trace("SEND TO FRIEND");
   }
   function saveScore()
   {
      trace("SAVE SCORE");
   }
   function quitGame()
   {
      trace("QUIT GAME");
   }
   function changeBackground(nBackground)
   {
      this.stg_mcCamera.changeBackground(nBackground);
   }
   function saveSequence()
   {
      this.m_pXML.parseXML(this.stg_mcCamera.saveSequence());
      if(_level0.saveUrl != undefined)
      {
         this.m_pXML.sendAndLoad(_level0.saveUrl,this.m_pXML);
      }
      else
      {
         this.m_pXML.sendAndLoad("http://new.worrylesswireless.com/save_dominoes.aspx",this.m_pXML);
      }
      this.m_pXML.onLoad = mx.utils.Delegate.create(this,this.saveReturned);
   }
   function saveReturned(bSuccess)
   {
      if(bSuccess)
      {
         this.stg_dtText.text = this.m_pXML.toString();
         this.m_nSequenceID = Number(this.m_pXML.firstChild.attributes.sequenceID);
      }
   }
   function loadSequence()
   {
      if(_level0.loadUrl != undefined && _level0.sequenceID != undefined)
      {
         this.m_pXML.load(_level0.loadUrl + _level0.sequenceID);
         this.stg_dtText.text = _level0.loadUrl + _level0.sequenceID;
      }
      else
      {
         this.m_pXML.load("http://new.worrylesswireless.com/load_dominoes.aspx?sequenceID=" + this.m_nSequenceID);
      }
      this.m_pXML.onLoad = mx.utils.Delegate.create(this,this.loadReturned);
   }
   function loadReturned(bSuccess)
   {
      if(bSuccess)
      {
         this.stg_mcCamera.loadSequence(this.m_pXML.toString());
         this.endLoadSequence();
      }
   }
   function setHintMessage(__hint)
   {
      var _loc2_ = __hint != "" ? this._MsgMng.getMsgById(__hint) : "";
      this.setMessage(_loc2_,this.stg_txHint);
   }
   function setMessage(__str, __txt)
   {
      this.setDefTextFormat(__txt);
      __txt.text = __str.toUpperCase();
   }
   function setDefTextFormat(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
}
