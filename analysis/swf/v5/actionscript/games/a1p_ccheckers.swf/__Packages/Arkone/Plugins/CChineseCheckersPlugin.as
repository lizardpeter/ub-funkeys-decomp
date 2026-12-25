class Arkone.Plugins.CChineseCheckersPlugin extends Arkone.Plugins.CMPGamePlugin
{
   var _bPlayAgain;
   var _nBoardId;
   var _rStage;
   var accept;
   var nNumPlayers;
   var nUserNum;
   var sBID;
   var sOpponentName;
   var send2server;
   var sendReadyToGame;
   var arrTemp = new Array();
   function CChineseCheckersPlugin(app, handler, pid, bid)
   {
      super(app,handler,pid,bid);
      CLogger.trace("CChineseCheckersPlugin::Constructor");
      this.init();
   }
   function init(Void)
   {
      this._nBoardId = this.sBID;
      this._bPlayAgain = false;
   }
   function gamePacketReceiver(xmlChild)
   {
      var _loc3_;
      switch(xmlChild.nodeName)
      {
         case "mv":
            _loc3_ = ChineseCheckers.Main.getInstance()._cGUIManager.getPanelInstance("GAME_VIEW")._smcBoard;
            _loc3_.receiveMovement(Number(xmlChild.attributes.p),Number(xmlChild.attributes.pi),Number(xmlChild.attributes.x),Number(xmlChild.attributes.y));
            return;
         case "nt":
            _loc3_ = ChineseCheckers.Main.getInstance()._cGUIManager.getPanelInstance("GAME_VIEW")._smcBoard;
            _loc3_.receiveTurnNotification(Number(xmlChild.attributes.p));
            return;
         case "pi":
            return;
         case "pa":
            CLogger.trace("recieve PLAY AGAIN");
            this._bPlayAgain = true;
            _loc3_ = ChineseCheckers.Main.getInstance()._cGUIManager.getPanelInstance("GAME_VIEW")._smcBoard;
            _loc3_.clearBoard();
            this.sendReadyToGame();
            return;
         default:
            CLogger.trace("CChineseCheckersPlugin::Unrecognized xml message: " + xmlChild.nodeName);
            return;
      }
   }
   function sendXML(xmlNode)
   {
      this.send2server(xmlNode);
   }
   function receiveXML(xml)
   {
      this.accept(xml);
   }
   function initGame(Void)
   {
      super.initGame();
   }
   function accept_jn(doc)
   {
      super.accept_jn(doc);
      CLogger.trace("CChineseCheckersPlugin::accept_jn");
      this._nBoardId = doc.attributes.bid;
      this.nNumPlayers = Number(doc.attributes.plyrs);
      this.nUserNum = Number(doc.attributes.pi);
      CLogger.trace("   nNumPlayers = " + this.nNumPlayers + ", nUserNum = " + this.nUserNum);
   }
   function startGame(nTimeout)
   {
      CLogger.trace("CChineseCheckersPlugin::startGame");
      ChineseCheckers.DataManager.getInstance()._nTimeout = Math.round(nTimeout / 1000);
      var _loc2_ = ChineseCheckers.Main.getInstance()._cGUIManager.getPanelInstance("GAME_VIEW")._smcBoard;
      _loc2_.setPlayerInfo(this.nNumPlayers,this.nUserNum);
      if(this._bPlayAgain)
      {
         ChineseCheckers.Main.getInstance()._cEventManager.broadcastMessage("RESTART_GAME");
      }
      else
      {
         ChineseCheckers.Main.getInstance()._cEventManager.broadcastMessage("START_GAME");
      }
   }
   function gameOver(nReasonCode, sShowButtons)
   {
      var _loc1_ = ChineseCheckers.Main.getInstance()._cGUIManager.getPanelInstance("GAME_VIEW")._smcBoard;
      _loc1_.receiveGameOver(nReasonCode);
   }
   function opponentJoin(doc)
   {
      CLogger.trace("CChineseCheckersPlugin::opponentJoin");
      this.sOpponentName = doc.attributes.n;
      CLogger.trace("    sOpponentName = " + this.sOpponentName);
      var _loc2_ = ChineseCheckers.Main.getInstance()._cGUIManager.getPanelInstance("GAME_VIEW")._smcBoard;
      _loc2_.setPlayerInfo(this.nNumPlayers,this.nUserNum);
   }
   function CloseModule()
   {
   }
   function opponentOfferDraw(sFrame)
   {
      if(sFrame == "offerdrawdenied")
      {
         this._rStage.g_blnPlayEnable = true;
      }
   }
}
