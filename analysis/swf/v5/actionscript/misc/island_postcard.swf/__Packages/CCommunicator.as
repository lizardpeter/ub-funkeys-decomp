class CCommunicator
{
   var READY_TO_RECEIVE_xml;
   var messages_array;
   var owner;
   function CCommunicator(__root)
   {
      this.owner = __root;
      this.READY_TO_RECEIVE_xml = new XML("<readytoreceive/>");
   }
   function onMsgReceive(prop, oldVal, newVal, __owner)
   {
      var _loc3_;
      if(newVal != null)
      {
         _loc3_ = new XML(newVal);
         this.messages_array.push(_loc3_);
         __owner.sendMsg(__owner.READY_TO_RECEIVE_xml);
         if(!__owner.isLoaded())
         {
            __owner.onFormLoadData();
         }
      }
      return newVal;
   }
   function sendMsg(__msg)
   {
      if(__msg == null)
      {
         return undefined;
      }
      fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><commands>" + __msg.toString() + "</commands>");
   }
   function sendMsg2Srv(__msg, __confirm)
   {
      if(__msg == null)
      {
         return undefined;
      }
      var _loc3_ = !(__confirm == null || __confirm < 0 || __confirm > 1) ? __confirm : 1;
      fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><netcommands installationid=\"" + this.owner.getInstId() + "\" userid=\"" + this.owner.User.getUserId() + "\" confirm=\"" + _loc3_ + "\">" + __msg.toString() + "</netcommands>");
   }
   function loadData(__user, __section)
   {
      CLogger.trace("Comm::loadData: " + __user + " " + __section);
      if(__user == null || __section == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("load");
      _loc2_.attributes.name = escape(__user);
      _loc2_.attributes.section = __section;
      _loc3_.appendChild(_loc2_);
      this.sendMsg(_loc3_);
   }
   function saveData(__user, __section, __data)
   {
      if(__data == null || __user == null || __section == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("save");
      _loc2_.attributes.name = escape(__user);
      _loc2_.attributes.section = __section;
      _loc2_.appendChild(__data);
      _loc3_.appendChild(_loc2_);
      this.sendMsg(_loc3_);
   }
   function openDialog(__type, __loc)
   {
      if(__type == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("opendialog");
      _loc2_.attributes.type = __type;
      _loc2_.attributes.loc = __loc;
      _loc3_.appendChild(_loc2_);
      this.sendMsg(_loc3_);
   }
   function createPlayer(_data)
   {
      CLogger.trace("Comm::createPlayer:" + _data.name);
      if(_data == null || _data.name == null || _data.password == null)
      {
         return undefined;
      }
      var _loc4_ = new XML();
      var _loc3_ = _loc4_.createElement("createuser");
      _loc3_.attributes.name = escape(_data.name);
      _loc3_.attributes.password = escape(_data.password);
      _loc3_.attributes.savepassword = _data.savepassword;
      _loc3_.attributes.hintq = escape(_data.hintQ);
      _loc3_.attributes.hinta = escape(_data.hintA);
      _loc3_.attributes.gname = escape(_data.gname);
      _loc4_.appendChild(_loc3_);
      this.sendMsg(_loc4_);
   }
   function saveUsers(Void)
   {
      var _loc4_ = new XML();
      var _loc5_ = _loc4_.createElement("users");
      var _loc6_ = this.owner.users_array.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         if(this.owner.users_array[_loc2_].data != null && this.owner.users_array[_loc2_].data.name != "")
         {
            _loc3_ = _loc4_.createElement("user");
            _loc3_.attributes.name = escape(this.owner.users_array[_loc2_].data.name.toUpperCase());
            _loc3_.attributes.password = escape(this.owner.users_array[_loc2_].data.password.toUpperCase());
            _loc3_.attributes.savepassword = this.owner.users_array[_loc2_].data.savepassword;
            _loc3_.attributes.hintq = escape(this.owner.users_array[_loc2_].data.hintQ.toUpperCase());
            _loc3_.attributes.hinta = escape(this.owner.users_array[_loc2_].data.hintA.toUpperCase());
            _loc3_.attributes.gname = escape(this.owner.users_array[_loc2_].data.gname.toUpperCase());
            _loc5_.appendChild(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc4_.appendChild(_loc5_);
      this.saveData("system","users",_loc4_);
   }
   function sendLoaded(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("loaded");
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
   }
   function sendFullScreen(__flag)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("fullscreen");
      _loc3_.attributes.state = __flag;
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
   }
   function sendRadicaClose(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("radicaclose");
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
   }
   function sendWindowClose(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("windowclose");
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
   }
   function sendCheckUpdate(__type)
   {
      utils.storages.CStaticStorage.setData("update_type",__type);
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("checkupdate");
      _loc3_.attributes.type = __type;
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
   }
   function sendCancelCheckUpdate(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("terminatecheck");
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
   }
   function sendCancelUpdate(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("terminateload");
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
   }
   function sendLoadUpdate(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("loadupdate");
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
   }
   function sendRegisterCrib(__name)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("registercrib");
      _loc3_.attributes.name = escape(__name);
      _loc2_.appendChild(_loc3_);
      this.sendMsg2Srv(_loc2_,1);
   }
   function sendSaveCrib(__name, __doc, __reg, __currCrib)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("savecrib");
      _loc2_.attributes.name = escape(__name);
      _loc2_.attributes.currCrib = __currCrib;
      _loc2_.attributes.register = __reg;
      _loc2_.appendChild(__doc);
      _loc3_.appendChild(_loc2_);
      this.sendMsg2Srv(_loc3_,1);
   }
   function sendLoadCrib(__name)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("loadcrib");
      _loc3_.attributes.name = escape(__name);
      _loc2_.appendChild(_loc3_);
      this.sendMsg2Srv(_loc2_,1);
   }
   function sendStatistics(__doc)
   {
      CLogger.trace("Comm::sendStatistics: " + __doc);
      var _loc2_ = new XML();
      _loc2_.appendChild(__doc);
      this.sendMsg2Srv(_loc2_,0);
   }
   function sendPing(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("ping");
      _loc2_.appendChild(_loc3_);
      this.sendMsg2Srv(_loc2_,1);
   }
   function sendEmail(__adress, __id, __subj, __body, __cost)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("postcard");
      _loc2_.attributes.from = "";
      _loc2_.attributes.id = __id;
      _loc2_.attributes.to = __adress;
      _loc2_.attributes.subject = __subj;
      _loc2_.attributes.body = __body;
      _loc2_.attributes.cost = __cost;
      _loc3_.appendChild(_loc2_);
      this.sendMsg2Srv(_loc3_,1);
   }
   function saveOptions(__optionsXml)
   {
      utils.storages.CStaticStorage.setData("OPTIONS",__optionsXml);
      this.saveData("system","options",__optionsXml);
   }
   function sendOpenURL(oParams)
   {
      var _loc5_ = new XML();
      var _loc3_ = _loc5_.createElement("openurl");
      for(var _loc4_ in oParams)
      {
         _loc3_.attributes[_loc4_] = oParams[_loc4_];
      }
      _loc5_.appendChild(_loc3_);
      CLogger.trace("Comm::sendOpenURL: " + _loc5_);
      this.sendMsg(_loc5_,1);
   }
}
