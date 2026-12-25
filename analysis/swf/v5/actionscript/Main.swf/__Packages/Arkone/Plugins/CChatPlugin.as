class Arkone.Plugins.CChatPlugin extends Arkone.CArkonePlugin
{
   var rApp;
   var rUser;
   var sBID;
   var sPID;
   function CChatPlugin(a, handler, pid, bid)
   {
      super(a,handler,pid,bid);
   }
   function initialize(Void)
   {
   }
   function accept(doc)
   {
      if(doc == null)
      {
         return undefined;
      }
      var _loc3_ = doc.nodeName.toLowerCase();
      switch(_loc3_)
      {
         case "jn":
            this.accept_jn(doc);
            break;
         case "pj":
            this.accept_pj(doc);
            break;
         case "ms":
            this.accept_ms(doc);
            break;
         case "pd":
            this.accept_pd(doc);
            break;
         case "of":
            this.accept_of(doc);
            break;
         case "on":
            this.accept_on(doc);
            break;
         case "se":
            this.accept_se(doc);
            break;
         case "cr":
            this.accept_cr(doc);
            break;
         case "cd":
            this.accept_cd(doc);
            break;
         case "cp":
            this.accept_cp(doc);
            break;
         case "ko":
            this.accept_ko(doc);
            break;
         case "p":
            this.accept_ping(doc);
         default:
            return;
      }
   }
   function sendChatMsg(msg, room_type)
   {
      if(msg == null || msg == "")
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("ms");
      _loc2_.attributes.m = msg;
      _loc2_.attributes.t = room_type;
      _loc2_.attributes.id = this.sBID;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_);
   }
   function sendJoinRoom(room_type, room_id)
   {
      var _loc4_ = new XML();
      var _loc3_ = _loc4_.createElement("jn");
      _loc3_.attributes.t = room_type;
      room_id == null ? "" : (_loc3_.attributes.id = room_id);
      var _loc2_ = _loc4_.createElement("pr");
      _loc2_.attributes.n = this.rUser.login;
      _loc2_.attributes.uid = this.rUser.userId;
      _loc2_.attributes.f = this.rUser.av;
      _loc2_.attributes.dl = this.rUser.dl;
      _loc3_.appendChild(_loc2_);
      _loc4_.appendChild(_loc3_);
      this.send2server(_loc4_.firstChild);
   }
   function sendCreateRoom(room_type, crib_xml)
   {
      var _loc3_ = new XML();
      var _loc4_ = _loc3_.createElement("cr");
      _loc4_.attributes.t = room_type;
      var _loc2_ = _loc3_.createElement("pr");
      _loc2_.attributes.n = this.rUser.login;
      _loc2_.attributes.uid = this.rUser.userId;
      _loc2_.attributes.f = this.rUser.av;
      _loc2_.attributes.dl = this.rUser.dl;
      if(crib_xml != null)
      {
         _loc2_.appendChild(crib_xml);
      }
      _loc4_.appendChild(_loc2_);
      _loc3_.appendChild(_loc4_);
      this.send2server(_loc3_.firstChild);
   }
   function sendLeaveRoom(room_type)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("lv");
      _loc2_.attributes.t = room_type;
      _loc2_.attributes.id = this.sBID;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_.firstChild);
   }
   function sendEvent(events, room_type)
   {
      if(events.length == 0)
      {
         return undefined;
      }
      var _loc5_ = new XML();
      var _loc4_ = _loc5_.createElement("se");
      _loc4_.attributes.t = room_type;
      _loc4_.attributes.id = this.sBID;
      var _loc2_ = 0;
      while(_loc2_ < events.length)
      {
         _loc4_.appendChild(events[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      _loc5_.appendChild(_loc4_);
      this.send2server(_loc5_.firstChild);
   }
   function sendChangeProperties(room_type)
   {
      var _loc4_ = new XML();
      var _loc3_ = _loc4_.createElement("cp");
      _loc3_.attributes.t = room_type;
      _loc3_.attributes.id = this.sBID;
      var _loc2_ = _loc4_.createElement("pr");
      _loc2_.attributes.n = this.rUser.login;
      _loc2_.attributes.uid = this.rUser.userId;
      _loc2_.attributes.f = this.rUser.av;
      _loc2_.attributes.dl = this.rUser.dl;
      _loc3_.appendChild(_loc2_);
      _loc4_.appendChild(_loc3_);
      this.send2server(_loc4_.firstChild);
   }
   function sendKickOutFromCrib(room_type, _uid)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("ko");
      _loc2_.attributes.t = room_type;
      _loc2_.attributes.id = this.sBID;
      _loc2_.attributes.u = _uid;
      _loc3_.appendChild(_loc2_);
      this.send2server(_loc3_.firstChild);
   }
   function accept_ping(doc)
   {
      var _loc2_ = doc.attributes.t;
      if(_loc2_ != null)
      {
         this.setPingTimeout(Number(_loc2_));
      }
   }
   function accept_jn(doc)
   {
      var _loc2_ = doc.attributes.r;
      if(_loc2_ == "0")
      {
         this.rApp.registerPlugin(this.sPID,doc.attributes.id);
      }
      this.onJoin(doc);
   }
   function accept_pj(doc)
   {
      this.onReceivePlayerList(doc);
   }
   function accept_ms(doc)
   {
      this.onReceiveMsg(doc);
   }
   function accept_pd(doc)
   {
      this.onReceivePlayerRemove(doc);
   }
   function accept_on(doc)
   {
      this.onReceivePlayerConnected(doc);
   }
   function accept_of(doc)
   {
      this.onReceivePlayerDisconnected(doc);
   }
   function accept_se(doc)
   {
      this.onReceiveSpecialEvent(doc);
   }
   function accept_cr(doc)
   {
      this.rApp.registerPlugin(this.sPID,doc.attributes.id);
      this.onReceiveCreateRoom(doc);
   }
   function accept_cd(doc)
   {
      this.onReceiveCreatorLeaveCrib(doc);
   }
   function accept_cp(doc)
   {
      this.onReceivePlayerProperties(doc);
   }
   function accept_ko(doc)
   {
      this.onReceiveKickOutPlayer(doc);
   }
   function onJoin(doc)
   {
   }
   function onReceivePlayerList(doc)
   {
      var _loc6_ = doc.childNodes.length;
      var _loc2_ = 0;
      var _loc1_;
      var _loc4_;
      var _loc5_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc1_ = doc.childNodes[_loc2_];
         _loc4_ = _loc1_.attributes.f;
         _loc5_ = _loc1_.attributes.uid;
         _loc3_ = _loc1_.attributes.n;
         _loc2_ = _loc2_ + 1;
      }
   }
   function onReceiveMsg(doc)
   {
      var _loc1_ = doc.attributes.n;
      var _loc3_ = doc.attributes.m;
   }
   function onReceivePlayerRemove(doc)
   {
   }
   function onReceivePlayerConnected(doc)
   {
   }
   function onReceivePlayerDisconnected(doc)
   {
   }
   function onReceiveSpecialEvent(doc)
   {
   }
   function onReceivePlayerProperties(doc)
   {
   }
   function onReceiveCreateRoom(doc)
   {
   }
   function onReceiveKickOutPlayer(doc)
   {
   }
   function onReceiveCreatorLeaveCrib(doc)
   {
   }
}
