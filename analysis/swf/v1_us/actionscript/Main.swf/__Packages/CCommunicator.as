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
      if(newVal != undefined)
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
      if(__msg == undefined)
      {
         return undefined;
      }
      fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><commands>" + __msg.toString() + "</commands>");
   }
   function sendMsg2Srv(__msg, __confirm)
   {
      if(__msg == undefined)
      {
         return undefined;
      }
      var _loc3_ = !(__confirm == null || __confirm < 0 || __confirm > 1) ? __confirm : 1;
      fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><netcommands installationid=\"" + this.owner.getInstId() + "\" userid=\"" + this.owner.User.getUserId() + "\" confirm=\"" + _loc3_ + "\">" + __msg.toString() + "</netcommands>");
   }
   function loadData(__user, __section)
   {
      if(__user == undefined || __section == undefined)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("load");
      _loc2_.attributes.name = __user;
      _loc2_.attributes.section = __section;
      _loc3_.appendChild(_loc2_);
      this.sendMsg(_loc3_);
   }
   function saveData(__user, __section, __data)
   {
      if(__data == undefined || __user == undefined || __section == undefined)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("save");
      _loc2_.attributes.name = __user;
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
   function createPlayer(__user, __pwd, __save, __hintQ, __hintA)
   {
      if(__user == undefined || __pwd == undefined)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("createuser");
      _loc2_.attributes.name = __user;
      _loc2_.attributes.password = __pwd;
      _loc2_.attributes.savepassword = __save;
      _loc2_.attributes.hintq = __hintQ;
      _loc2_.attributes.hinta = __hintA;
      _loc3_.appendChild(_loc2_);
      this.sendMsg(_loc3_);
   }
   function loginPlayer(__user, __pwd, __save)
   {
      if(__save == undefined || __user == undefined || __pwd == undefined)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("login");
      _loc2_.attributes.name = __user;
      _loc2_.attributes.password = __pwd;
      _loc2_.attributes.savepassword = __save;
      _loc3_.appendChild(_loc2_);
      this.sendMsg(_loc3_);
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
      CLogger.trace("UPDATE TYPE = " + __type);
      this.sendMsg(_loc2_);
   }
   function sendCancelUpdate(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("cancelupdate");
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
      _loc3_.attributes.name = __name;
      _loc2_.appendChild(_loc3_);
      this.sendMsg2Srv(_loc2_,1);
   }
   function sendSaveCrib(__name, __doc, __reg, __currCrib)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("savecrib");
      _loc2_.attributes.name = __name;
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
      _loc3_.attributes.name = __name;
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
   function saveOptions(__optionsXml)
   {
      utils.storages.CStaticStorage.setData("OPTIONS",__optionsXml);
      this.saveData("system","options",__optionsXml);
   }
}
