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
   var head_mc;
   var hoodwink_mc;
   var mainMenu_btn;
   var map_mc;
   var mcBtn;
   var mcBtnBg;
   var mcMenu;
   var msg1_txt;
   var msg_txt;
   var nShowMsgInterval;
   var nShowMsgTime;
   var name_txt;
   var next_mc;
   var onEnterFrame;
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
      this.mcMenu.init(this,this.xmlMenu);
      this.btnMyStaff.onRelease = mx.utils.Delegate.create(this,this.showMenu);
      this.btnCrib.onRelease = mx.utils.Delegate.create(this,this.onCribClick);
      this.btnMap.onRelease = mx.utils.Delegate.create(this,this.onMapClick);
      this.volume_btn.onRelease = mx.utils.Delegate.create(this,this.onVolumeClick);
      this.mainMenu_btn.onRelease = mx.utils.Delegate.create(this,this.onMainMenuClick);
      this.btnMyStaff.tabEnabled = false;
      this.btnCrib.tabEnabled = false;
      this.btnMap.tabEnabled = false;
      this.volume_btn.tabEnabled = false;
      this.mainMenu_btn.tabEnabled = false;
      this.hideMap();
      this.showName(this.owner.User.getName());
      this.showBalance(String(this.owner.User.getBalance()));
      this.back4_btn = this.mcBtn.back4_btn;
      this.button_arr = new Array(this.btnMyStaff,this.back1_btn,this.back2_btn,this.back3_btn,this.back4_btn);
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
   }
   function setVisibleBtn(flag)
   {
      this.btnCrib._visible = flag;
      this.btnMap._visible = flag;
      this.mcBtnBg._visible = flag;
   }
   function showBtomHUD(Void)
   {
      this._visible = true;
      this.btnMyStaff._visible = true;
      this.showHoodwink();
      if(this.screenMng_mc.crib_mc != null)
      {
         this.setVisibleBtn(false);
         return undefined;
      }
      this.setVisibleBtn(!this.isCribOpen());
   }
   function showHoodwink(Void)
   {
      this.hoodwink_mc._visible = this.owner.User.hasTalisman();
   }
   function setVisibleBtnAll(flag)
   {
      if(flag)
      {
         this.showHoodwink();
      }
      else
      {
         this.hoodwink_mc._visible = false;
      }
      this.btnMyStaff._visible = flag;
      this.setVisibleBtn(flag);
   }
   function hideBtomHUD(Void)
   {
      this.gotoAndStop(1);
      this._visible = false;
      this.btnMyStaff._visible = false;
      this.hoodwink_mc._visible = false;
      this.setVisibleBtn(false);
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
      this.name_txt.text = strName;
   }
   function showBalance(strBalans)
   {
      this.balance_txt.text = this.owner.Format.triadFormatter(parseInt(strBalans));
   }
   function showMessage(__msg, __time)
   {
      if(__msg == null)
      {
         return undefined;
      }
      clearInterval(this.nShowMsgInterval);
      this.msg_txt.text = __msg;
      this.msg1_txt.text = __msg;
      var _loc3_ = __time != null ? __time * 1000 : this.nShowMsgTime;
      this.nShowMsgInterval = setInterval(this,"clearMessage",_loc3_);
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         this.screenMng_mc.getScreenByName("cribViewer_mc").container.showMessage(__msg);
      }
   }
   function clearMessage(Void)
   {
      clearInterval(this.nShowMsgInterval);
      this.msg_txt.text = "";
      this.msg1_txt.text = "";
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         this.screenMng_mc.getScreenByName("cribViewer_mc").container.showMessage("");
      }
   }
   function isCribOpen(Void)
   {
      return CScreen(this.screenMng_mc.getOpenScreen()) == this.screenMng_mc.crib_mc;
   }
   function isLivingRoomShow(Void)
   {
      return this.getOpenScreen().getRooms()[0]._visible;
   }
   function getOpenScreen(Void)
   {
      return CScreen(this.screenMng_mc.getOpenScreen());
   }
   function onLoadClick(Void)
   {
      if(this.isLivingRoomShow())
      {
         this.popupMng_mc.playClickSFX();
         this.popupMng_mc.openPopup("loadCrib",this.MsgMng.getMsgById("crib_living_load"),0,this.getOpenScreen().getActiveRoom(),"onLoadClick");
      }
   }
   function onClearClick(Void)
   {
      if(this.isLivingRoomShow())
      {
         this.popupMng_mc.playClickSFX();
         this.popupMng_mc.openPopup("small",this.MsgMng.getMsgById("crib_living_clea"),0,this.getOpenScreen().getActiveRoom(),"onClearClick");
      }
   }
   function onSaveClick(Void)
   {
      if(this.isLivingRoomShow())
      {
         this.popupMng_mc.playClickSFX();
         this.getOpenScreen().getActiveRoom().onSaveClick();
         this.popupMng_mc.openPopup("saveCrib",this.MsgMng.getMsgById("crib_living_save"),0,this.getOpenScreen().getActiveRoom(),"onSaveClick","aaaa");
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
