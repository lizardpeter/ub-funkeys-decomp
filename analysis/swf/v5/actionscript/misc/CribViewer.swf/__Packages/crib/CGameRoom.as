class crib.CGameRoom extends crib.CCrib
{
   var BIGSCREEN_DEPTH;
   var ChatPluginMng;
   var LAYOUT_DEPTH;
   var WALL_DEPTH;
   var _DataMng;
   var _parent;
   var _visible;
   var _xmouse;
   var _ymouse;
   var arrLayout;
   var bittyStartNode;
   var bitty_mc;
   var chat_arr;
   var createEmptyMovieClip;
   var currentTab_num;
   var game_arr;
   var game_bln;
   var game_btn;
   var game_num;
   var grid_mc;
   var layout_mc;
   var left_btn;
   var message_cl;
   var mile_arr;
   var next_btn;
   var numLayoutId;
   var owner;
   var play_btn;
   var popup_cl;
   var prev_btn;
   var preview_mc;
   var right_btn;
   var roomInterval;
   var room_screen_id;
   var root;
   var sLayout;
   var sType;
   var strLayoutUrl;
   var tab_arr;
   var tab_txt;
   var title_txt;
   var toolBar_mc;
   var user_cls;
   var xmlDoors;
   var xmlGameRoom;
   var xmlGrid;
   var xmlProfile;
   function CGameRoom()
   {
      super(this._parent);
      this.owner = this._parent;
      this.numLayoutId = 0;
      this.LAYOUT_DEPTH = 150;
      this.WALL_DEPTH = 300;
      this.BIGSCREEN_DEPTH = 500;
      this.room_screen_id = "m";
   }
   function setData(Void)
   {
      super.setData();
      this.game_arr = new Array();
      this.chat_arr = new Array();
      this.arrLayout = utils.xml.CXMLUtils.findChildrenByName(this.xmlGameRoom,"layout",true);
      this.xmlGrid = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"grid",true);
      this.xmlDoors = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"doors",true);
      var _loc11_ = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc11_.attributes.x),y:parseInt(_loc11_.attributes.y)};
      var _loc13_ = utils.xml.CXMLUtils.findChildByName(this.xmlProfile,"games",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(_loc13_,"game",true);
      var _loc10_ = _loc5_.length;
      var _loc3_ = 0;
      var _loc7_;
      var _loc9_;
      var _loc8_;
      var _loc6_;
      while(_loc3_ < _loc10_)
      {
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_[_loc3_],"id","");
         _loc9_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_[_loc3_],"zone","");
         _loc8_ = this._DataMng.getGameData(_loc7_);
         _loc6_ = this.message_cl.getMsgById("game_" + _loc7_);
         if(utils.xml.CXMLUtils.getAttributeAsString(_loc5_[_loc3_],"is_free","false") == "true")
         {
            this.game_arr.push({id:_loc7_,zone:_loc9_,name:_loc6_,data:_loc8_});
         }
         _loc3_ = _loc3_ + 1;
      }
      var _loc12_ = utils.xml.CXMLUtils.findChildByName(this.xmlProfile,"chats",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc12_,"chat",true);
      _loc10_ = _loc4_.length;
      _loc3_ = 0;
      while(_loc3_ < _loc10_)
      {
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"id","");
         _loc9_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"zone","");
         _loc8_ = this._DataMng.getChatRoomData(_loc7_);
         _loc6_ = this.message_cl.getMsgById("chat_" + _loc7_);
         if(utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"is_free","0") == "1")
         {
            this.chat_arr.push({id:_loc7_,zone:_loc9_,name:_loc6_,data:_loc8_});
         }
         _loc3_ = _loc3_ + 1;
      }
      this.createMilestineArr();
      this.init();
   }
   function createMilestineArr(Void)
   {
      this.mile_arr = new Array();
      var _loc16_ = utils.xml.CXMLUtils.findChildByName(this.xmlProfile,"milestones",true);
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
         if(_loc5_ == "5" || _loc5_ == "6" || _loc5_ == "7" || _loc5_ == "8" || _loc5_ == "11" || _loc5_ == "22")
         {
            if(!(_loc2_ != null && _loc2_ != ""))
            {
               continue;
            }
            _loc6_ = this.getSlidersByZone(this._DataMng.getMilestoneData(_loc5_).slider_arr,_loc2_);
         }
         else
         {
            _loc6_ = this._DataMng.getMilestoneData(_loc5_).slider_arr;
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
   function init(__a)
   {
      super.init();
      var _loc3_ = this.tab_txt.getTextFormat();
      _loc3_.font = "DefFont_b";
      this.tab_txt.setTextFormat(_loc3_);
      this.tab_txt.setNewTextFormat(_loc3_);
      this.tab_txt.embedFonts = true;
      this.tab_txt.text = "";
      this.tab_arr = new Array(this.message_cl.getMsgById("crib_game_tab_game"),this.message_cl.getMsgById("crib_game_tab_chat"),this.message_cl.getMsgById("crib_game_tab_milestone"));
      this.currentTab_num = 0;
      this.selectTab(0);
      this.createRoom();
      this.play_btn.swapDepths(this.BIGSCREEN_DEPTH + 1);
      this.left_btn.swapDepths(this.BIGSCREEN_DEPTH + 2);
      this.right_btn.swapDepths(this.BIGSCREEN_DEPTH + 3);
      this.prev_btn.swapDepths(this.BIGSCREEN_DEPTH + 4);
      this.next_btn.swapDepths(this.BIGSCREEN_DEPTH + 5);
      this.setLayout(this.numLayoutId);
      this.initDoors();
      this.initPreviewScreen();
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
      this.game_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnGame);
      this.left_btn.onRelease = utils.delegate.DelegateX.create(this,this.onLeftPress);
      this.right_btn.onRelease = utils.delegate.DelegateX.create(this,this.onRightPress);
      this.play_btn.onRelease = utils.delegate.DelegateX.create(this,this.onPlayPress);
      this.prev_btn.onRelease = utils.delegate.DelegateX.create(this,this.selectTab,-1);
      this.next_btn.onRelease = utils.delegate.DelegateX.create(this,this.selectTab,1);
   }
   function createRoom(Void)
   {
      super.createRoom();
      this.grid_mc.onTracePathCompleted = utils.delegate.DelegateX.create(this,this.fillRoom);
      this.grid_mc.startTracePaths([this.bittyStartNode]);
   }
   function fillRoom(Void)
   {
      this._parent.checkLoadAllRoom();
   }
   function setLayout(id)
   {
      if(this.sLayout == id.toString())
      {
         return undefined;
      }
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(this.arrLayout[id],"url","");
      this.strLayoutUrl = utils.storages.CStaticStorage.getData("PATH_LAYOUT") + _loc3_;
      this.sLayout = id.toString();
      this.loadLayout();
   }
   function getLayout()
   {
      return this.sLayout;
   }
   function loadLayout(Void)
   {
      if(this.layout_mc == null)
      {
         this.layout_mc = this.createEmptyMovieClip("layout_mc",this.LAYOUT_DEPTH);
      }
      if(this.layout_mc.container_mc == null)
      {
         this.layout_mc.createEmptyMovieClip("container_mc",100);
      }
      else
      {
         this.layout_mc.container_mc.unloadMovie();
      }
      this.layout_mc.container_mc.loadMovie(this.strLayoutUrl);
   }
   function initDoors(Void)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(this.xmlDoors,"door",true);
      var _loc3_ = 0;
      var _loc2_;
      var _loc5_;
      var _loc7_;
      var _loc6_;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"id",0);
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"name","");
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"x",0);
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"y",0);
         if(_loc5_ == "enter")
         {
            this.bittyStartNode = {x:_loc7_,y:_loc6_};
         }
         if(this["door" + _loc2_ + "_mc"] != null)
         {
            this["door" + _loc2_ + "_mc"].name = _loc5_;
            this["door" + _loc2_ + "_mc"].node = {x:_loc7_,y:_loc6_};
            this["door" + _loc2_ + "_mc"].swapDepths(this.WALL_DEPTH + _loc2_);
            this["door" + _loc2_ + "_mc"]._btn.addHint(this.message_cl.getMsgById("crib_living"));
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function initPreviewScreen(Void)
   {
      this.game_num = 0;
      this.game_bln = false;
      if(this.preview_mc.container_mc == null)
      {
         this.preview_mc.createEmptyMovieClip("container_mc",100);
      }
      this.preview_mc.container_mc.unloadMovie();
      var _loc2_ = this.title_txt.getTextFormat();
      _loc2_.font = "DefFont_bi";
      this.title_txt.setTextFormat(_loc2_);
      this.title_txt.setNewTextFormat(_loc2_);
      this.title_txt.embedFonts = true;
      this.title_txt.text = "";
   }
   function loadGamePreview(_num)
   {
      this.root.cteateTempFocus();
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
      this.bitty_mc.addAction({name:"rotateTo",arg:"up"});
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
      this.preview_mc.container_mc.unloadMovie();
      this.preview_mc.container_mc._xscale = 100;
      this.preview_mc.container_mc._yscale = 100;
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
      this.bitty_mc.addAction({name:"rotateTo",arg:"up"});
   }
   function setVisible(blnFlag)
   {
      super.setVisible(blnFlag);
      this._visible = blnFlag;
      if(blnFlag)
      {
         this.grid_mc.setNodeBusy(this.bitty_mc.node);
      }
   }
   function clickOnDoor(door)
   {
      this.onStartGameRoom(false);
      super.clickOnDoor(door);
   }
   function openDoor(door_name)
   {
      super.openDoor(door_name);
      if(door_name == null)
      {
         return undefined;
      }
      var _loc0_;
      if((_loc0_ = door_name) === "enter")
      {
         this._parent.showRoom("mcLivingRoom");
         this.bitty_mc.stopWalking();
         this.bitty_mc.rotateTo("stop");
         this.grid_mc.setNodeFree(this.bitty_mc.node);
      }
   }
   function clickOnGame(Void)
   {
      this.toolBar_mc.showMessage("");
      var _loc3_ = {x:this.game_btn._x,y:this.game_btn._y};
      var _loc2_ = this.grid_mc.getNodeAtCrd(_loc3_);
      if(this.grid_mc.isNodeFree(_loc2_))
      {
         this.ChatPluginMng.onPlayerMove(_loc2_,this.room_screen_id);
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"onStartGameRoom",arg:[true]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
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
      this.popup_cl.playClickSFX();
   }
   function onRightPress(Void)
   {
      this.loadGamePreview(1);
      this.popup_cl.playClickSFX();
   }
   function clickOnGrid(__crd)
   {
      super.clickOnGrid(__crd);
      var _loc3_ = this.grid_mc.getNodeAtCrd({x:this._xmouse,y:this._ymouse});
      if(_loc3_ != null && _loc3_.path)
      {
         this.onStartGameRoom(false);
      }
   }
   function selectTab(__num)
   {
      if(!this.game_bln && __num != 0)
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_game_podium_tab"));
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
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_game_podium"));
      }
      else if(this.currentTab_num == 1)
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_game_podium_chat"));
      }
      else if(this.currentTab_num == 2)
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_game_podium_mile"));
      }
   }
   function onPlayPress(Void)
   {
      if(this.sType == "crib_chat")
      {
         return undefined;
      }
      this.popup_cl.playClickSFX();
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
            if(_loc2_[this.game_num].data.mp == "1")
            {
               this.openGame(_loc2_[this.game_num]);
            }
            else
            {
               this.root.screenMng_mc.openNewScreen("game",{id:_loc4_,zoneid:_loc3_,mode:"0"});
            }
            break;
         case 1:
            if(Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
            {
               this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_game_chat_no_cc"));
            }
            else
            {
               this.openGame(_loc2_[this.game_num]);
            }
            break;
         case 2:
            this.popup_cl.showMilestonePopup(_loc4_,_loc3_);
         default:
            return;
      }
   }
   function openGame(oSelected)
   {
      var _loc10_;
      var _loc6_;
      if(oSelected.data.checkAccess(this.bitty_mc.data.id))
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
         this.popup_cl.openSmartPopup("jammer",{msg:oSelected.name,okEvent:_loc10_,closeEvent:_loc6_});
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
         this.bitty_mc.rotate("stop");
         _loc3_ = oParams.room.getRandomID();
         _loc5_ = this._DataMng.getFunkeyData(_loc3_);
         oParams.jammer = _loc3_;
         oParams.familiar = null;
         this.bitty_mc.addJammer(String(utils.storages.CStaticStorage.getData("PATH_TRUNK","")) + _loc4_.data.url,{funkeyURL:String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + _loc5_.url,owner:oParams.owner,method:oParams.method,args:[oParams]});
      }
   }
   function portalClosed(portalName)
   {
      if(this.user_cls.findMilestone("2") == null)
      {
         this.popup_cl.openMilestonePopup("2");
      }
      else
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("zn_access",[portalName,this.bitty_mc.data.name]));
      }
   }
   function openingGame(oParams)
   {
      CLogger.trace("Crib:: openingGame: ");
      var _loc3_;
      if(oParams.room.chat)
      {
         if(this.root.ArkOne != null && this.root.ArkOne.getUser().guest == "0" && this.root.ArkOne.getUser().logged)
         {
            oParams.id = oParams.room.id;
            oParams.zoneid = oParams.zoneid;
            oParams.roomid = "crib";
            this.root.screenMng_mc.openNewScreen("chat",oParams);
            this.bitty_mc.removeJammer();
         }
         else
         {
            this.webAccessDenied(oParams);
         }
      }
      else
      {
         CLogger.trace("Crib:: openingGame: mp = " + oParams.room.mp);
         if(oParams.room.mp == "1")
         {
            CLogger.trace("Crib:: openingGame: Multi Player game");
            if(this.root.ArkOne != null && this.root.ArkOne.getUser().guest == "0" && this.root.ArkOne.getUser().logged)
            {
               CLogger.trace("Crib:: openingGame: ArkOne logged");
               if(this.popup_cl.getPopupByType("mpgame") == null)
               {
                  CLogger.trace("Crib:: openingGame: openMPGamePopup");
                  _loc3_ = this.popup_cl.openMPGamePopup(oParams.room.id,"0",null,"start",oParams);
               }
            }
            else
            {
               CLogger.trace("Crib:: openingGame: ArkOne NO logged");
               this.webAccessDenied(oParams);
            }
         }
         else
         {
            CLogger.trace("Crib:: openingGame: Single Player mode");
            oParams.id = oParams.room.id;
            oParams.zoneid = oParams.zoneid;
            oParams.mode = "0";
            this.root.screenMng_mc.openNewScreen("game",oParams);
            this.bitty_mc.removeJammer();
         }
      }
   }
   function webAccessDenied(oParams)
   {
      CLogger.trace("Crib:: webAccessDenied: hasWebRegistration = " + this.root.User.hasWebRegistration());
      var _loc4_;
      var _loc3_;
      if(this.root.User.hasWebRegistration())
      {
         if(oParams.room.chat)
         {
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("web_login_needs"));
         }
         else
         {
            _loc4_ = this.popup_cl.openMPGamePopup(oParams.room.id,"0",null,"start",oParams);
         }
      }
      else
      {
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("web_reg_needs"));
         CLogger.trace("Crib:: webAccessDenied: server_enabled = " + Boolean(utils.storages.CStaticStorage.getData("server_enabled")));
         if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")))
         {
            CLogger.trace("Crib:: webAccessDenied: openWebRegPopup");
            _loc3_ = this.root.openWebRegPopup(true,this,"openGame",oParams.room.id);
            _loc3_.sGameRoomType = !oParams.room.chat ? "game" : "chat";
            _loc3_.sGameId = oParams.room.id;
            _loc3_.oParams = oParams;
         }
         else if(!oParams.room.chat)
         {
            CLogger.trace("Crib:: webAccessDenied: openMPGamePopup");
            _loc4_ = this.popup_cl.openMPGamePopup(oParams.room.id,"0",null,"start");
         }
      }
      this.bitty_mc.removeJammer();
   }
}
