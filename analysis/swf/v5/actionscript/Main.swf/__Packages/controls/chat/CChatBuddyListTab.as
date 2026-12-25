class controls.chat.CChatBuddyListTab extends MovieClip
{
   var MsgMng;
   var _dp;
   var add_btn;
   var buddy_lb;
   var del_btn;
   var down_btn;
   var kick_btn;
   var kick_locked_btn;
   var moveTime_num;
   var move_bln;
   var phone_btn;
   var phone_locked_btn;
   var popupMng_mc;
   var root_mc;
   var screenMng_mc;
   var up_btn;
   var MAX_BUDDIES = 50;
   function CChatBuddyListTab()
   {
      super();
      this.buddy_lb._visible = false;
      _global.setTimeout(this,"init",1000);
   }
   function init(Void)
   {
      this.root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.popupMng_mc = this.root_mc.popupMng_mc;
      this.screenMng_mc = this.root_mc.screenMng_mc;
      this.MsgMng = this.root_mc.MsgMng;
      this.move_bln = false;
      this.buddy_lb.setStyle("borderStyle","solid");
      this.buddy_lb.setStyle("borderColor",0);
      this.buddy_lb.setStyle("selectionColor",4831186);
      this.buddy_lb.cellRenderer = "buddyCell_mc";
      this.buddy_lb.hScrollPolicy = "off";
      this.buddy_lb.vScrollPolicy = "off";
      this.buddy_lb.rowHeight = 24;
      this.buddy_lb.setSize(this.buddy_lb.width,264);
      this.buddy_lb.multipleSelection = false;
      this.buddy_lb.border_mc._visible = false;
      this._dp = this.root_mc.aBuddyList;
      this.buddy_lb.dataProvider = this._dp;
      this.buddy_lb.vPosition = 0;
      this.buddy_lb._visible = true;
      this.initEvents();
      this.updateButtons();
   }
   function initHint(Void)
   {
      this.add_btn.addHint(this.root_mc.MsgMng.getMsgById("btn_chat_add"));
      this.del_btn.addHint(this.root_mc.MsgMng.getMsgById("btn_chat_del"));
      this.kick_btn.addHint(this.root_mc.MsgMng.getMsgById("btn_chat_kick"));
      this.kick_locked_btn.addHint(this.root_mc.MsgMng.getMsgById("btn_chat_kick_locked"));
      this.phone_btn.addHint(this.root_mc.MsgMng.getMsgById("btn_chat_cc"));
      this.phone_locked_btn.addHint(this.root_mc.MsgMng.getMsgById("btn_chat_cc_locked"));
   }
   function initEvents(Void)
   {
      this.add_btn.onRelease = utils.delegate.DelegateX.create(this,this.onAddBtnRelease);
      this.del_btn.onRelease = utils.delegate.DelegateX.create(this,this.onDelBtnRelease);
      this.kick_btn.onRelease = utils.delegate.DelegateX.create(this,this.onKickBtnRelease);
      this.phone_btn.onRelease = utils.delegate.DelegateX.create(this,this.onPhoneBtnRelease);
      this.up_btn.onPress = utils.delegate.DelegateX.create(this,this.onNavBtnPress,-1);
      this.down_btn.onPress = utils.delegate.DelegateX.create(this,this.onNavBtnPress,1);
      this.up_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this.down_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this.up_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this.down_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
   }
   function onAddBtnRelease(Void)
   {
      this.popupMng_mc.openBuddyListPopup("add",0);
   }
   function onDelBtnRelease(Void)
   {
      var _loc2_ = this.getSelectedPlayer();
      if(_loc2_ != null)
      {
         this.popupMng_mc.openBuddyListPopup("del",0,_loc2_.name,_loc2_.id);
      }
   }
   function onKickBtnRelease(Void)
   {
      var _loc2_ = this.getSelectedPlayer();
      var _loc3_;
      if(_loc2_ != null)
      {
         _loc3_ = this.root_mc.screenMng_mc.getScreenByName("crib_mc").container.ChatPluginMng;
         if(_loc3_ != null)
         {
            this.popupMng_mc.openBuddyListPopup("kick",0,_loc2_.name,_loc2_.id,_loc3_);
         }
      }
   }
   function onPhoneBtnRelease(Void)
   {
      var _loc2_ = this.root_mc.screenMng_mc.getScreenByName("crib_mc").container.ChatPluginMng;
      if(_loc2_ == null)
      {
         _loc2_ = this.root_mc.screenMng_mc.getScreenByName("crib_mc").container.createCribChatPlugin();
         _loc2_.onReceiveCreateRoom = utils.delegate.DelegateX.create(this,this.onRegisterCribChat,_loc2_);
      }
      else if(_loc2_.inviteAllowed())
      {
         this.onRegisterCribChat(_loc2_);
      }
      else
      {
         this.root_mc.popupMng_mc.openPopup("small",this.root_mc.MsgMng.getMsgById("buddy_inv_max"),5);
      }
   }
   function onRegisterCribChat(__chatMng)
   {
      var _loc2_ = this.getSelectedPlayer();
      if(_loc2_ != null && __chatMng != null)
      {
         this.popupMng_mc.openBuddyListPopup("inv",0,_loc2_.name,_loc2_.id,__chatMng,{p:__chatMng.ChatPlugin.sPID,id:__chatMng.ChatPlugin.sBID});
      }
   }
   function onNavBtnPress(__num)
   {
      if(this.move_bln)
      {
         return undefined;
      }
      this.move_bln = true;
      this.moveList(__num);
   }
   function onNavBtnRelease(Void)
   {
      this.root_mc.cteateTempFocus();
      this.move_bln = false;
      _global.clearTimeout(this.moveTime_num);
      this.moveTime_num = null;
   }
   function moveList(__num)
   {
      if(!this.move_bln)
      {
         _global.clearTimeout(this.moveTime_num);
         this.moveTime_num = null;
         return undefined;
      }
      this.buddy_lb.vPosition += __num;
      this.moveTime_num = _global.setTimeout(this,"moveList",330,__num);
   }
   function getSelectedPlayer(Void)
   {
      return this.buddy_lb.selectedItem;
   }
   function onSelectPlayer(__index)
   {
      this.buddy_lb.selectedIndex = __index;
      this.updateButtons();
   }
   function updateButtons(Void)
   {
      var _loc2_ = this.getSelectedPlayer();
      this.add_btn._visible = true;
      this.del_btn.enabled = _loc2_ != null;
      var _loc3_ = this.screenMng_mc.getTop();
      if(_loc3_.type == "crib" && _loc2_ != null)
      {
         this.phone_btn._visible = _loc2_.inCrib == 0 && _loc2_.online == "1" && _loc2_.status == "0" && this.root_mc.User.hasPhone();
         this.kick_btn._visible = _loc2_.inCrib == 1;
      }
      else
      {
         this.phone_btn._visible = false;
         this.kick_btn._visible = false;
      }
   }
   function checkFChatAccess(Void)
   {
      return this.root_mc.User.hasCPhone();
   }
}
