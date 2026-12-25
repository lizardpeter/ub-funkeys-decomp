class crib.layouts.CLayoutGame extends crib.layouts.CLayout
{
   var BIGSCREEN_DEPTH;
   var DataMng;
   var _parent;
   var _visible;
   var chat_arr;
   var currentTab_num;
   var game_arr;
   var game_bln;
   var game_btn;
   var game_num;
   var left_btn;
   var message_cls;
   var mile_arr;
   var next_btn;
   var owner_mc;
   var play_btn;
   var popup_cls;
   var prev_btn;
   var preview_mc;
   var profile_xml;
   var right_btn;
   var roomInterval;
   var root_mc;
   var tab_arr;
   var tab_txt;
   var title_txt;
   var toolBar_mc;
   var user_cls;
   function CLayoutGame()
   {
      super();
      this.root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.owner_mc = crib.CCribRoom(this._parent._parent);
   }
   function init(Void)
   {
      super.init();
      this.BIGSCREEN_DEPTH = 500;
      var _loc3_ = this.tab_txt.getTextFormat();
      _loc3_.font = "DefFont_b";
      this.tab_txt.setTextFormat(_loc3_);
      this.tab_txt.setNewTextFormat(_loc3_);
      this.tab_txt.embedFonts = true;
      this.tab_txt.text = "";
      this.tab_arr = new Array(this.message_cls.getMsgById("crib_game_tab_game"),this.message_cls.getMsgById("crib_game_tab_chat"),this.message_cls.getMsgById("crib_game_tab_milestone"));
      this.currentTab_num = 0;
      this.selectTab(0);
      this.play_btn.swapDepths(this.BIGSCREEN_DEPTH + 1);
      this.left_btn.swapDepths(this.BIGSCREEN_DEPTH + 2);
      this.right_btn.swapDepths(this.BIGSCREEN_DEPTH + 3);
      this.prev_btn.swapDepths(this.BIGSCREEN_DEPTH + 4);
      this.next_btn.swapDepths(this.BIGSCREEN_DEPTH + 5);
      this.initPreviewScreen();
      this.game_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnGame);
      this.left_btn.onRelease = utils.delegate.DelegateX.create(this,this.onLeftPress);
      this.right_btn.onRelease = utils.delegate.DelegateX.create(this,this.onRightPress);
      this.play_btn.onRelease = utils.delegate.DelegateX.create(this,this.onPlayPress);
      this.prev_btn.onRelease = utils.delegate.DelegateX.create(this,this.selectTab,-1);
      this.next_btn.onRelease = utils.delegate.DelegateX.create(this,this.selectTab,1);
      this.onAllLoad();
   }
   function parseXML(__xmlScreen, __xmlProf)
   {
      super.parseXML(__xmlScreen,__xmlProf);
   }
   function updateScreen(Void)
   {
      this.game_arr = new Array();
      this.chat_arr = new Array();
      var _loc11_ = utils.xml.CXMLUtils.findChildByName(this.profile_xml,"games",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc11_,"game",true);
      var _loc9_ = _loc4_.length;
      var _loc2_ = 0;
      var _loc6_;
      var _loc8_;
      var _loc7_;
      var _loc5_;
      while(_loc2_ < _loc9_)
      {
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc2_],"id","");
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc2_],"zone","");
         _loc7_ = this.DataMng.getGameData(_loc6_);
         _loc5_ = this.message_cls.getMsgById("game_" + _loc6_);
         if(utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc2_],"is_free","false") == "true")
         {
            this.game_arr.push({id:_loc6_,zone:_loc8_,name:_loc5_,data:_loc7_});
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(this.profile_xml,"chats",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc10_,"chat",true);
      _loc9_ = _loc3_.length;
      _loc2_ = 0;
      while(_loc2_ < _loc9_)
      {
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"id","");
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"zone","");
         _loc7_ = this.DataMng.getChatRoomData(_loc6_);
         _loc5_ = this.message_cls.getMsgById("chat_" + _loc6_);
         if(utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"is_free","0") == "1")
         {
            this.chat_arr.push({id:_loc6_,zone:_loc8_,name:_loc5_,data:_loc7_});
         }
         _loc2_ = _loc2_ + 1;
      }
      this.createMilestineArr();
   }
   function createMilestineArr(Void)
   {
      this.mile_arr = new Array();
      var _loc16_ = utils.xml.CXMLUtils.findChildByName(this.profile_xml,"milestones",true);
      var _loc14_ = utils.xml.CXMLUtils.findChildrenByName(_loc16_,"milestone",true);
      var _loc15_ = _loc14_.length;
      var _loc9_ = 0;
      var _loc5_;
      var _loc2_;
      var _loc6_;
      var _loc3_;
      var _loc4_;
      var _loc8_;
      var _loc7_;
      for(; _loc9_ < _loc15_; _loc9_ = _loc9_ + 1)
      {
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc14_[_loc9_],"id","");
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsString(_loc14_[_loc9_],"zone","");
         if(_loc5_ == "5" || _loc5_ == "6" || _loc5_ == "7" || _loc5_ == "8" || _loc5_ == "11" || _loc5_ == "22" || _loc5_ == "56" || _loc5_ == "57")
         {
            if(!(_loc2_ != null && _loc2_ != ""))
            {
               continue;
            }
            _loc6_ = this.getSlidersByZone(this.DataMng.getMilestoneData(_loc5_).slider_arr,_loc2_);
         }
         else
         {
            _loc6_ = this.DataMng.getMilestoneData(_loc5_).slider_arr;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc3_].name;
            if(_loc4_ != null && _loc4_ != "")
            {
               _loc8_ = !(_loc2_ == "" || _loc2_ == null) ? "_" + _loc2_ : "";
               _loc7_ = {id:Number(_loc5_),name:_loc4_,zone:_loc2_,data:{iconurl:"m_" + _loc5_ + _loc8_ + "_prev.jpg"}};
               this.mile_arr.push(_loc7_);
               break;
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      this.mile_arr.sortOn("id",Array.NUMERIC);
   }
   function getSlidersByZone(__arr, __zone)
   {
      var _loc3_ = new Array();
      var _loc1_ = 0;
      while(_loc1_ < __arr.length)
      {
         if(__arr[_loc1_].zone.toLowerCase() == __zone.toLowerCase())
         {
            _loc3_.push(__arr[_loc1_]);
         }
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_;
   }
   function initPreviewScreen(Void)
   {
      this.game_num = 0;
      this.game_bln = false;
      this.preview_mc.container_mc.removeMovieClip();
      this.preview_mc.createEmptyMovieClip("container_mc",100);
      var _loc2_ = this.title_txt.getTextFormat();
      _loc2_.font = "DefFont_bi";
      this.title_txt.setTextFormat(_loc2_);
      this.title_txt.setNewTextFormat(_loc2_);
      this.title_txt.embedFonts = true;
      this.title_txt.text = "";
   }
   function loadGamePreview(_num)
   {
      this.root_mc.cteateTempFocus();
      if(!this._visible)
      {
         return undefined;
      }
      if(!this.game_bln)
      {
         this.standPodium();
         return undefined;
      }
      if(_num == 0)
      {
         this.game_num = 0;
      }
      this.owner_mc.bitty_mc.addAction({name:"rotateTo",arg:"up"});
      var _loc3_ = this.currentTab_num != 0 ? (this.currentTab_num != 1 ? this.mile_arr : this.chat_arr) : this.game_arr;
      var _loc2_ = this.game_num + _num;
      if(_loc2_ < 0 && _num == -1)
      {
         _loc2_ = _loc3_.length - 1;
      }
      else if(_loc2_ == _loc3_.length && _num == 1)
      {
         _loc2_ = 0;
      }
      this.game_num = _loc2_;
      this.preview_mc.container_mc.removeMovieClip();
      this.preview_mc.createEmptyMovieClip("container_mc",100);
      if(_loc3_[_loc2_].data.iconurl != null)
      {
         this.preview_mc.container_mc.loadMovie(utils.storages.CStaticStorage.getData("PATH_GAME") + _loc3_[_loc2_].data.iconurl);
      }
      this.title_txt.text = _loc3_[_loc2_] != null ? _loc3_[_loc2_].name.toUpperCase() : "";
   }
   function onPreviewLoad(Void)
   {
      clearInterval(this.roomInterval);
      this.roomInterval = null;
      this.owner_mc.bitty_mc.addAction({name:"rotateTo",arg:"up"});
   }
   function clickOnGrid(Void)
   {
      this.onStartGameRoom(false);
   }
   function clickOnGame(Void)
   {
      this.toolBar_mc.showMessage("");
      var _loc3_ = {x:this.game_btn._x,y:this.game_btn._y};
      var _loc2_ = this.owner_mc.grid_mc.getNodeAtCrd(_loc3_);
      if(this.owner_mc.grid_mc.isNodeFree(_loc2_))
      {
         this.owner_mc.ChatPluginMng.onPlayerMove(_loc2_,this.owner_mc.room_screen_id);
         this.owner_mc.bitty_mc.walkToNode(_loc2_);
         this.owner_mc.bitty_mc.addEvent({node:_loc2_,owner:this,method:"onStartGameRoom",arg:[true]});
      }
      else if(_loc2_.x == this.owner_mc.bitty_mc.node.x && _loc2_.y == this.owner_mc.bitty_mc.node.y)
      {
         this.onStartGameRoom(true);
      }
   }
   function onStartGameRoom(_bln)
   {
      this.toolBar_mc.showMessage("");
      this.initPreviewScreen();
      this.game_bln = _bln;
      if(!_bln)
      {
         return undefined;
      }
      this.loadGamePreview(0);
      this.roomInterval = setInterval(this,"onPreviewLoad",50);
   }
   function onLeftPress(Void)
   {
      this.loadGamePreview(-1);
      this.popup_cls.playClickSFX();
   }
   function onRightPress(Void)
   {
      this.loadGamePreview(1);
      this.popup_cls.playClickSFX();
   }
   function selectTab(__num)
   {
      if(!this.game_bln && __num != 0)
      {
         this.toolBar_mc.showMessage(this.message_cls.getMsgById("crib_game_podium_tab"));
         return undefined;
      }
      var _loc2_ = this.currentTab_num + __num;
      if(_loc2_ < 0 && __num == -1)
      {
         _loc2_ = this.tab_arr.length - 1;
      }
      else if(_loc2_ == this.tab_arr.length && __num == 1)
      {
         _loc2_ = 0;
      }
      this.currentTab_num = _loc2_;
      this.tab_txt.text = this.tab_arr[this.currentTab_num];
      if(this.currentTab_num == 2)
      {
         this.createMilestineArr();
      }
      this.loadGamePreview(0);
   }
   function standPodium(Void)
   {
      if(this.currentTab_num == 0)
      {
         this.toolBar_mc.showMessage(this.message_cls.getMsgById("crib_game_podium"));
      }
      else if(this.currentTab_num == 1)
      {
         this.toolBar_mc.showMessage(this.message_cls.getMsgById("crib_game_podium_chat"));
      }
      else if(this.currentTab_num == 2)
      {
         this.toolBar_mc.showMessage(this.message_cls.getMsgById("crib_game_podium_mile"));
      }
   }
   function onPlayPress(Void)
   {
      if(this.owner_mc.sType == "crib_chat")
      {
         return undefined;
      }
      this.popup_cls.playClickSFX();
      if(!this.game_bln)
      {
         this.standPodium();
         return undefined;
      }
      var _loc2_ = this.currentTab_num != 0 ? (this.currentTab_num != 1 ? this.mile_arr : this.chat_arr) : this.game_arr;
      var _loc4_ = String(_loc2_[this.game_num].id);
      var _loc3_ = _loc2_[this.game_num].zone;
      if(_loc2_[this.game_num] == null)
      {
         return undefined;
      }
      switch(this.currentTab_num)
      {
         case 0:
            if(_loc2_[this.game_num].data.ug == "1" || _loc2_[this.game_num].data.mp == "1")
            {
               this.openGame(_loc2_[this.game_num]);
            }
            else
            {
               this.root_mc.screenMng_mc.openNewScreen("game",{id:_loc4_,zoneid:_loc3_,mode:"0"});
            }
            break;
         case 1:
            if(Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
            {
               this.toolBar_mc.showMessage(this.message_cls.getMsgById("crib_game_chat_no_cc"));
            }
            else
            {
               this.openGame(_loc2_[this.game_num]);
            }
            break;
         case 2:
            this.popup_cls.showMilestonePopup(_loc4_,_loc3_);
         default:
            return;
      }
   }
   function openGame(oSelected)
   {
      var _loc10_;
      var _loc6_;
      if(oSelected.data.checkAccess(this.owner_mc.bitty_mc.data.id))
      {
         this.openingGame({room:oSelected.data,jammer:null,familiar:null,zoneid:oSelected.zone});
      }
      else if(this.user_cls._Trunk._oFamiliar != null && oSelected.data.checkAccess(this.user_cls._Trunk._oFamiliar.funkID))
      {
         this.openingGame({room:oSelected.data,jammer:null,familiar:this.user_cls._Trunk._oFamiliar.funkID,zoneid:oSelected.zone});
      }
      else if(this.user_cls._Trunk.hasJammer())
      {
         _loc10_ = {owner:this,method:"activateJammer",args:[{room:oSelected.data,owner:this,method:"openingGame",zoneid:oSelected.zone}]};
         _loc6_ = {owner:this,method:"portalClosed",args:[oSelected.name]};
         this.popup_cls.openSmartPopup("jammer",{msg:oSelected.name,okEvent:_loc10_,closeEvent:_loc6_});
      }
      else
      {
         this.portalClosed(oSelected.name);
      }
   }
   function activateJammer(oParams)
   {
      var _loc4_ = this.user_cls._Trunk.activateJammer();
      var _loc3_;
      var _loc5_;
      if(_loc4_ != null)
      {
         this.owner_mc.bitty_mc.rotate("stop");
         _loc3_ = oParams.room.getRandomID();
         _loc5_ = this.DataMng.getFunkeyData(_loc3_);
         oParams.jammer = _loc3_;
         oParams.familiar = null;
         this.owner_mc.bitty_mc.addJammer(String(utils.storages.CStaticStorage.getData("PATH_TRUNK","")) + _loc4_.data.url,{funkeyURL:String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + _loc5_.url,owner:oParams.owner,method:oParams.method,args:[oParams]});
      }
   }
   function portalClosed(portalName)
   {
      if(this.user_cls.findMilestone("2") == null)
      {
         this.popup_cls.openMilestonePopup("2");
      }
      else
      {
         this.toolBar_mc.showMessage(this.message_cls.getMsgById("zn_access",[portalName,this.owner_mc.bitty_mc.data.name]));
      }
   }
   function openingGame(oParams)
   {
      if(oParams.room.chat)
      {
         if(this.root_mc.ArkOne != null && this.root_mc.ArkOne.getUser().guest == "0" && this.root_mc.ArkOne.getUser().logged)
         {
            oParams.id = oParams.room.id;
            oParams.zoneid = oParams.zoneid;
            oParams.roomid = "crib";
            this.root_mc.screenMng_mc.openNewScreen("chat",oParams);
            this.owner_mc.bitty_mc.removeJammer();
         }
         else
         {
            this.webAccessDenied(oParams);
         }
      }
      else if(oParams.room.ug == "1" || oParams.room.mp == "1")
      {
         if(this.root_mc.ArkOne != null && this.root_mc.ArkOne.getUser().guest == "0" && this.root_mc.ArkOne.getUser().logged)
         {
            this.openGameByType(oParams);
         }
         else
         {
            this.webAccessDenied(oParams);
         }
      }
      else
      {
         oParams.id = oParams.room.id;
         oParams.zoneid = oParams.zoneid;
         oParams.mode = "0";
         this.root_mc.screenMng_mc.openNewScreen("game",oParams);
         this.owner_mc.bitty_mc.removeJammer();
      }
   }
   function webAccessDenied(oParams)
   {
      var _loc6_;
      var _loc4_;
      var _loc9_;
      if(this.root_mc.User.hasWebRegistration())
      {
         if(oParams.room.chat)
         {
            this.toolBar_mc.showMessage(this.message_cls.getMsgById("web_login_needs"));
         }
         else
         {
            this.openGameByType(oParams);
         }
      }
      else
      {
         this.toolBar_mc.showMessage(this.message_cls.getMsgById("web_reg_needs"));
         if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")))
         {
            _loc6_ = {owner:this,method:"openGame",args:[oParams.room.id]};
            _loc4_ = !oParams.room.chat ? {owner:this,method:"openGameByType",args:[oParams]} : {};
            _loc9_ = !oParams.room.chat ? "game" : "chat";
            this.root_mc.popupMng_mc.openSmartPopup("web_registration",{playerData:this.user_cls.oPlayerData,okEvent:_loc6_,closeEvent:_loc4_,sGameRoomType:_loc9_,sGameId:oParams.room.id,oParams:oParams});
         }
         else
         {
            this.openGameByType(oParams);
         }
      }
      this.owner_mc.bitty_mc.removeJammer();
   }
   function openGameByType(oParams)
   {
      if(oParams.room.ug == "1")
      {
         oParams.id = oParams.room.id;
         oParams.zoneid = oParams.zoneid;
         oParams.roomid = "crib";
         this.root_mc.popupMng_mc.openSmartPopup("ug_game",oParams);
      }
      else if(oParams.room.mp == "1")
      {
         this.root_mc.popupMng_mc.openMPGamePopup(oParams.room.id,"0",null,"start",oParams);
      }
   }
}
