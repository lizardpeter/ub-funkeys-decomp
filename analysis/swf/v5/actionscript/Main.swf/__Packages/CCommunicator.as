class CCommunicator
{
   var READY_TO_RECEIVE_xml;
   var commUgg_cls;
   var lc_send;
   var messages_array;
   var owner;
   var popupMng_mc;
   function CCommunicator(__owner)
   {
      this.owner = __owner;
      this.lc_send = new LocalConnection();
      this.READY_TO_RECEIVE_xml = new XML("<readytoreceive/>");
      this.popupMng_mc = this.owner.popupMng_mc;
      this.commUgg_cls = new connect.CCommUgg(this);
   }
   function onMsgReceive(prop, oldVal, newVal, __owner)
   {
      this.owner = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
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
      if(__msg.childNodes[0].nodeName == "as3_transit")
      {
         this.sendViaLC("channelAS2send","commandFromAS2",__msg.toString());
      }
      else
      {
         fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><commands>" + __msg.toString() + "</commands>");
      }
   }
   function sendMsg2Srv(__msg, __confirm, __host)
   {
      if(__msg == null)
      {
         return undefined;
      }
      this.owner = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      var _loc3_ = !(__confirm == null || __confirm < 0 || __confirm > 1) ? __confirm : 1;
      var _loc4_ = __host != null ? __host : "";
      fscommand("SendMsg","<?xml version=\"1.0\" encoding=\"UTF-8\"?><netcommands installationid=\"" + this.owner.getInstId() + "\" userid=\"" + this.owner.User.getUserId() + "\" name=\"" + this.owner.User.getName() + "\" pass=\"" + this.owner.User.getPwd() + "\" h=\"" + _loc4_ + "\" confirm=\"" + _loc3_ + "\">" + __msg.toString() + "</netcommands>");
   }
   function sendViaLC(call_id, method, str)
   {
      var _loc3_ = 39000;
      str = escape(str);
      this.lc_send.send(call_id,"getReady");
      var _loc5_ = Math.ceil(str.length / _loc3_);
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         this.lc_send.send(call_id,"transferData",str.substr(_loc3_ * _loc2_,_loc3_));
         _loc2_ = _loc2_ + 1;
      }
      this.lc_send.send(call_id,"callMethodAS3");
   }
   function loadData(__user, __section, __folder)
   {
      if(__user == null || __section == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("load");
      _loc2_.attributes.name = escape(__user) + (__folder == null ? "" : "/" + escape(__folder));
      _loc2_.attributes.section = __section;
      _loc3_.appendChild(_loc2_);
      this.sendMsg(_loc3_);
   }
   function saveData(__user, __section, __data, __folder)
   {
      if(__data == null || __user == null || __section == null)
      {
         return undefined;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("save");
      _loc2_.attributes.name = escape(__user) + (__folder == null ? "" : "/" + escape(__folder));
      _loc2_.attributes.section = __section;
      _loc2_.appendChild(__data);
      _loc3_.appendChild(_loc2_);
      this.sendMsg(_loc3_);
   }
   function delFile(__path)
   {
      CLogger.trace("Comm::delFile: __path" + __path);
      if(__path == null)
      {
         return undefined;
      }
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("del_file");
      _loc3_.attributes.path = __path;
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_);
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
      if(_data == null || _data.name == null || _data.password == null)
      {
         return undefined;
      }
      var _loc4_ = new XML();
      var _loc2_ = _loc4_.createElement("createuser");
      _loc2_.attributes.name = escape(_data.name);
      _loc2_.attributes.password = escape(_data.password);
      _loc2_.attributes.savepassword = _data.savepassword;
      _loc2_.attributes.hintq = escape(_data.hintQ);
      _loc2_.attributes.hinta = escape(_data.hintA);
      _loc2_.attributes.gname = escape(_data.gname);
      _loc4_.appendChild(_loc2_);
      this.sendMsg(_loc4_);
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
   function sendCheckTrunkUpdate(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("checktrunkupdate");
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
      this.sendMsg(_loc5_,1);
   }
   function openAS3Screen()
   {
      CLogger.trace("Communicator :: openAS3Game");
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("as3_load");
      _loc3_.attributes.id = "1";
      _loc3_.attributes.path = "MainAS3.swf";
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_,1);
   }
   function closeAS3Game()
   {
      CLogger.trace("Communicator :: closeAS3Game");
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("as3_close");
      _loc3_.attributes.closeid = "1";
      _loc3_.attributes.showid = "0";
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_,1);
   }
   function transitToAS3Game(__xmlString)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("as3_transit");
      _loc2_.attributes.idto = "1";
      _loc3_.appendChild(_loc2_);
      _loc2_.appendChild(__xmlString);
      this.sendMsg(_loc3_);
   }
   function sendSwitchWrapperScreen(__idNum)
   {
      CLogger.trace("Communicator :: sendSwitchWrapperScreen " + __idNum);
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("as3_setcurrentid");
      _loc3_.attributes.id = __idNum;
      _loc2_.appendChild(_loc3_);
      this.sendMsg(_loc2_,1);
   }
}
