class crib.CCribWrapper extends MovieClip
{
   var ChatPluginMng;
   var ROOM_DEPTHS;
   var VERSION_XML;
   var chatRoom_arr;
   var chatStatus;
   var crib_xml;
   var defScreenByRid_arr;
   var defScreen_arr;
   var id_str;
   var onEnterFrame;
   var profileCrib_xml;
   var profile_xml;
   var room_arr;
   var roomsCnt_num;
   var root_mc;
   var sType;
   var screenMng_mc;
   var screen_arr;
   var toolBar_mc;
   var user_cls;
   function CCribWrapper()
   {
      super();
      this.root_mc = this._parent.root_mc;
      this.user_cls = this.root_mc.User;
      this.toolBar_mc = this._parent.toolBar_mc;
      this.screenMng_mc = this.root_mc.screenMng_mc;
   }
   function init(Void)
   {
      this.ROOM_DEPTHS = 100;
      this.roomsCnt_num = 0;
      this.chatStatus = 0;
      this.id_str = this._parent.sId;
      this.sType = this._parent.sType;
      this.room_arr = new Array();
      this.chatRoom_arr = new Array();
      this.defScreen_arr = new Array();
      this.defScreenByRid_arr = new Array();
      this.crib_xml = XMLNode(utils.storages.CStaticStorage.getData("GAME_CRIB_XML"));
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(utils.xml.CXMLUtils.findChildByName(this.crib_xml,"screens",true),"screen",true);
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this.defScreen_arr[_loc3_[_loc2_].attributes.id] = _loc3_[_loc2_];
         this.defScreenByRid_arr[_loc3_[_loc2_].attributes.rid] = _loc3_[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      this.VERSION_XML = utils.xml.CXMLUtils.getAttributeAsString(this.crib_xml,"version","");
      switch(this.sType)
      {
         case "crib_chat":
            this.checkLoadData("CHAT_CRIB_XML");
            return;
         case "crib_v":
            this.checkLoadData("WIEWER_CRIB_XML");
            return;
         default:
            this.toolBar_mc.mcMenu.clearAllUsedItems();
            this.setData(this.user_cls.getData());
            return;
      }
   }
   function checkLoadData(__name)
   {
      var _loc2_ = XMLNode(utils.storages.CStaticStorage.getData(__name));
      if(_loc2_ == null || _loc2_.toString().length == 0)
      {
         this.onEnterFrame = function()
         {
            var _loc2_ = XMLNode(utils.storages.CStaticStorage.getData(__name));
            if(_loc2_ != null && _loc2_.toString().length > 0)
            {
               this.setData(_loc2_);
               delete this.onEnterFrame;
            }
         };
      }
      else
      {
         this.setData(_loc2_);
      }
   }
   function setData(__xml)
   {
      CLogger.trace("CCribWrapper:: setData: ___xml = " + __xml);
      this.profile_xml = __xml;
      this.profileCrib_xml = utils.xml.CXMLUtils.findChildByName(this.profile_xml,"bitty-crib",true);
      var _loc3_ = this.getScreensArray();
      this.roomsCnt_num = _loc3_.length;
      var _loc2_ = 0;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      while(_loc2_ < _loc3_.length)
      {
         _loc5_ = _loc3_[_loc2_];
         _loc6_ = this.defScreen_arr[_loc5_.attributes.id];
         _loc7_ = _loc6_.attributes.rid;
         _loc5_.attributes.rid = _loc7_;
         this.room_arr[_loc7_] = this.openRoom({rid:_loc7_,xml:_loc5_,def_xml:_loc6_,prof_xml:this.profile_xml});
         _loc2_ = _loc2_ + 1;
      }
   }
   function getScreensArray(Void)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.profileCrib_xml,"screens",true);
      this.screen_arr = utils.xml.CXMLUtils.findChildrenByName(_loc5_,"screen",true);
      var _loc6_;
      var _loc3_;
      var _loc2_;
      var _loc4_;
      if(this.sType == "crib" && this.user_cls.hasCar())
      {
         _loc6_ = null;
         _loc3_ = this.screen_arr.length;
         while(_loc3_ >= 0)
         {
            _loc2_ = this.screen_arr[_loc3_];
            _loc4_ = this.defScreen_arr[_loc2_.attributes.id];
            _loc2_.attributes.rid = _loc4_.attributes.rid;
            if(_loc2_.attributes.name == "Garage" || _loc2_.attributes.rid == "g")
            {
               return this.screen_arr;
            }
            _loc3_ = _loc3_ - 1;
         }
         this.user_cls.addNewCribRoom(this.defScreenByRid_arr.g);
         this.screen_arr = utils.xml.CXMLUtils.findChildrenByName(_loc5_,"screen",true);
      }
      return this.screen_arr;
   }
   function openRoom(__obj)
   {
      var _loc2_ = this.attachMovie("room_mc","room_" + __obj.rid + "_mc",++this.ROOM_DEPTHS);
      _loc2_.setData(__obj);
      return _loc2_;
   }
   function openNewRoom(__rid)
   {
      this._parent.addLoadingScreen(__rid != "l" ? "load_room" : null);
      this.toolBar_mc.gotoAndStop(1);
      this.toolBar_mc.setVisibleBtnAll(false);
      this.roomsCnt_num++;
      var _loc6_ = this.defScreenByRid_arr[__rid];
      var _loc3_ = _loc6_.attributes.id;
      var _loc5_ = this.screen_arr[_loc3_];
      this.room_arr[__rid] = this.openRoom({rid:__rid,xml:_loc5_,def_xml:_loc6_,prof_xml:this.profile_xml});
   }
   function showRoom(__rid)
   {
      CLogger.trace("Crib::showRoom: " + __rid);
      if(__rid == null || __rid == "")
      {
         return undefined;
      }
      if(this.room_arr[__rid] == null)
      {
         return undefined;
      }
      for(var _loc3_ in this.room_arr)
      {
         this.room_arr[_loc3_].showRoom(_loc3_ == __rid);
      }
   }
   function getActiveRoom(Void)
   {
      for(var _loc2_ in this.room_arr)
      {
         if(this.room_arr[_loc2_]._visible)
         {
            return this.room_arr[_loc2_];
         }
      }
   }
   function saveXMLData(Void)
   {
      this.user_cls.forceSaveProfile();
   }
   function checkLoadAllRoom(__rid)
   {
      CLogger.trace("checkLoadAllRoom:: __rid = " + __rid);
      CLogger.trace("checkLoadAllRoom:: this.roomsCnt_num = " + this.roomsCnt_num);
      if(this.roomsCnt_num == 0)
      {
         return undefined;
      }
      if(--this.roomsCnt_num == 0)
      {
         this.showRoom("l");
         if(!this._parent.ready4chat)
         {
            this._parent.ready4chat = true;
            this.ChatPluginMng.initPlayers();
         }
         _global.setTimeout(this._parent,"onInit",1000);
      }
   }
   function correctOpenCrib(__xml, __name)
   {
      if(this.sType == "crib")
      {
         this.toolBar_mc.hideMap();
         this.toolBar_mc.hideBtomHUD();
         this.toolBar_mc.chatMng_mc._visible = false;
         this.toolBar_mc.gotoAndStop(1);
         this.toolBar_mc.setVisibleBtn(false);
         for(var _loc2_ in this.room_arr)
         {
            this.room_arr[_loc2_].removeAllItems();
         }
         this.user_cls.setCrib(__xml);
         this.user_cls.setCribName(__name);
      }
      this.toolBar_mc.correctOpenCrib();
      this._parent.reloadCrib();
   }
   function errorOpenCrib(Void)
   {
      this.toolBar_mc.closeLoadCrib();
      this.toolBar_mc.setVisibleBtnAll(true);
      this.toolBar_mc.setVisibleBtn(false);
      this._parent.closeLoadCrib();
   }
   function onCloseScreen(Void)
   {
      CLogger.trace("Crib::onCloseScreen: " + this.sType);
      this._parent.deleteCribChatPlugin();
      this.saveXMLData();
      var _loc3_ = this.screenMng_mc.getLast();
      var _loc2_;
      if(this.sType == "crib_v")
      {
         this.root_mc.toolBar_mc.gotoAndStop(1);
         this.root_mc.toolBar_mc.setVisibleBtn(false);
         _loc2_ = this.screenMng_mc.getScreenByName("station_mc");
         if(_loc2_ != null)
         {
            _loc2_.container.station_mc.bittyLeaveCrib();
         }
      }
      if(Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
      {
         utils.storages.CStaticStorage.setData("IS_CRIB_CHAT",false);
         if(this.sType == "crib_chat")
         {
            utils.storages.CStaticStorage.setData("CHAT_CRIB_XML",null);
         }
      }
   }
   function updateBittyByte(__obj, __fun)
   {
      for(var _loc4_ in this.room_arr)
      {
         this.room_arr[_loc4_].bitty_mc[__fun](__obj);
      }
      this.ChatPluginMng.onUpdateAvatar();
   }
   function showSuperDuperAni(Void)
   {
      this.getActiveRoom().bitty_mc.showSuperDuperAni();
   }
   function setChatPlugin(__mng)
   {
      this.ChatPluginMng = __mng;
      for(var _loc2_ in this.room_arr)
      {
         this.room_arr[_loc2_].setChatPlugin(this.ChatPluginMng);
      }
   }
}
