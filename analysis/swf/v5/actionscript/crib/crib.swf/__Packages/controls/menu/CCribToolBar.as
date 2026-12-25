class controls.menu.CCribToolBar extends MovieClip
{
   var leave_btn;
   var loadCrib_mc;
   var menu_mc;
   var msg_fmt;
   var msg_txt;
   var nShowMsgInterval;
   var nShowMsgTime;
   var nameCrib_str;
   var onEnterFrame;
   var root_mc;
   function CCribToolBar()
   {
      super();
      this.onEnterFrame = function()
      {
         if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
         {
            _global.setTimeout(this,"init",50);
            this.onEnterFrame = null;
         }
      };
   }
   function init(Void)
   {
      this.root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.msg_fmt = this.msg_txt.getTextFormat();
      this.msg_fmt.font = "DefFont_b";
      this.msg_txt.setTextFormat(this.msg_fmt);
      this.msg_txt.setNewTextFormat(this.msg_fmt);
      this.msg_txt.embedFonts = true;
      this.leave_btn.onRelease = utils.delegate.DelegateX.create(this,this.onMenuBtnClick);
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
         _loc3_.size = _loc3_.size - 1;
         this.msg_txt.setTextFormat(_loc3_);
         _loc2_ = _loc2_ - 1;
      }
      this.msg_txt._y += (this.msg_txt.height - 2 - this.msg_txt.textHeight) / 2;
      var _loc5_ = __time != null ? __time * 1000 : this.nShowMsgTime;
      this.nShowMsgInterval = setInterval(this,"clearMessage",_loc5_);
   }
   function clearMessage(Void)
   {
      clearInterval(this.nShowMsgInterval);
      this.msg_txt.text = this._parent.container.room_mc.getCribName();
   }
   function onMenuBtnClick(Void)
   {
      if(this.menu_mc == null)
      {
         this.menu_mc = this.attachMovie("menu_mc","menu_mc",100);
         this.root_mc.popupMng_mc.popupSfx_mc.playSound(1);
      }
   }
   function onCloseMenuBtnClick(Void)
   {
      this.menu_mc.removeMovieClip();
      this.menu_mc = null;
   }
   function clickOnLeaveGame(Void)
   {
      _global.setTimeout(this._parent.container.room_mc,"onLeaveClick",10,this._parent);
   }
   function openLoadCrib(__mode)
   {
      var _loc2_;
      if(__mode == "friends")
      {
         _loc2_ = "input";
         this.root_mc.popupMng_mc.popupSfx_mc.playSound(1);
      }
      else
      {
         if(__mode != "random")
         {
            return undefined;
         }
         _loc2_ = "wait";
         this.getRandomCrib();
      }
      if(this.loadCrib_mc == null)
      {
         this.loadCrib_mc = this._parent.openLoadCrib(_loc2_,this);
      }
      else
      {
         this.loadCrib_mc.gotoAndStop(_loc2_);
      }
   }
   function correctOpenCrib(Void)
   {
      this.closeLoadCrib();
      this.onCloseMenuBtnClick();
   }
   function closeLoadCrib(Void)
   {
      this._parent.closeLoadCrib();
      this.loadCrib_mc = null;
   }
   function getRandomCrib(Void)
   {
      this.nameCrib_str = "";
      this.root_mc.Comm.sendLoadCrib("");
   }
   function getFriendsCrib(__name)
   {
      if(__name == undefined || __name == "")
      {
         this.root_mc.popupMng_mc.openPopup("small",this.root_mc.MsgMng.getMsgById("station_m_name"),5);
         return undefined;
      }
      this.nameCrib_str = __name;
      this.root_mc.Comm.sendLoadCrib(this.nameCrib_str);
      this.loadCrib_mc.sLabel = "wait";
      this.loadCrib_mc.gotoAndStop("wait");
   }
   function setVisibleBtnAll(__bln)
   {
      this.leave_btn._visible = __bln;
   }
}
