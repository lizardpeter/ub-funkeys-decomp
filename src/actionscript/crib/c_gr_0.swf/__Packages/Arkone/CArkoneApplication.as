class Arkone.CArkoneApplication
{
   function CArkoneApplication(owner)
   {
      this._mcStage = owner;
      this.init();
   }
   function init(Void) /*: 7 0 */
   {
      this.bDebugMode = false;
      this.oUser = new Object({userId: "", login: "", password: "", guest: 1, logged: false});
      this.aPluginList = new Array();
      this.aNewPluginList = new Array();
      this.aMsgWait2Server = new Array();
      this.aServiceList = new Array();
      this.nPingTimeout = 10;
   }
   function destroy(Void)
   {
      for(var _loc2_ in this.aPluginList)
      {
         this.removePlugin(this.aPluginList[_loc2_]);
      }
      var _loc3_ = this.aNewPluginList.length;
      for(_loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.aNewPluginList[_loc2_].destroy();
      }
      _loc3_ = this.aServiceList.length;
      for(_loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.aServiceList[_loc2_].destroy();
      }
   }
   function setUser(u)
   {
      for(var _loc3_ in u)
      {
         this.oUser[_loc3_] = u[_loc3_];
      }
   }
   function getUser()
   {
      return this.oUser;
   }
   function set Stage(mcStage)
   {
      this._mcStage = mcStage;
   }
   function get Stage()
   {
      return this._mcStage;
   }
   function set port(p)
   {
      this.nPort = p;
   }
   function set ip(IP)
   {
      this.sIP = IP;
   }
   function get port()
   {
      return this.nPort;
   }
   function get ip()
   {
      return this.sIP;
   }
   function connect(Void) /*: 5 0 */
   {
      CLogger.trace("CArkoneApplication::connect: ");
      if(this.sIP == null || this.nPort == null)
      {
         return;
      }
      if(this.rService == null)
      {
         this.rService = this.createService({sid: "0", host: this.sIP, port: this.nPort});
      }
      if(!this.rService.bOnline)
      {
         this.rService.connect();
      }
   }
   function disconnect(Void)
   {
      CLogger.trace("CArkoneApplication::disconnect: ");
      if(this.rService != null)
      {
         this.rService.disconnect();
      }
   }
   function login(Void)
   {
      this.oUser.guest == 1 ? this.sendLoginGuestRequest() : this.sendLoginUserRequest();
   }
   function accept(doc)
   {
      if(doc == null)
      {
         return;
      }
      var _loc3_ = doc.nodeName.toLowerCase();
      switch(_loc3_)
      {
         case "a_lru":
            this.accept_lru(doc);
            break;
         case "a_lgu":
            this.accept_lgu(doc);
            break;
         case "a_gsd":
            this.accept_gsd(doc);
            break;
         case "a_gpd":
            this.accept_gpd(doc);
            break;
         case "a_gsl":
            this.accept_gsl(doc);
            break;
         case "a_gfl":
            this.accept_gfl(doc);
            break;
         case "a_alo":
            this.accept_alo(doc);
            break;
      }
   }
   function send2server(doc)
   {
      if(doc == null || doc == "")
      {
         return;
      }
      var _loc2_ = this.rService == null ? this.getOnlineService() : this.rService;
      if(_loc2_ != null)
      {
         _loc2_.send(doc);
      }
      else
      {
         this.aMsgWait2Server.push(doc);
      }
   }
   function sendWaitingMsg(Void)
   {
      var _loc4_ = this.aMsgWait2Server.length;
      var _loc3_ = this.rService == null ? this.getOnlineService() : this.rService;
      if(_loc3_ != null)
      {
         for(_loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
         {
            _loc3_.send(this.aMsgWait2Server[_loc2_]);
         }
         this.aMsgWait2Server = new Array();
      }
   }
   function send2plugin(handler, doc)
   {
      if(this.aPluginList[handler] != null)
      {
         this.aPluginList[handler].accept(doc);
      }
      else
      {
         this.send2newplugin(handler, doc);
      }
   }
   function send2newplugin(handler, doc) /*: 6 5 4 */
   {
      var _loc3_ = this.aNewPluginList.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.aNewPluginList[_loc2_].sHandler == handler)
         {
            this.aNewPluginList[_loc2_].accept(doc);
            break;
         }
      }
   }
   function sendLoginUserRequest(Void)
   {
      CLogger.trace("CArkoneApplication::SendLoginUserRequest: login=" + this.oUser.login + " pwd=" + this.oUser.password);
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("a_lru");
      _loc2_.attributes.n = this.oUser.login;
      _loc2_.attributes.p = this.oUser.password;
      _loc2_.attributes.l = "1";
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_.toString());
   }
   function sendLoginGuestRequest(Void)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("a_lgu");
      _loc2_.attributes.c = this.oUser.clientID == null ? "" : this.oUser.clientID;
      _loc2_.attributes.a = this.oUser.affiliateID == null ? "" : this.oUser.affiliateID;
      _loc2_.attributes.d = this.oUser.adID == null ? "" : this.oUser.adID;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_.toString());
   }
   function sendPluginDetailsRequest(pid)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("a_gpd");
      _loc3_.attributes.p = pid;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_.toString());
   }
   function sendServiceDetailsRequest(sid)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("a_gsd");
      _loc3_.attributes.s = sid;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_.toString());
   }
   function sendServiceListRequest(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("a_gsl");
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_.toString());
   }
   function sendFileListRequest(Void)
   {
      trace("SendFileListRequest");
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("a_gfl");
      _loc3_.attributes.c = this.oUser.clientID;
      _loc2_.appendChild(_loc3_);
      this.send2server(_loc2_.toString());
   }
   function addPlugin(plugin)
   {
      if(plugin == null)
      {
         return;
      }
      if(plugin.sHandler == "h" && plugin.sBID == "0")
      {
         plugin.sHandler = plugin.sHandler + plugin.sPID + "_" + plugin.sBID;
         this.aNewPluginList.push(plugin);
      }
      else
      {
         this.aPluginList[plugin.sHandler] = plugin;
      }
      plugin.setPingTimeout(this.nPingTimeout);
   }
   function removePlugin(plugin)
   {
      if(this.aPluginList[plugin.sHandler] != null)
      {
         this.aPluginList[plugin.sHandler].rService.removePlugin(this.aPluginList[plugin.sHandler]);
         this.aPluginList[plugin.sHandler].destroy();
         _loc4_ = delete this.aPluginList[plugin.sHandler];
         return;
      }
      var _loc5_ = this.aNewPluginList.length;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         if(this.aNewPluginList[_loc2_].sPID == plugin.sPID && this.aNewPluginList[_loc2_].sBID == plugin.sBID)
         {
            this.aNewPluginList[_loc2_].rService.removePlugin(this.aNewPluginList[_loc2_]);
            this.aNewPluginList[_loc2_].destroy();
            _loc4_ = delete this.aNewPluginList[_loc2_];
            this.aNewPluginList.splice(_loc2_, 1);
            return;
         }
      }
   }
   function getPlugin(handler)
   {
      return this.aPluginList[handler];
   }
   function registerPlugin(pid, bid)
   {
      if(pid == null || bid == null)
      {
         return;
      }
      var _loc5_ = this.aNewPluginList.length;
      for(var _loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         if(this.aNewPluginList[_loc2_].sPID == pid && this.aNewPluginList[_loc2_].sBID == "0")
         {
            this.aNewPluginList[_loc2_].sBID = bid;
            _loc4_ = this.aNewPluginList[_loc2_].sHandler.charAt(0);
            if(_loc4_ == "h")
            {
               _loc3_ = "h" + this.aNewPluginList[_loc2_].sPID + "_" + this.aNewPluginList[_loc2_].sBID;
            }
            if(_loc3_ != null)
            {
               this.aPluginList[_loc3_] = this.aNewPluginList[_loc2_];
               this.aPluginList[_loc3_].sHandler = _loc3_;
               this.aPluginList[_loc3_].onRegister();
               this.aNewPluginList.splice(_loc2_, 1);
            }
         }
      }
   }
   function createService(s)
   {
      var _loc2_ = this.getService(s.sid);
      if(_loc2_ == null)
      {
         _loc2_ = new Arkone.CArkoneService(this, s);
         this.aServiceList.push(_loc2_);
         this.sendWaitingMsg();
      }
      return _loc2_;
   }
   function removeService(sid)
   {
      var _loc3_ = this.aServiceList.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.aServiceList[_loc2_].sSID == sid)
         {
            this.aServiceList[_loc2_].destroy();
            this.aServiceList.splice(_loc2_, 1);
            return;
         }
      }
   }
   function getService(sid)
   {
      var _loc3_ = this.aServiceList.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.aServiceList[_loc2_].sSID == sid)
         {
            return this.aServiceList[_loc2_];
         }
      }
   }
   function getOnlineService(Void)
   {
      var _loc3_ = this.aServiceList.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this.aServiceList[_loc2_].bOnline)
         {
            return this.aServiceList[_loc2_];
         }
      }
   }
   function isConnected(Void)
   {
      return this.rService != null && this.rService.bOnline;
   }
   function setPingTimeout(t)
   {
      this.nPingTimeout = t;
      for(var _loc2_ in this.aPluginList)
      {
         this.aPluginList[_loc2_].setPingTimeout(this.nPingTimeout);
      }
      var _loc3_ = this.aNewPluginList.length;
      for(_loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.aNewPluginList[_loc2_].setPingTimeout(this.nPingTimeout);
      }
   }
   function onLoggedIn(Void)
   {
      for(var _loc2_ in this.aPluginList)
      {
         this.aPluginList[_loc2_].onLoggedIn();
      }
      var _loc3_ = this.aNewPluginList.length;
      for(_loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.aNewPluginList[_loc2_].onLoggedIn();
      }
   }
   function accept_lgu(doc)
   {
      var _loc3_ = doc.attributes.r;
      switch(_loc3_)
      {
         case "0":
            this.oUser.userId = doc.attributes.u;
            this.oUser.login = doc.attributes.n;
            this.oUser.password = doc.attributes.p;
            this.oUser.logged = true;
            this.onLoggedIn();
            _loc4_ = doc.attributes.s;
            if(this.rService != null && this.rService.sSID == "0")
            {
               this.rService.sSID = _loc4_;
               this.sendServiceDetailsRequest(_loc4_);
            }
            break;
         case "1":
            break;
         case "2":
            break;
         case "3":
            break;
         case "4":
            break;
         case "5":
            break;
      }
      if(_loc3_ != "0")
      {
         this.oUser.logged = false;
         this.disconnect();
      }
      this.onUserLogin(doc);
   }
   function accept_lru(doc)
   {
      CLogger.trace("CArkoneApplication::accept_lru: " + doc);
      var _loc3_ = doc.attributes.r;
      switch(_loc3_)
      {
         case "0":
            this.oUser.userId = doc.attributes.u;
            this.oUser.logged = true;
            this.onLoggedIn();
            _loc4_ = doc.attributes.s;
            if(this.rService != null && this.rService.sSID == "0")
            {
               this.rService.sSID = _loc4_;
               this.sendServiceDetailsRequest(_loc4_);
            }
            break;
         case "1":
            break;
         case "2":
            break;
         case "3":
            break;
         case "4":
            break;
         case "5":
            break;
      }
      if(_loc3_ != "0")
      {
         this.oUser.logged = false;
         this.disconnect();
      }
      this.onUserLogin(doc);
   }
   function accept_gsl(doc)
   {
      var _loc9_ = doc.childNodes.length;
      for(var _loc3_ = 0; _loc3_ < _loc9_; _loc3_++)
      {
         _loc2_ = doc.childNodes[_loc3_];
         _loc7_ = _loc2_.attributes.xi;
         _loc5_ = _loc2_.attributes.xp;
         _loc4_ = _loc2_.attributes.bi;
         _loc8_ = _loc2_.attributes.bp;
         _loc6_ = _loc2_.attributes.id;
         if(this.getService(_loc6_) == null)
         {
            this.createService(new Object({sid: _loc6_, host: _loc7_, port: _loc5_, bhost: _loc4_, bport: _loc8_}));
         }
      }
      this.onGetServiceList(doc);
   }
   function accept_gpd(doc)
   {
      CLogger.trace("CArkoneApplication::accept_gpd: " + doc);
      var _loc11_ = doc.attributes.xi;
      var _loc9_ = doc.attributes.xp;
      var _loc8_ = doc.attributes.bi;
      var _loc12_ = doc.attributes.bp;
      var _loc10_ = doc.attributes.s;
      var _loc4_ = doc.attributes.p;
      var _loc7_ = _loc9_ != null && !isNaN(parseInt(_loc9_)) && parseInt(_loc9_) > 0;
      if(_loc7_)
      {
         _loc3_ = this.getService(_loc10_);
         if(_loc3_ == null)
         {
            _loc3_ = this.createService(new Object({sid: _loc10_, host: _loc11_, port: _loc9_, bhost: _loc8_, bport: _loc12_}));
            _loc3_.connect();
         }
      }
      for(var _loc2_ in this.aPluginList)
      {
         if(this.aPluginList[_loc2_] != null && this.aPluginList[_loc2_].sPID == _loc4_)
         {
            this.aPluginList[_loc2_].setService(_loc3_);
         }
      }
      var _loc5_ = this.aNewPluginList.length;
      for(_loc2_ = 0; _loc2_ < _loc5_; _loc2_++)
      {
         if(this.aNewPluginList[_loc2_].sPID == _loc4_)
         {
            this.aNewPluginList[_loc2_].setService(_loc3_);
         }
      }
      this.onGetPluginDetailes(doc);
   }
   function accept_gsd(doc)
   {
      var _loc7_ = doc.attributes.xi;
      var _loc5_ = doc.attributes.xp;
      var _loc4_ = doc.attributes.bi;
      var _loc8_ = doc.attributes.bp;
      var _loc6_ = doc.attributes.s;
      var _loc3_ = this.getService(_loc6_);
      if(_loc3_ != null)
      {
         _loc3_.reinit({sid: _loc6_, host: _loc7_, port: _loc5_, bhost: _loc4_, bport: _loc8_});
      }
      else
      {
         _loc3_ = this.createService(new Object({sid: _loc6_, host: _loc7_, port: _loc5_, bhost: _loc4_, bport: _loc8_}));
      }
      this.onGetServiceDetailes(doc);
   }
   function accept_gfl(doc) /*: 12 10 */
   {
      this.sURL = doc.attributes.url;
      var _loc11_ = doc.childNodes.length;
      this.aFileList = new Array();
      for(var _loc3_ = 0; _loc3_ < _loc11_; _loc3_++)
      {
         _loc2_ = doc.childNodes[_loc3_];
         this.aFileList.push({fileName: _loc2_.attributes.n, pluginID: _loc2_.attributes.p, typeModule: _loc2_.attributes.t, displayImmediately: _loc2_.attributes.d, popUp: _loc2_.attributes.o, closeable: _loc2_.attributes.c});
      }
      this.onFileListRecieve(doc);
   }
   function accept_gcl(doc)
   {
   }
   function accept_alo(doc)
   {
      this.onAnotherLogin(doc);
   }
   function accept_gwl(doc)
   {
   }
   function accept_gul(doc)
   {
   }
   function onUserLogin(doc)
   {
   }
   function onConnectStatus(connected)
   {
   }
   function onFileListRecieve(doc)
   {
   }
   function onAnotherLogin(doc)
   {
   }
   function onGetServiceList(doc)
   {
   }
   function onGetPluginDetailes(doc)
   {
   }
   function onGetServiceDetailes(doc)
   {
   }
}
