class CToolBar extends MovieClip
{
   var MsgMng;
   var back1_btn;
   var back2_btn;
   var back3_btn;
   var back4_btn;
   var balance_txt;
   var btnCrib;
   var btnMap;
   var btnMyStaff;
   var btnSec;
   var button_arr;
   var chatMng_mc;
   var chat_btn;
   var chat_closed_hint;
   var chat_disabled_hint;
   var chat_nophone_hint;
   var chat_opened_hint;
   var click_trunk_sfx;
   var coconut_mc;
   var container_mc;
   var familiar_mc;
   var flashInt;
   var head_mc;
   var hud2_mc;
   var mainMenu_btn;
   var map_mc;
   var mcBtn;
   var mcBtnBg;
   var mcMenu;
   var msg_fmt;
   var msg_txt;
   var nShowMsgInterval;
   var nShowMsgTime;
   var name_txt;
   var next_mc;
   var onEnterFrame;
   var online_mc;
   var owner;
   var popupMng_mc;
   var screenMng_mc;
   var strBalance;
   var strName;
   var volumeTab_mc;
   var volume_btn;
   var xmlMenu;
   var xmlUserProfile;
   function CToolBar()
   {
      super();
      this.owner = this._parent;
      this.nShowMsgTime = 5000;
   }
   function setData(xml)
   {
      this.strName = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","");
      this.strBalance = utils.xml.CXMLUtils.getAttributeAsString(xml,"balance","");
      this.xmlMenu = utils.xml.CXMLUtils.findChildByName(xml,"menu",true);
      this.xmlUserProfile = xml;
      this.init();
   }
   function generateXML(Void)
   {
      return this.xmlMenu;
   }
   function init(Void)
   {
      this.MsgMng = this.owner.MsgMng;
      this.popupMng_mc = this.owner.popupMng_mc;
      this.screenMng_mc = this.owner.screenMng_mc;
      this.msg_fmt = this.msg_txt.getTextFormat();
      this.msg_fmt.font = "DefFont_b";
      this.msg_txt.setTextFormat(this.msg_fmt);
      this.msg_txt.setNewTextFormat(this.msg_fmt);
      this.msg_txt.embedFonts = true;
      var _loc2_ = this.name_txt.getTextFormat();
      _loc2_.font = "DefFont_b";
      this.name_txt.setTextFormat(_loc2_);
      this.name_txt.setNewTextFormat(_loc2_);
      this.name_txt.embedFonts = true;
      _loc2_ = this.balance_txt.getTextFormat();
      _loc2_.font = "DefFont_b";
      this.balance_txt.setTextFormat(_loc2_);
      this.balance_txt.setNewTextFormat(_loc2_);
      this.balance_txt.embedFonts = true;
      false;
      this.mcMenu.init(this,this.xmlMenu);
      this.btnMyStaff.onRelease = mx.utils.Delegate.create(this,this.showMenu);
      this.btnCrib.onRelease = mx.utils.Delegate.create(this,this.onCribClick);
      this.btnMap.onRelease = mx.utils.Delegate.create(this,this.onMapClick);
      this.volume_btn.onRelease = mx.utils.Delegate.create(this,this.onVolumeClick);
      this.mainMenu_btn.onRelease = mx.utils.Delegate.create(this,this.onMainMenuClick);
      this.chat_btn.onRelease = mx.utils.Delegate.create(this,this.onChatClick);
      this.hud2_mc.magicBox_btn.onRelease = mx.utils.Delegate.create(this,this.onMagicBoxClick);
      this.hud2_mc.launch_btn.onRelease = mx.utils.Delegate.create(this,this.onLaunchClick);
      this.hud2_mc.trunk_btn.onRelease = mx.utils.Delegate.create(this,this.onTrunkClick);
      this.hud2_mc.magicbox_hl_mc.gotoAndStop(1);
      this.hud2_mc.launch_hl_mc.gotoAndStop(1);
      this.hud2_mc.trunk_hl_mc.gotoAndStop(1);
      this.familiar_mc._btn.onRelease = mx.utils.Delegate.create(this,this.onFamiliarClick);
      this.btnMyStaff.tabEnabled = false;
      this.btnCrib.tabEnabled = false;
      this.btnMap.tabEnabled = false;
      this.volume_btn.tabEnabled = false;
      this.mainMenu_btn.tabEnabled = false;
      this.hideMap();
      this.showName(this.owner.User.getName());
      this.showBalance(String(this.owner.User.getBalance()));
      this.showBalanceCoconut(String(this.owner.User.getBalance("coconuts")));
      this.back4_btn = this.mcBtn.back4_btn;
      this.button_arr = new Array(this.btnMyStaff,this.back1_btn,this.back2_btn,this.back3_btn,this.back4_btn);
      this.showTrunk();
      this.hideBtomHUD();
      this.volumeTab_mc.init(this);
      this.initHint();
   }
   function initHint(Void)
   {
      this.btnMyStaff.addHint(this.MsgMng.getMsgById("btn_staff"));
      this.btnCrib.addHint(this.MsgMng.getMsgById("btn_crib"));
      this.btnMap.addHint(this.MsgMng.getMsgById("btn_map"));
      this.volume_btn.addHint(this.MsgMng.getMsgById("btn_snd"));
      this.mainMenu_btn.addHint(this.MsgMng.getMsgById("btn_menu"));
      this.hud2_mc.magicBox_btn.addHint(this.MsgMng.getMsgById("btn_magicbox"));
      this.hud2_mc.launch_btn.addHint(this.MsgMng.getMsgById("btn_rocket"));
      this.hud2_mc.trunk_btn.addHint(this.MsgMng.getMsgById("btn_trunk"));
      this.familiar_mc._btn.addHint(this.MsgMng.getMsgById("btn_familiar"));
      this.chat_opened_hint = this.MsgMng.getMsgById("btn_chat_opened");
      this.chat_closed_hint = this.MsgMng.getMsgById("btn_chat_closed");
      this.chat_nophone_hint = this.MsgMng.getMsgById("btn_chat_nophone");
      this.chat_disabled_hint = this.MsgMng.getMsgById("btn_chat_disabled");
   }
   function initChatBtn(Void)
   {
      CLogger.trace("ToolBar::initChatBtn:  " + this.owner.User.sGName);
      var _loc2_;
      if(!this.owner.User.hasWebRegistration())
      {
         this.chat_btn._visible = false;
      }
      else
      {
         this.chat_btn._visible = true;
         if(this.owner.ArkOne.getUser().guest == "0" && this.owner.ArkOne.getUser().logged)
         {
            if(this.owner.User.hasCPhone())
            {
               this.chat_btn.addHint(this.chat_closed_hint);
            }
            else
            {
               _loc2_ = this.screenMng_mc.getTop();
               if(Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")) || _loc2_ != null && (_loc2_.type == "chat" || _loc2_.type == "crib_chat" || _loc2_.type == "crib" && this.owner.User.hasPhone()))
               {
                  this.chat_btn.addHint(this.chat_closed_hint);
               }
               else
               {
                  this.chat_btn.addHint(this.chat_nophone_hint);
               }
            }
         }
         else
         {
            this.chat_btn.addHint(this.chat_disabled_hint);
         }
      }
   }
   function getListContainer(Void)
   {
      return this.mcMenu.getListContainer();
   }
   function getCatContainer(Void)
   {
      return this.mcMenu.getCategoryComponent();
   }
   function getFillObject(Void)
   {
      return this.mcMenu.getFillObject();
   }
   function showMenu(Void)
   {
      CLogger.trace("CToolBar::showMenu: ");
      this.popupMng_mc.playClickSFX();
      if(this.isCribOpen())
      {
         this.mcMenu.gotoAndStop(2);
         this.setVisibleBtn(false);
      }
      else
      {
         this.mcMenu.gotoAndStop(1);
         this.setVisibleBtn(true);
      }
      if(this._currentframe == 1)
      {
         this.getOpenScreen().showMenu();
         this.play();
      }
      else if(this._currentframe == 7)
      {
         this.getOpenScreen().hideMenu();
         this.setVisibleBtn(this.isCribOpen() == false);
         this.play();
      }
      this.setChatVisible(false);
   }
   function setVisibleBtn(flag)
   {
      if(utils.storages.CStaticStorage.getData("playing_chat"))
      {
         return undefined;
      }
      this.btnCrib._visible = flag;
      this.btnMap._visible = flag;
      this.mcBtnBg._visible = flag;
      if(utils.storages.CStaticStorage.getData("isLivingRoom") != null && utils.storages.CStaticStorage.getData("isLivingRoom") == true || utils.storages.CStaticStorage.getData("isGarage") != null && utils.storages.CStaticStorage.getData("isGarage") == true)
      {
         this.mcMenu.setVisibleBtn(true);
      }
      else
      {
         this.mcMenu.setVisibleBtn(false);
      }
   }
   function showBtomHUD(Void)
   {
      this._visible = true;
      this.btnMyStaff._visible = true;
      this.hud2_mc._visible = true;
      if(this.screenMng_mc.crib_mc != null || this.screenMng_mc.cribChat_mc != null)
      {
         this.setVisibleBtn(false);
         return undefined;
      }
      this.setVisibleBtn(!this.isCribOpen());
   }
   function showHoodwink(flag)
   {
      this.popupMng_mc.getPopupByType("magic_box").content_mc.code_mc.setItems();
      this.hlMagicBox();
   }
   function showPineapple(flag)
   {
      this.popupMng_mc.getPopupByType("magic_box").content_mc.code_mc.setItems();
      this.hlMagicBox();
   }
   function showDreamcatcher(flag)
   {
      this.popupMng_mc.getPopupByType("magic_box").content_mc.code_mc.setItems();
      this.hlMagicBox();
   }
   function showQuest(flag)
   {
      this.popupMng_mc.getPopupByType("launch").content_mc.code_mc.setItems();
      this.hlLaunch();
   }
   function showTrunk(Void)
   {
      if(this.owner.User.findMilestone("53") != null || this.owner.User.findMilestone("54") != null)
      {
         this.hud2_mc.trunk_hl_mc._visible = true;
         this.hud2_mc.trunk_btn._visible = true;
         this.hud2_mc.bg_mc.gotoAndStop("trunk");
      }
      else
      {
         this.hud2_mc.trunk_hl_mc._visible = false;
         this.hud2_mc.trunk_btn._visible = false;
         this.hud2_mc.bg_mc.gotoAndStop(1);
      }
   }
   function hlTrunk(Void)
   {
      this.hud2_mc.trunk_hl_mc.play();
   }
   function hlLaunch(Void)
   {
      this.hud2_mc.launch_hl_mc.play();
   }
   function hlMagicBox(Void)
   {
      this.hud2_mc.magicbox_hl_mc.play();
   }
   function setVisibleBtnAll(flag)
   {
      this.hud2_mc._visible = flag;
      this.btnMyStaff._visible = flag;
      this.setVisibleBtn(flag);
   }
   function hideBtomHUD(Void)
   {
      this.gotoAndStop(1);
      this._visible = false;
      this.setVisibleBtnAll(false);
   }
   function setSecurity(blnFlag)
   {
      this.btnSec._visible = blnFlag;
   }
   function isShowMenu(Void)
   {
      return this._currentframe > 1;
   }
   function showName(strName)
   {
      this.name_txt.text = strName.toUpperCase();
   }
   function showCoconut(__bln)
   {
      this.coconut_mc._visible = __bln;
   }
   function showBalance(strBalans)
   {
      this.balance_txt.text = this.owner.Format.triadFormatter(parseInt(strBalans));
   }
   function showBalanceCoconut(strBalans)
   {
      this.coconut_mc.balance_txt.text = this.owner.Format.triadFormatter(parseInt(strBalans));
   }
   function showMessage(__msg, __time)
   {
      if(__msg == null)
      {
         return undefined;
      }
      __msg = __msg.toUpperCase();
      clearInterval(this.nShowMsgInterval);
      this.msg_txt.setTextFormat(this.msg_fmt);
      this.msg_txt.setNewTextFormat(this.msg_fmt);
      this.msg_txt._y = 1;
      this.msg_txt.text = __msg;
      var _loc3_ = this.msg_txt.getTextFormat();
      var _loc2_ = _loc3_.size;
      while(_loc2_ >= 8)
      {
         if(this.msg_txt.textWidth <= this.msg_txt.width - 2)
         {
            break;
         }
         _loc3_.size--;
         this.msg_txt.setTextFormat(_loc3_);
         _loc2_ = _loc2_ - 1;
      }
      this.msg_txt._y += (this.msg_txt.height - 2 - this.msg_txt.textHeight) / 2;
      var _loc5_ = __time != null ? __time * 1000 : this.nShowMsgTime;
      this.nShowMsgInterval = setInterval(this,"clearMessage",_loc5_);
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         this.screenMng_mc.getScreenByName("cribViewer_mc").container.showMessage(__msg);
      }
   }
   function clearMessage(Void)
   {
      clearInterval(this.nShowMsgInterval);
      this.msg_txt.text = "";
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         this.screenMng_mc.getScreenByName("cribViewer_mc").container.showMessage("");
      }
   }
   function isCribOpen(Void)
   {
      var _loc2_ = this.screenMng_mc.getTop();
      return _loc2_ != null && (_loc2_.type == "crib_chat" || _loc2_.type == "crib");
   }
   function isLivingRoomShow(Void)
   {
      return this.getOpenScreen().getRooms()[0]._visible;
   }
   function isGarageShow(Void)
   {
      return this.getOpenScreen().getRooms()[3]._visible;
   }
   function getOpenScreen(Void)
   {
      return CScreen(this.screenMng_mc.getOpenScreen());
   }
   function onMagicBoxClick(Void)
   {
      this.popupMng_mc.playClickSFX();
      this.hud2_mc.magicbox_hl_mc.gotoAndStop(1);
      this.popupMng_mc.openSmartPopup("magic_box",null);
   }
   function onLaunchClick(Void)
   {
      this.popupMng_mc.playClickSFX();
      this.hud2_mc.launch_hl_mc.gotoAndStop(1);
      this.popupMng_mc.openSmartPopup("launch",null);
   }
   function onTrunkClick(Void)
   {
      this.playClickTrunkSFX();
      this.hud2_mc.trunk_hl_mc.gotoAndStop(1);
      this.popupMng_mc.openSmartPopup("trunk_sm",null);
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.owner.User.data_xml,"firstclickontrunk",true);
      if(_loc2_ == null)
      {
         this.popupMng_mc.openSmartPopup("trunk_help",null);
         _loc2_ = this.owner.User.addNewNode(this.owner.User.data_xml,"firstclickontrunk");
      }
   }
   function onFamiliarClick(Void)
   {
      this.popupMng_mc.playClickSFX();
      var _loc3_;
      var _loc4_ = this.owner.User._Trunk.dpFamiliars.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.owner.User._Trunk.dpFamiliars[_loc2_].data == this.owner.User._Trunk._oFamiliar)
         {
            _loc3_ = _loc2_;
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc5_;
      if(_loc3_ != null)
      {
         _loc5_ = _loc3_ != _loc4_ - 1 ? _loc3_ + 1 : 0;
         if(_loc5_ != _loc3_)
         {
            this.owner.User._Trunk.setFamiliar(this.owner.User._Trunk.dpFamiliars[_loc5_]);
         }
      }
   }
   function playClickTrunkSFX(Void)
   {
      if(this.click_trunk_sfx == null)
      {
         this.click_trunk_sfx = this.attachMovie("soundfx_mc","click_trunk_sfx",this.getNextHighestDepth());
         this.click_trunk_sfx.bStartAfterLoading = true;
         this.click_trunk_sfx.init("click_trunk");
      }
      else
      {
         this.click_trunk_sfx.playSound(1);
      }
   }
   function onLoadClick(Void)
   {
      var _loc2_;
      if(this.isLivingRoomShow() || this.isGarageShow())
      {
         this.popupMng_mc.playClickSFX();
         _loc2_ = this.getOpenScreen().getRooms()[0];
         this.popupMng_mc.openPopup("loadCrib",this.MsgMng.getMsgById("crib_living_load"),0,_loc2_,"onLoadClick");
      }
   }
   function onClearClick(Void)
   {
      if(this.isLivingRoomShow())
      {
         this.popupMng_mc.playClickSFX();
         this.popupMng_mc.openPopup("small",this.MsgMng.getMsgById("crib_living_clea"),0,this.getOpenScreen().getActiveRoom(),"onClearClick");
      }
      else if(this.isGarageShow())
      {
         this.popupMng_mc.playClickSFX();
         this.popupMng_mc.openPopup("small",this.MsgMng.getMsgById("crib_living_clea"),0,this.getOpenScreen().getActiveRoom(),"onClearClick");
      }
   }
   function onSaveClick(Void)
   {
      var _loc2_;
      if(this.isLivingRoomShow() || this.isGarageShow())
      {
         _loc2_ = this.getOpenScreen().getRooms()[0];
         this.popupMng_mc.playClickSFX();
         _loc2_.onSaveClick();
         this.popupMng_mc.openPopup("saveCrib",this.MsgMng.getMsgById("crib_living_save"),0,_loc2_,"onSaveClick","aaaa");
      }
   }
   function onCribClick(Void)
   {
      this.popupMng_mc.playClickSFX();
      this.screenMng_mc.openCrib();
      this.hideMap();
      this.hideBtomHUD();
      var _loc2_ = this.screenMng_mc.getScreenByName("station_mc");
      if(_loc2_ != null)
      {
         _loc2_.container.station_mc.setOpenRoom();
      }
   }
   function onMapClick(Void)
   {
      this.popupMng_mc.playClickSFX();
      var _loc2_ = this.map_mc._visible;
      this.map_mc._visible = !_loc2_;
   }
   function hideMap(Void)
   {
      this.map_mc._visible = false;
   }
   function onVolumeClick(Void)
   {
      this.popupMng_mc.playClickSFX();
      if(this.volumeTab_mc._visible)
      {
         this.volumeTab_mc.hide();
      }
      else
      {
         this.volumeTab_mc.show();
      }
   }
   function onMainMenuClick(Void)
   {
      this.popupMng_mc.playClickSFX();
      this.popupMng_mc.openMenuPopUp();
   }
   function updateCounter(id, count, used)
   {
      var _loc3_ = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      var _loc2_ = _loc3_.screenMng_mc.getTop();
      if(utils.storages.CStaticStorage.getData("IS_VIEWER") || _loc2_.type == "crib_chat")
      {
         return undefined;
      }
      this.mcMenu.updateCounter(id,count,used);
   }
   function chechHitTest(__x, __y)
   {
      var _loc2_ = {x:__x,y:__y};
      this.globalToLocal(_loc2_);
      return this.mcBtn.hitTest(__x,__y,true);
   }
   function updateBittyByte(__bb)
   {
      if(this.head_mc.prev_mc == null || this.head_mc.prev_mc == this.head_mc.container2_mc)
      {
         this.head_mc.prev_mc = this.head_mc.container1_mc;
         this.head_mc.next_mc = this.head_mc.container2_mc;
      }
      else
      {
         this.head_mc.prev_mc = this.head_mc.container2_mc;
         this.head_mc.next_mc = this.head_mc.container1_mc;
      }
      this.head_mc.gotoAndStop(1);
      this.head_mc.next_mc.container_mc.removeMovieClip();
      this.head_mc.next_mc.createEmptyMovieClip("container_mc",1);
      this.head_mc.next_mc.container_mc.loadMovie(utils.storages.CStaticStorage.getData("PATH_BITTY") + __bb.url);
      this.head_mc.next_mc._visible = false;
      this.head_mc.onEnterFrame = function()
      {
         if(this.next_mc.container_mc.getBytesTotal() == this.next_mc.container_mc.getBytesLoaded() && this.next_mc.container_mc._width > 0)
         {
            this.next_mc.container_mc.gotoAndStop("head");
            this.gotoAndPlay("switch");
            delete this.onEnterFrame;
         }
      };
      this.chatMng_mc.updateBittyByte(__bb);
   }
   function setFamiliar(__fam)
   {
      CLogger.trace("ToolBar::setFamiliar: " + __fam + " " + __fam.iconurl);
      this.familiar_mc._visible = false;
      this.familiar_mc.container_mc.removeMovieClip();
      if(__fam != null)
      {
         this.familiar_mc._btn._visible = this.owner.User._Trunk.dpFamiliars.length > 1;
         this.familiar_mc.createEmptyMovieClip("container_mc",1);
         this.familiar_mc.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_TRUNK")) + __fam.iconurl);
         this.familiar_mc.onEnterFrame = function()
         {
            if(this.container_mc.getBytesTotal() == this.container_mc.getBytesLoaded() && this.container_mc._width > 0)
            {
               this.container_mc.gotoAndPlay("hud");
               this._visible = true;
               this.onEnterFrame = null;
            }
         };
      }
   }
   function onChatClick(Void)
   {
      if(this.owner.ArkOne.getUser().logged)
      {
         if(this.isChatHUDAvailable())
         {
            this.setChatVisible(!this.chatMng_mc._visible);
         }
      }
   }
   function isChatHUDAvailable(Void)
   {
      var _loc2_ = this.screenMng_mc.getTop();
      var _loc3_ = this.owner.User.hasCPhone() || Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")) || _loc2_ != null && (_loc2_.type == "chat" || _loc2_.type == "crib_chat" || _loc2_.type == "crib" && this.owner.User.hasPhone());
      CLogger.trace("CToolBar::isChatHUDAvailable: " + _loc3_);
      return _loc3_;
   }
   function startFlashing(Void)
   {
      if(!this.chatMng_mc._visible && this.isChatHUDAvailable())
      {
         _global.clearTimeout(this.flashInt);
         this.flashInt = _global.setTimeout(this,"stopFlashing",15000);
         this.online_mc.outline_mc.play();
      }
   }
   function stopFlashing(Void)
   {
      _global.clearTimeout(this.flashInt);
      this.online_mc.outline_mc.gotoAndStop(1);
   }
   function setChatVisible(__bln)
   {
      CLogger.trace("CToolBar::setChatVisible: " + __bln);
      this.setBtnVisible(!__bln);
      this.chatMng_mc.setVisible(__bln);
      if(__bln)
      {
         this.stopFlashing();
         this.chat_btn.addHint(this.chat_opened_hint);
         this.gotoAndStop(1);
      }
      else
      {
         this.initChatBtn();
      }
   }
   function setBtnVisible(__bln)
   {
      if(utils.storages.CStaticStorage.getData("playing_chat") && !__bln || !utils.storages.CStaticStorage.getData("playing_chat"))
      {
         this.btnCrib._visible = __bln;
         this.btnMap._visible = __bln;
         this.mcBtnBg._visible = __bln;
         this.btnMyStaff.enabled = __bln;
      }
      this.btnMyStaff.enabled = !Boolean(utils.storages.CStaticStorage.getData("playing_chat"));
      if(this.isCribOpen())
      {
         this.mcMenu.gotoAndStop(2);
         this.setVisibleBtn(false);
         this.btnMyStaff.enabled = true;
      }
   }
   function createPhantom(item, _dep)
   {
      var _loc2_ = this._parent.createEmptyMovieClip("phantom" + item.getDepth().toString(),this.getDepth() + _dep);
      _loc2_._visible = false;
      var _loc4_ = _loc2_.createEmptyMovieClip("container",10);
      _loc4_._x = item.offsetx;
      _loc4_._y = item.offsety;
      _loc4_.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + item.fill);
      _loc2_._xscale = item.scale;
      _loc2_.item = item;
      return _loc2_;
   }
   function getRBin(Void)
   {
      return this.mcMenu.getRBin();
   }
   function blockAllBtn(bln)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.button_arr.length)
      {
         if(!bln)
         {
            this.button_arr[_loc2_].oldEnabled = this.button_arr[_loc2_].enabled;
            this.button_arr[_loc2_].enabled = false;
         }
         else
         {
            this.button_arr[_loc2_].enabled = this.button_arr[_loc2_].oldEnabled;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
