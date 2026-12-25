class Arkone.CArkonePlugin
{
   var aMsgWait2Server;
   var nNextPing;
   var nPingTimeout;
   var rApp;
   var rService;
   var rUser;
   var sBID;
   var sHandler;
   var sPID;
   var sPing;
   function CArkonePlugin(a, handler, pid, bid)
   {
      this.rApp = a;
      this.rUser = this.rApp.getUser();
      this.sPID = pid;
      this.sHandler = !(handler == null || handler == "") ? handler : "h";
      this.sBID = !(bid == null || bid == "") ? bid : "0";
      this.aMsgWait2Server = new Array();
      this.rApp.sendPluginDetailsRequest(this.sPID);
      this.nPingTimeout = 0;
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("p");
      _loc2_.appendChild(_loc3_);
      this.sPing = _loc2_.toString();
      this.initialize();
   }
   function initialize(Void)
   {
   }
   function destroy(Void)
   {
      _global.clearTimeout(this.nNextPing);
   }
   function setPingTimeout(t)
   {
      CLogger.trace("CArkonePlugin::setPingTimeout: " + t);
      if(isNaN(t))
      {
         return undefined;
      }
      this.nPingTimeout = t;
      this.resetPing();
   }
   function resetPing(Void)
   {
      _global.clearTimeout(this.nNextPing);
      if(this.nPingTimeout > 0)
      {
         this.nNextPing = _global.setTimeout(this,"sendPing",this.nPingTimeout * 1000);
      }
   }
   function onDestroyService(Void)
   {
      this.rService = null;
   }
   function setService(srv)
   {
      CLogger.trace("CArkonePlugin::setService: " + srv);
      this.rService = srv;
      if(this.rService != null)
      {
         this.rService.addPlugin(this);
         this.sendWaitingMsg();
      }
   }
   function getService(Void)
   {
      return this.rService;
   }
   function isConnected(Void)
   {
      return this.rService.bOnline;
   }
   function send2server(doc)
   {
      CLogger.trace("++CArkonePlugin::send2server: " + doc + "|" + this.sPID + "|" + this.sBID);
      if(this.rService != null)
      {
         this.rService.send(doc.toString(),this.sPID,this.sBID);
         this.resetPing();
      }
      else
      {
         this.aMsgWait2Server.push(doc.toString());
      }
   }
   function sendWaitingMsg(Void)
   {
      var _loc3_ = this.aMsgWait2Server.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.rService.send(this.aMsgWait2Server[_loc2_],this.sPID,this.sBID);
         _loc2_ = _loc2_ + 1;
      }
      this.aMsgWait2Server = new Array();
      this.resetPing();
   }
   function send2plugin(doc)
   {
   }
   function sendPing(Void)
   {
      CLogger.trace("CArkonePlugin::sendPing: ==========>> " + getTimer());
      if(this.rService != null && this.rService.bOnline)
      {
         this.rService.send(this.sPing,this.sPID,this.sBID);
      }
      this.resetPing();
   }
   function accept(doc)
   {
   }
   function onConnectService(connected)
   {
   }
   function onRegister(Void)
   {
   }
   function onLoggedIn(Void)
   {
   }
}
