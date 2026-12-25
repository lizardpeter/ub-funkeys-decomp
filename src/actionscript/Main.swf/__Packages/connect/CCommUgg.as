class connect.CCommUgg
{
   function CCommUgg(__comm)
   {
      this.comm_cls = __comm;
   }
   function addLevel(__gname, __name, __eventObj) /*: 10 9 4 8 */
   {
      if(__name == null)
      {
         return;
      }
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("add_level");
      _loc3_.attributes.gn = __gname;
      _loc3_.attributes.n = __name;
      _loc2_.appendChild(_loc3_);
      this.comm_cls.owner.popupMng_mc.openLoadScreen();
      utils.storages.CStaticStorage.setData("add_level", {owner: this, fun: this.parseAddLevel, event_obj: __eventObj});
      this.comm_cls.sendMsg2Srv(_loc2_, 1, "1");
   }
   function saveLevel(__gname, __name, __id, __tnurl, __data, __eventObj) /*: 14 11 5 6 13 12 10 */
   {
      CLogger.trace("saveLevel");
      if(__name == null)
      {
         return;
      }
      var _loc4_ = new XML(__data.toString()).firstChild;
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("save_level");
      _loc2_.attributes.uid = this.getUserId();
      _loc2_.attributes.gn = __gname;
      _loc2_.attributes.id = __id == "" ? "0" : __id;
      _loc2_.attributes.tnurl = __tnurl;
      _loc2_.attributes.n = __name;
      _loc2_.appendChild(_loc4_);
      _loc3_.appendChild(_loc2_);
      utils.storages.CStaticStorage.setData("save_level", {owner: this, fun: this.parseSaveLevel, event_obj: __eventObj});
      this.comm_cls.owner.popupMng_mc.openLoadScreen();
      this.comm_cls.sendMsg2Srv(_loc3_, 1, "1");
   }
   function delLevel(__id, __eventObj) /*: 9 4 8 */
   {
      if(__id == null)
      {
         return;
      }
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("del_level");
      _loc3_.attributes.id = __id;
      _loc2_.appendChild(_loc3_);
      utils.storages.CStaticStorage.setData("del_level", {owner: this, fun: this.parseDelLevel, event_obj: __eventObj});
      this.comm_cls.owner.popupMng_mc.openLoadScreen();
      this.comm_cls.sendMsg2Srv(_loc2_, 1, "1");
   }
   function getLevelInfo(__id, __gname, __eventObj, __showLoad) /*: 11 4 9 8 10 */
   {
      if(__id == null)
      {
         return;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("get_level_info");
      _loc2_.attributes.id = __id;
      _loc2_.attributes.tnpath = this.getNtPath(__gname);
      _loc2_.attributes.save = "0";
      _loc3_.appendChild(_loc2_);
      if(__showLoad)
      {
         this.comm_cls.owner.popupMng_mc.openLoadScreen();
      }
      utils.storages.CStaticStorage.setData("get_level_info", {owner: this, fun: this.parseGetLevelInfo, event_obj: __eventObj});
      this.comm_cls.sendMsg2Srv(_loc3_, 1, "1");
   }
   function getLevel(__id, __eventObj) /*: 9 4 8 */
   {
      if(__id == null)
      {
         return;
      }
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("get_level");
      _loc3_.attributes.id = __id;
      _loc2_.appendChild(_loc3_);
      utils.storages.CStaticStorage.setData("get_level", {owner: this, fun: this.parseGetLevel, event_obj: __eventObj});
      this.comm_cls.owner.popupMng_mc.openLoadScreen();
      this.comm_cls.sendMsg2Srv(_loc2_, 1, "1");
   }
   function endLevel(__id, __rat, __end, __eventObj) /*: 11 4 8 10 9 */
   {
      if(__id == null || __id == "")
      {
         return;
      }
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("end_level");
      _loc2_.attributes.id = __id;
      _loc2_.attributes.uid = this.getUserId();
      _loc2_.attributes.rat = __rat;
      _loc2_.attributes.end = __end;
      _loc3_.appendChild(_loc2_);
      utils.storages.CStaticStorage.setData("end_level", {owner: this, fun: this.parseEndLevel, event_obj: __eventObj});
      this.comm_cls.sendMsg2Srv(_loc3_, 1, "1");
   }
   function getCoins(__gname, __eventObj) /*: 9 5 8 */
   {
      if(__gname == null)
      {
         return;
      }
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("get_coins");
      _loc3_.attributes.gn = __gname;
      _loc3_.attributes.uid = this.getUserId();
      _loc2_.appendChild(_loc3_);
      utils.storages.CStaticStorage.setData("get_coins", {owner: this, fun: this.parseGetCoins, event_obj: __eventObj});
      this.comm_cls.sendMsg2Srv(_loc2_, 1, "1");
   }
   function getSharedLevels(__gname, __eventObj) /*: 9 5 8 */
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("get_sh_levels");
      _loc2_.attributes.gn = __gname;
      _loc2_.attributes.tnpath = this.getNtPath(__gname);
      _loc2_.attributes.save = "1";
      _loc2_.attributes.uid = this.getUserId();
      _loc3_.appendChild(_loc2_);
      utils.storages.CStaticStorage.setData("get_sh_levels", {owner: this, fun: this.parseGetSharedLevels, event_obj: __eventObj});
      this.comm_cls.owner.popupMng_mc.openLoadScreen();
      this.comm_cls.sendMsg2Srv(_loc3_, 1, "1");
   }
   function getTopLevels(__gname, __type, __count, __eventObj) /*: 11 10 8 9 7 */
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("get_top");
      _loc2_.attributes.gn = __gname;
      _loc2_.attributes.t = __type;
      _loc2_.attributes.c = __count;
      _loc3_.appendChild(_loc2_);
      utils.storages.CStaticStorage.setData("get_top", {owner: this, fun: this.parseGetTopLevels, event_obj: __eventObj});
      this.comm_cls.owner.popupMng_mc.openLoadScreen();
      this.comm_cls.sendMsg2Srv(_loc3_, 1, "1");
   }
   function getSearch(__gname, __type, __word, __pageSize, __pageNumber, __eventObj) /*: 13 10 8 9 11 12 7 */
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("search");
      _loc2_.attributes.gn = __gname;
      _loc2_.attributes.w = __word;
      _loc2_.attributes.t = __type;
      _loc2_.attributes.ps = __pageSize;
      _loc2_.attributes.pn = __pageNumber;
      _loc3_.appendChild(_loc2_);
      utils.storages.CStaticStorage.setData("search", {owner: this, fun: this.parseGetSearch, event_obj: __eventObj});
      this.comm_cls.owner.popupMng_mc.openLoadScreen();
      this.comm_cls.sendMsg2Srv(_loc3_, 1, "1");
   }
   function loadTn(__name, __gname, __url, __eventObj) /*: 11 8 9 10 7 */
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("load_tn");
      _loc2_.attributes.n = __name;
      _loc2_.attributes.tnurl = __url;
      _loc2_.attributes.tnpath = this.getNtPath(__gname);
      _loc3_.appendChild(_loc2_);
      utils.storages.CStaticStorage.setData("load_tn", {owner: this, fun: this.parseLoadTn, event_obj: __eventObj});
      this.comm_cls.owner.popupMng_mc.openLoadScreen();
      this.comm_cls.sendMsg2Srv(_loc3_, 1, "1");
   }
   function parseDefault(__xml, __eventObj)
   {
      this.comm_cls.owner.popupMng_mc.closeLoadScreen();
      if(__xml == null)
      {
         return;
      }
      var _loc3_ = parseInt(__xml.attributes.r);
      switch(_loc3_)
      {
         case 0:
            __eventObj.fun.apply(__eventObj.owner, __eventObj.arg);
            break;
         default:
            this.showError(_loc3_, __eventObj);
            break;
      }
   }
   function parseAddLevel(__xml, __eventObj)
   {
      this.comm_cls.owner.popupMng_mc.closeLoadScreen();
      if(__xml == null)
      {
         return;
      }
      var _loc3_ = parseInt(__xml.attributes.r);
      switch(_loc3_)
      {
         case 0:
            __eventObj.fun.apply(__eventObj.owner, __eventObj.arg);
            break;
         case 3:
            __eventObj.funE.apply(__eventObj.owner, __eventObj.arg);
            break;
         default:
            this.showError(_loc3_);
            break;
      }
   }
   function parseSaveLevel(__xml, __eventObj)
   {
      CLogger.trace("parseSaveLevel __xml = " + __xml);
      __eventObj.arg[0] = __xml.attributes.id;
      __eventObj.arg[1] = __xml.attributes.ver;
      __eventObj.arg[2] = __xml.attributes.lcnt;
      this.parseDefault(__xml, __eventObj);
   }
   function parseDelLevel(__xml, __eventObj) /*: 4 3 2 */
   {
      this.parseDefault(__xml, __eventObj);
   }
   function parseGetLevel(__xml, __eventObj) /*: 4 3 2 */
   {
      __eventObj.arg[1] = __xml;
      this.parseDefault(__xml, __eventObj);
   }
   function parseGetLevelInfo(__xml, __eventObj) /*: 4 3 2 */
   {
      __eventObj.arg[1].xml = __xml.firstChild;
      this.parseDefault(__xml, __eventObj);
   }
   function parseEndLevel(__xml, __eventObj)
   {
      __eventObj.fun.apply(__eventObj.owner, __eventObj.arg);
   }
   function parseGetCoins(__xml, __eventObj)
   {
      __eventObj.arg[0] = __xml;
      __eventObj.fun.apply(__eventObj.owner, __eventObj.arg);
   }
   function parseGetSharedLevels(__xml, __eventObj) /*: 4 3 2 */
   {
      __eventObj.arg[0] = __xml;
      this.parseDefault(__xml, __eventObj);
   }
   function parseGetTopLevels(__xml, __eventObj) /*: 4 3 2 */
   {
      __eventObj.arg[0] = __xml;
      this.parseDefault(__xml, __eventObj);
   }
   function parseGetSearch(__xml, __eventObj) /*: 4 3 2 */
   {
      __eventObj.arg[0] = __xml;
      this.parseDefault(__xml, __eventObj);
   }
   function parseLoadTn(__xml, __eventObj) /*: 4 3 2 */
   {
      this.parseDefault(__xml, __eventObj);
   }
   function showError(__code, __eventObj)
   {
      this.comm_cls.owner.popupMng_mc.closeLoadScreen();
      var _loc3_ = this.comm_cls.owner.MsgMng.getMsgById("ugg_error_" + __code.toString());
      if(_loc3_ != "")
      {
         this.comm_cls.popupMng_mc.openPopup("small", _loc3_, 5);
      }
      else
      {
         this.comm_cls.popupMng_mc.openPopup("small", "\n \nSYSTEM ERROR\nCODE: " + __code.toString(), 5);
      }
      if(__eventObj != null)
      {
         __eventObj.funE.apply(__eventObj.owner, __eventObj.arg);
      }
   }
   function getUserId(Void)
   {
      return this.comm_cls.owner.ArkOne.getUser().userId;
   }
   function getNtPath(__gname)
   {
      return "data/" + this.comm_cls.owner.User.sName + "/" + __gname.toUpperCase();
   }
}
