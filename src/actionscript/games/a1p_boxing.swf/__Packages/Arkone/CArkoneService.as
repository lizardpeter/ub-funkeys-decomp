class Arkone.CArkoneService extends XMLSocket
{
   function CArkoneService(a, s)
   {
      super();
      this.rApp = a;
      this.rUser = this.rApp.getUser();
      this.sSID = s.sid;
      this.sHost = s.host;
      this.nPort = s.port;
      this.sBinHost = s.bhost;
      this.nBinPort = s.bport;
      this.init();
   }
   function init(Void)
   {
      this.bReconnect = false;
      this.bOnline = false;
      this.nReconnectCnt = 0;
      this.nMaxReconnectCnt = 3;
      this.nRestartConnectionTimeout = 1000;
      this.nCheckConnectionTimeout = 30000;
      this.aMsgWait2Server = new Array();
      this.aServePlugins = new Array();
   }
   function reinit(s)
   {
      var _loc3_ = this.sHost != s.host || this.nPort != s.port;
      this.sSID = s.sid;
      this.sHost = s.host;
      this.nPort = s.port;
      this.sBinHost = s.bhost;
      this.nBinPort = s.bport;
      if(_loc3_)
      {
         this.disconnect();
         this.connect();
      }
   }
   function destroy(Void)
   {
      var _loc3_ = this.aServePlugins.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.aServePlugins[_loc2_].onDestroyService();
      }
      this.aServePlugins = new Array();
      this.disconnect();
   }
   function getServePlugins(Void)
   {
      return this.aServePlugins;
   }
   function setServePlugins(a)
   {
      this.aServePlugins = a.slice();
   }
   function connect(Void)
   {
      clearInterval(this.idtRestartConnection);
      if(this.bOnline)
      {
         return;
      }
      CLogger.trace("CArkoneService::connect: host=" + this.sHost + " port=" + this.nPort);
      this.bReconnect = true;
      System.security.allowDomain(this.sHost);
      super.connect(this.sHost, this.nPort);
   }
   function disconnect(Void)
   {
      CLogger.trace("CArkoneService::disconnect:");
      clearInterval(this.idtCheckConnection);
      clearInterval(this.idtRestartConnection);
      this.bReconnect = false;
      this.bOnline = false;
      this.onConnectStatus(this.bOnline);
      this.close();
   }
   function onXML(doc)
   {
      CLogger.trace("CArkoneService::onXML: doc=" + doc + "   time = [ " + this.getTime() + " ]");
      var _loc8_ = doc.childNodes.length;
      for(var _loc6_ = 0; _loc6_ < _loc8_; _loc6_++)
      {
         _loc3_ = doc.childNodes[_loc6_];
         _loc5_ = _loc3_.nodeName.toLowerCase();
         _loc4_ = _loc5_.substr(0, 1);
         if(_loc4_ == "h")
         {
            _loc7_ = _loc3_.childNodes.length;
            for(_loc2_ = 0; _loc2_ < _loc7_; _loc2_++)
            {
               this.rApp.send2plugin(_loc5_, _loc3_.childNodes[_loc2_]);
            }
         }
         else
         {
            _loc4_ = _loc5_.substr(0, 2);
            if(_loc4_ == "a_")
            {
               this.rApp.accept(_loc3_);
            }
            else if(_loc4_ == "u_")
            {
               this.rApp.send2plugin(_loc4_, _loc3_);
            }
            else
            {
               CLogger.trace("CArkoneService::UNKOWN MESSAGE: " + _loc3_);
            }
         }
      }
   }
   function onData(doc)
   {
      if(doc.substr(0, 1) == "<")
      {
         this.onXML(new XML(doc));
      }
      else
      {
         this.dataHandleMessage(doc);
      }
   }
   function onConnect(flag)
   {
      CLogger.trace("CArkoneService::onConnect: " + flag);
      this.bOnline = flag;
      if(this.bOnline)
      {
         this.nReconnectCnt = 0;
         this.rApp.login();
         this.sendWaitingMsg();
      }
      else
      {
         this.close();
         this.nReconnectCnt++;
         if(this.nReconnectCnt >= this.nMaxReconnectCnt)
         {
            this.runCheckConnectionProcess();
         }
         else
         {
            this.runRestartConnection();
         }
      }
      this.onConnectStatus(this.bOnline);
   }
   function onClose(Void)
   {
      CLogger.trace("CArkoneService::onClose:");
      this.bOnline = false;
      this.onConnectStatus(this.bOnline);
      this.runRestartConnection();
   }
   function runCheckConnectionProcess(Void)
   {
      clearInterval(this.idtCheckConnection);
      this.nReconnectCnt = 0;
      this.idtCheckConnection = setInterval(this, "runRestartConnection", this.nCheckConnectionTimeout);
   }
   function runRestartConnection(Void)
   {
      clearInterval(this.idtCheckConnection);
      clearInterval(this.idtRestartConnection);
      if(!this.bReconnect || this.bOnline)
      {
         return;
      }
      this.idtRestartConnection = setInterval(this, "connect", this.nRestartConnectionTimeout);
   }
   function send(doc, sPID, sBID) /*: 7 5 4 6 */
   {
      if(doc == "" || doc == null)
      {
         return;
      }
      var _loc3_ = doc;
      if(sPID != null)
      {
         _loc3_ += this.sSID + "|";
         _loc3_ += sPID + "|";
         _loc3_ += sPID + "|";
         _loc3_ += sBID == null ? "#" : sBID + "#";
      }
      CLogger.trace("  bOnline = " + this.bOnline + "  doc2send = " + _loc3_ + "   time = [ " + this.getTime() + " ]");
      if(this.bOnline)
      {
         super.send(_loc3_);
         return;
      }
      else
      {
         this.aMsgWait2Server.push(_loc3_);
         this.runRestartConnection();
      }
   }
   function sendWaitingMsg(Void)
   {
      if(!this.bOnline)
      {
         return;
      }
      var _loc4_ = this.aMsgWait2Server.length;
      for(var _loc3_ = 0; _loc3_ < _loc4_; _loc3_++)
      {
         super.send(this.aMsgWait2Server[_loc3_]);
      }
      this.aMsgWait2Server = new Array();
   }
   function dataHandleMessage(doc)
   {
   }
   function addPlugin(plugin)
   {
      CLogger.trace("CArkoneService::addPlugin: " + plugin.sPID);
      var _loc4_ = this.aServePlugins.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         if(this.aServePlugins[_loc2_].sPID == plugin.sPID && this.aServePlugins[_loc2_].sBID == plugin.sBID)
         {
            return;
         }
      }
      this.aServePlugins.push(plugin);
   }
   function removePlugin(plugin)
   {
      CLogger.trace("CArkoneService::removePlugin: " + plugin.sPID + "|" + plugin.sBID);
      var _loc4_ = this.aServePlugins.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         if(this.aServePlugins[_loc2_].sPID == plugin.sPID && this.aServePlugins[_loc2_].sBID == plugin.sBID)
         {
            this.aServePlugins.splice(_loc2_, 1);
            break;
         }
      }
   }
   function onConnectStatus(connected)
   {
      var _loc3_ = this.aServePlugins.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.aServePlugins[_loc2_].onConnectService(connected);
      }
      if(this == this.rApp.rService)
      {
         if(!connected)
         {
            this.rUser.logged = false;
         }
         this.rApp.onConnectStatus(connected);
      }
   }
   function getTime(Void)
   {
      var _loc1_ = new Date();
      return _loc1_.getHours().toString() + ":" + _loc1_.getMinutes().toString() + ":" + _loc1_.getSeconds().toString() + "." + _loc1_.getMilliseconds().toString();
   }
}
