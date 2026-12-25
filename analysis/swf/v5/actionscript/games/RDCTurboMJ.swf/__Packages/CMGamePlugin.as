class CMGamePlugin extends MovieClip
{
   var _aPackets;
   var _cAPI;
   var _idIntervalCheckLoad;
   var _mcRoot;
   var _nCloseTimeOut;
   var _nFrameAllInitialize;
   var _nGameHeight;
   var _nGameWidth;
   var _nMyPID;
   var _nMySID;
   var _nTimeReceiver;
   var _nTimer;
   var _nUserID;
   var _sModuleName;
   var _sMyHandle;
   var _sPath;
   var _sUserName;
   var _xSXML;
   var onEnterFrame;
   var _nBoardId = 0;
   var _bLobby = false;
   function CMGamePlugin()
   {
      super();
      this._mcRoot = this._parent;
      trace("_mcRoot=" + this._mcRoot);
      this._mcRoot._lockroot = true;
      XML.prototype.ignoreWhite = true;
      this._nFrameAllInitialize = 1;
      this._mcRoot.Initialize = mx.utils.Delegate.create(this,this.Initialize);
      this._mcRoot.HandleMessage = mx.utils.Delegate.create(this,this.HandleMessage);
      this._mcRoot.SetConnectionStatus = mx.utils.Delegate.create(this,this.SetConnectionStatus);
      this._aPackets = new Array();
      this._nTimeReceiver = getTimer();
      this.onEnterFrame = mx.utils.Delegate.create(this,this.Receiver);
      this._mcRoot.bModuleLoaded = true;
   }
   function loadChat()
   {
      trace(this._sPath + "chat.swf");
      var _loc2_ = this._sPath + "chat.swf";
      this._mcRoot.chatContainer.loadMovie(_loc2_,100);
      trace("_mcRoot.chatContainer=" + this._mcRoot.chatContainer);
      this._mcRoot.chatContainer._lockroot = true;
      this._idIntervalCheckLoad = setInterval(this,"checkChatLoad",500);
   }
   function chatLoadComlete(Void)
   {
   }
   function checkChatLoad(Void)
   {
      if(this._mcRoot.chatContainer._height > 0)
      {
         trace("chatLoadComlete");
         this.chatLoadComlete();
         clearInterval(this._idIntervalCheckLoad);
         this._mcRoot.chatContainer.chat.sendFunction = mx.utils.Delegate.create(this,this.sendMessage);
      }
   }
   function Initialize(nPluginID, SecondID, nUserId, sUserName, sStartXML, sHandle)
   {
      trace("Initialize::" + nPluginID);
      this._nMyPID = nPluginID;
      this._nMySID = SecondID;
      this._nUserID = nUserId;
      this._sUserName = sUserName;
      this._xSXML = new XML(sStartXML);
      this._sMyHandle = sHandle;
      var _loc2_ = this._sMyHandle.split("_");
      if(Number(_loc2_[_loc2_.length - 1]) != 0)
      {
         this._bLobby = true;
      }
      this._cAPI = this._mcRoot.cAPI;
      this._mcRoot.gotoAndStop("loaded");
      return "<lv />";
   }
   function HandleMessage(sXML)
   {
      sXML = sXML.toString();
      var _loc3_ = new XML(sXML);
      this._aPackets.push(_loc3_);
   }
   function Receiver(Void)
   {
      var _loc2_;
      if(this.receiveXML != undefined && this._mcRoot._currentframe >= this._nFrameAllInitialize)
      {
         if(this._aPackets.length != 0)
         {
            _loc2_ = this._aPackets.shift();
            this.receiveXML(_loc2_);
            this._nTimeReceiver = getTimer();
         }
      }
   }
   function SetConnectionStatus(bConnected)
   {
      if(!bConnected)
      {
         this.showMessage("You have been disconnected...");
         this._nCloseTimeOut = _global.setTimeout(this._cAPI,"CloseModule",3000,this._nMyPID,this._nMySID,this._sMyHandle,false);
      }
   }
   function showMessage(str)
   {
      var _loc2_ = this._mcRoot.attachMovie("mcError","mcError",100001);
      this.alignCenter(_loc2_);
      _loc2_.tfText.text = str;
      _loc2_.btnOk.onRelease = mx.utils.Delegate.create(this,this.CloseModule);
   }
   function CloseModule(Void)
   {
      trace("CloseModule");
      _global.clearTimeout(this._nCloseTimeOut);
      this._cAPI.CloseModule(this._nMyPID,this._nMySID);
   }
   function setModuleName(name)
   {
      this._sModuleName = name;
      this._cAPI.RenameModule(this._nMyPID,this._nMySID,this._sModuleName);
   }
   function getModuleName(Void)
   {
      return this._sModuleName;
   }
   function sendXML(XMLString)
   {
      if(XMLString.toString() == "<jn />")
      {
      }
      if(XMLString == undefined || typeof XMLString != "string")
      {
         return undefined;
      }
      if(this._mcRoot._nSendSID && this._mcRoot._nSendPID)
      {
         this._cAPI.SendToServer(XMLString,null,this._nMyPID,this._mcRoot._nSendSID,this._mcRoot._nSendSID,this._sMyHandle);
         return undefined;
      }
      this._cAPI.SendToServer(XMLString,null,this._nMyPID,null,null,this._sMyHandle);
   }
   function receiveXML(xmlReceive)
   {
      var _loc3_;
      var _loc13_ = xmlReceive.toString();
      var _loc12_ = new XML();
      _loc12_.parseXML(_loc13_);
      xmlReceive = _loc12_;
      var _loc4_ = 0;
      var _loc9_;
      var _loc5_;
      var _loc7_;
      var _loc6_;
      while(_loc4_ < xmlReceive.childNodes.length)
      {
         _loc3_ = xmlReceive.childNodes[_loc4_];
         _loc9_ = getTimer() + "Game::" + _loc3_.nodeName;
         switch(_loc3_.nodeName.toLowerCase())
         {
            case "jn":
               this._nBoardId = Number(_loc3_.attributes.bid);
               this._sPath = _loc3_.attributes.f;
               if(!this._bLobby)
               {
                  _loc5_ = this._cAPI.RenameModuleID(this._nMyPID,this._nMySID,this._nMyPID,this._nBoardId,"");
                  this._sMyHandle = _loc5_[0].sHandle;
                  this._nMyPID = _loc5_[0].nPluginID;
                  this._nMySID = _loc5_[0].nSecondID;
               }
               this._cAPI.SetXMLForModule(this._sMyHandle,"<lv bid=\"" + this._nBoardId + "\"/>");
               this._nTimer = Number(_loc3_.attributes.t);
               this.initGame();
               break;
            case "oj":
               this.opponentJoin(_loc3_.attributes.n);
               break;
            case "sg":
               this.startGame(Number(_loc3_.attributes.t));
               break;
            case "go":
               this.gameOver(Number(_loc3_.attributes.r),_loc3_.attributes.a,_loc3_.attributes.s);
               break;
            case "ms":
               _loc7_ = _loc3_.attributes.n;
               _loc6_ = unescape(String(_loc3_.attributes.m));
               this._mcRoot.chatContainer.chat.addMessage({nick:_loc7_,msg:_loc6_});
               break;
            case "dw":
               this.opponentOfferDraw("receiveofferdraw");
               break;
            case "dr":
               this.opponentOfferDraw("offerdrawdenied");
               break;
            case "lv":
               _global.setTimeout(this,"CloseModule",3000);
               break;
            case "fp":
               this._sPath = _loc3_.attributes.p;
               this.loadFiles();
               break;
            default:
               this.gamePacketReceiver(_loc3_);
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function getFilesPath(Void)
   {
      this.sendXML("<fp c=\"" + this._cAPI.getID("clientID") + "\" bid=\"" + this._nBoardId + "\" />");
   }
   function sendJoin(Void)
   {
      this.sendXML("<jn />");
   }
   function sendReadyToGame()
   {
      this.sendXML("<rp bid=\"" + this._nBoardId + "\" />");
   }
   function loadFiles()
   {
   }
   function sendMessage(newMsg, type)
   {
      if(newMsg == undefined || newMsg.length == 0)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc4_ = _loc3_.createElement("ms");
      _loc4_.attributes.bid = this._nBoardId;
      _loc4_.attributes.m = newMsg;
      _loc3_.appendChild(_loc4_);
      this._mcRoot.chatContainer.chat.setDisable();
      _global.setTimeout(this._mcRoot.chatContainer.chat,"setEnable",1000,true);
      this.sendXML(_loc3_.toString());
   }
   function gamePacketReceiver(xmlPacket)
   {
   }
   function initGame(Void)
   {
   }
   function startGame(nTimeout)
   {
   }
   function gameOver(nReasonCode, sShowButtons, sScore)
   {
   }
   function opponentJoin(opName)
   {
   }
   function alignCenter(mc)
   {
      mc._x = this._nGameWidth / 2;
      mc._y = this._nGameHeight / 2;
   }
   function playAgain(Void)
   {
   }
   function clickResign(Void)
   {
      if(this._mcRoot.mcResign == undefined)
      {
         this._mcRoot.attachMovie("mcResign","mcResign",this._mcRoot.g_numMsgDepth);
         this.alignCenter(this._mcRoot.mcResign);
      }
      this._mcRoot.mcResign.gotoAndStop("resign");
   }
   function clickResignYes(Void)
   {
      this.sendXML("<rs bid=\"" + this._nBoardId + "\">");
      this._mcRoot.mcResign.removeMovieClip();
   }
   function clickResignNo(Void)
   {
      this._mcRoot.mcResign.removeMovieClip();
   }
   function clickOfferDrawBtn(Void)
   {
      if(this._mcRoot.mcOfferDraw == undefined)
      {
         this._mcRoot.attachMovie("mcOfferDraw","mcOfferDraw",this._mcRoot.g_numMsgDepth);
         this.alignCenter(this._mcRoot.mcOfferDraw);
      }
      this._mcRoot.mcOfferDraw.gotoAndStop("offerdraw");
   }
   function clickOfferDrawYes(Void)
   {
      this.sendXML("<dw bid=\"" + this._nBoardId + "\"/>");
   }
   function clickOfferDrawNo()
   {
      this._mcRoot.mcOfferDraw.removeMovieClip();
   }
   function clickOfferDrawAnswerYes(Void)
   {
      this.sendXML("<dw bid=\"" + this._nBoardId + "\"/>");
      this._mcRoot.mcOfferDraw.removeMovieClip();
   }
   function clickOfferDrawAnswerNo(Void)
   {
      this.sendXML("<dr bid=\"" + this._nBoardId + "\"/>");
      this._mcRoot.mcOfferDraw.removeMovieClip();
   }
   function opponentOfferDraw(sFrame)
   {
      if(this._mcRoot.mcOfferDraw == undefined)
      {
         this._mcRoot.attachMovie("mcOfferDraw","mcOfferDraw",this._mcRoot.g_numMsgDepth);
         this.alignCenter(this._mcRoot.mcOfferDraw);
      }
      this._mcRoot.mcOfferDraw.gotoAndStop(sFrame);
   }
}
