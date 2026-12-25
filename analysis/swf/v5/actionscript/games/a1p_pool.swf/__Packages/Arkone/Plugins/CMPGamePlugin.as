class Arkone.Plugins.CMPGamePlugin extends Arkone.CArkonePlugin
{
   var _rStage;
   var _rUser;
   var _sPath;
   var rApp;
   var rUser;
   var sBID;
   var sPID;
   function CMPGamePlugin(a, handler, pid, bid)
   {
      super(a,handler,pid,bid);
   }
   function initialize(Void)
   {
      this._rUser = this.rApp.getUser();
   }
   function getStage()
   {
      return this._rStage;
   }
   function setStage(rStage)
   {
      this._rStage = rStage;
   }
   function accept(doc)
   {
      if(doc == null)
      {
         return undefined;
      }
      CLogger.trace("++CMPGamePlugin::accept:" + doc + " doc.nodeName=" + doc.nodeName);
      var _loc3_ = doc.nodeName.toLowerCase();
      switch(_loc3_)
      {
         case "jn":
            CLogger.trace("CMPPlugin::accept: " + String(new Date()) + " > " + doc);
            this.accept_jn(doc);
            this.initGame();
            return;
         case "ms":
            this.accept_ms(doc);
            return;
         case "oj":
            CLogger.trace("CMPPlugin::accept: " + String(new Date()) + " > " + doc);
            this.opponentJoin(doc);
            return;
         case "sg":
            this.startGame(Number(doc.attributes.t));
            return;
         case "go":
            this.gameOver(Number(doc.attributes.r),doc.attributes.a,doc.attributes.s);
            return;
         case "lv":
            CLogger.trace("CMPPlugin::accept: " + String(new Date()) + " > " + doc);
            this.onLeaveGame(doc);
            return;
         case "fp":
            this._sPath = doc.attributes.p;
            this.loadFiles();
            return;
         default:
            this.gamePacketReceiver(doc);
            return;
      }
   }
   function getFilesPath(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("fp");
      _loc3_.attributes.bid = this.sBID;
      _loc3_.attributes.c = this.rUser.clientID;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendJoin(bid, challenge, props)
   {
      var _loc6_ = new XML();
      var _loc4_ = _loc6_.createElement("jn");
      if(bid != null && bid != "0")
      {
         _loc4_.attributes.bid = bid;
      }
      if(challenge != null)
      {
         _loc4_.attributes.c = challenge;
      }
      var _loc3_;
      if(props != null)
      {
         _loc3_ = "";
         for(var _loc5_ in props)
         {
            if(props[_loc5_] != null)
            {
               _loc3_ = _loc3_ != "" ? _loc3_ + "|" + props[_loc5_] : props[_loc5_];
            }
         }
         if(_loc3_ != "")
         {
            _loc4_.attributes.pr = _loc3_;
         }
      }
      _loc6_.appendChild(_loc4_);
      CLogger.trace("CMPPlugin::sendJoin: " + String(new Date()) + " > " + _loc6_);
      this.send2server(_loc6_);
   }
   function sendReadyToGame(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("rp");
      _loc3_.attributes.bid = this.sBID;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendPlayAgain(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("pa");
      _loc3_.attributes.bid = this.sBID;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_);
   }
   function sendLeaveGame(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("lv");
      _loc3_.attributes.bid = this.sBID;
      _loc2_.appendChild(_loc3_);
      CLogger.trace("CMPPlugin::sendLeaveGame: " + String(new Date()) + " > " + _loc2_);
      this.send2server(_loc2_);
   }
   function sendTextMessage(newMsg)
   {
      if(newMsg == undefined || newMsg.length == 0)
      {
         return undefined;
      }
      var _loc4_ = new XML();
      var _loc3_ = _loc4_.createElement("ms");
      _loc3_.attributes.bid = this.sBID;
      _loc3_.attributes.m = newMsg;
      _loc4_.appendChild(_loc3_);
      this._rStage.chatContainer.chat.setDisable();
      _global.setTimeout(this._rStage.chatContainer.chat,"setEnable",1000,true);
      this.send2server(_loc4_);
   }
   function accept_jn(doc)
   {
      var _loc2_ = doc.attributes.r;
      if(!(_loc2_ != null && _loc2_ != "0"))
      {
         this.rApp.registerPlugin(this.sPID,doc.attributes.bid);
      }
      this.onJoin(doc);
   }
   function accept_ms(doc)
   {
      CLogger.trace("CMPPlugin::accept_ms: " + doc);
      var _loc4_ = doc.attributes.n;
      var _loc3_ = doc.attributes.m;
      this._rStage.chatContainer.chat.addMessage({nick:_loc4_,msg:_loc3_});
      this.onReceiveMsg(doc);
   }
   function onJoin(doc)
   {
   }
   function onReceiveMsg(doc)
   {
   }
   function onLeaveGame(doc)
   {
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
   function opponentJoin(doc)
   {
   }
   function loadChat(sChatSwf)
   {
      trace("loadChat" + this._rStage);
      var _loc4_ = this._sPath + sChatSwf;
      var _loc2_ = new MovieClipLoader();
      var _loc3_ = new Object();
      _loc3_.onLoadComplete = utils.delegate.DelegateX.create(this,this.chatLoadComplete);
      _loc2_.addListener(_loc3_);
      _loc2_.loadClip(_loc4_,this._rStage.chatContainer);
      this._rStage.chatContainer._lockroot = true;
   }
   function chatLoadComplete(Void)
   {
      trace("chatLoadComlete::" + this._rStage.chatContainer.chat.sendFunction + "   " + this._rStage + "  " + this._rStage.chatContainer);
      if(this._rStage.chatContainer.chat.sendFunction != null)
      {
         this._rStage.chatContainer.chat.sendFunction = utils.delegate.DelegateX.create(this,this.sendTextMessage);
      }
      else
      {
         _global.setTimeout(this,"chatLoadComplete",1000);
      }
   }
   function loadFiles(Void)
   {
   }
}
