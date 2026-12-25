class controls.popup.CChallengeFriendsPopUp extends CSmartPopup
{
   var _MsgMng;
   var _User;
   var _aBtnLabels;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   var buddy_lb;
   var moveTime_num;
   var move_bln;
   function CChallengeFriendsPopUp()
   {
      super();
      this._mcPopup.type = "challenge_friend";
      this.init();
   }
   function init(Void)
   {
      super.init();
      this._oParams = this._mcPopup.oParams;
      this._aBtnLabels.challengebuddy_btn = this._MsgMng.getMsgById("label_cf_send");
      this._aBtnLabels.cancel_btn = this._MsgMng.getMsgById("label_cf_cancel");
      this.buddy_lb = this._mcSmartPopup.buddy_lb;
      this.buddy_lb._visible = false;
      this._mcSmartPopup.challengebuddy_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnChallengeBuddy);
      this._mcSmartPopup.challengebuddy_btn.enabled = false;
      this._mcSmartPopup.cancel_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.add_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnAddBuddy);
      this.setDefaultFont(this._mcSmartPopup.name_txt);
      this._mcSmartPopup.name_txt.restrict = "A-Za-z0-9Г‡ГјГ©ГўГ¤Г ГҐГ§ГЄГ«ГЁГЇГ®Г¬Г„Г…Г‰Г¦Г†ГґГ¶ГІГ»Г№ГїГ–ГњГёГГЎГ­ГіГєГ±Г‘ГЃГ‚ГЂГЈГѓГ°ГђГЉГ‹Г€Д±ГЌГЋГЏГЊГ“ГџГ”Г’ГµГ•ГѕГћГљГ›Г™ГЅГќ";
      this._mcSmartPopup.name_txt.maxChars = 20;
      this.buddy_lb.setStyle("borderStyle","solid");
      this.buddy_lb.setStyle("borderColor",0);
      this.buddy_lb.setStyle("selectionColor",4831186);
      this.buddy_lb.cellRenderer = "buddyCell_mc";
      this.buddy_lb.hScrollPolicy = "off";
      this.buddy_lb.vScrollPolicy = "off";
      this.buddy_lb.rowHeight = 24;
      this.buddy_lb.setSize(this.buddy_lb.width,216);
      this.buddy_lb.multipleSelection = false;
      this.buddy_lb.border_mc._visible = false;
      this.buddy_lb.dataProvider = this._mcRoot.aBuddyList;
      this.buddy_lb.vPosition = 0;
      this.buddy_lb._visible = true;
      this._mcSmartPopup.up_btn.onPress = utils.delegate.DelegateX.create(this,this.onNavBtnPress,-1);
      this._mcSmartPopup.down_btn.onPress = utils.delegate.DelegateX.create(this,this.onNavBtnPress,1);
      this._mcSmartPopup.up_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this._mcSmartPopup.down_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this._mcSmartPopup.up_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this._mcSmartPopup.down_btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onNavBtnRelease);
      this._mcSmartPopup.onSelectPlayer = utils.delegate.DelegateX.create(this,this.onSelectPlayer);
      if(this._oParams.data_xml != null)
      {
         this.showTn(this._oParams.data_xml);
      }
      this._mcPopup._visible = true;
   }
   function showTn(__xml)
   {
      var _loc2_ = this._mcSmartPopup.attachMovie("tn_mc","tn_mc",10,{_x:230,_y:120}).init(__xml,this,"cf");
   }
   function onSelectPlayer(__index)
   {
      this.buddy_lb.selectedIndex = __index;
      this.updateChallengeBtn();
   }
   function updateChallengeBtn(Void)
   {
      var _loc2_ = this.getSelectedPlayer();
      this._mcSmartPopup.challengebuddy_btn.enabled = _loc2_ != null && _loc2_.online == "1" && (_loc2_.status == "0" || _loc2_.status == "2" || _loc2_.status == "3");
   }
   function clickOnAddBuddy(Void)
   {
      var _loc2_ = this._mcSmartPopup.name_txt.text;
      var _loc3_;
      if(_loc2_ == "")
      {
         _loc3_ = this._MsgMng.getMsgById("buddy_add_noname");
         this._mcPopupMng.openPopup("small",_loc3_,5);
         return undefined;
      }
      if(_loc2_ == this._User.getName())
      {
         _loc3_ = this._MsgMng.getMsgById("buddy_add_r6");
         this._mcPopupMng.openPopup("small",_loc3_,5);
         return undefined;
      }
      this._mcRoot.UserPlugin.sendAddBuddy(_loc2_);
      this._mcSmartPopup.name_txt.text = "";
   }
   function clickOnChallengeBuddy(Void)
   {
      var _loc2_ = this.getSelectedPlayer();
      var _loc3_;
      if(_loc2_ != null && _loc2_.online == "1" && (_loc2_.status == "0" || _loc2_.status == "2" || _loc2_.status == "3"))
      {
         if(this._oParams.yesEvent != null)
         {
            this._oParams.yesEvent.arg = [_loc2_.id];
            _loc3_ = this._oParams.yesEvent.owner[this._oParams.yesEvent.method];
            _loc3_.apply(this._oParams.yesEvent.owner,this._oParams.yesEvent.arg);
            this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("label_ugg_challenge_sent"),10);
         }
      }
   }
   function getSelectedPlayer(Void)
   {
      return this.buddy_lb.selectedItem;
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
      this._mcRoot.cteateTempFocus();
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
      this.moveTime_num = _global.setTimeout(this,"moveList",200,__num);
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      var _loc2_;
      if(this._oParams.closeEvent != null)
      {
         _loc2_ = this._oParams.closeEvent.owner[this._oParams.closeEvent.method];
         _loc2_.apply(this._oParams.closeEvent.owner,this._oParams.closeEvent.args);
      }
      this.closePopup();
   }
   function setLabelForMe(__btn, __txt, __state, __enabled)
   {
      var _loc5_ = __enabled != null ? __enabled : __btn.enabled;
      var _loc3_ = new Color(__btn);
      var _loc4_;
      if(_loc5_)
      {
         _loc4_ = {ra:100,rb:0,ga:100,gb:0,ba:100,bb:0,aa:100,ab:0};
      }
      else
      {
         _loc4_ = {ra:50,rb:0,ga:50,gb:0,ba:50,bb:0,aa:100,ab:0};
      }
      _loc3_.setTransform(_loc4_);
      super.setLabelForMe(__btn,__txt,__state);
   }
   function getMsgById(__id, __params)
   {
      return this._MsgMng.getMsgById(__id,__params);
   }
   function getTriadFormatter(__num)
   {
      return this._mcRoot.Format.triadFormatter(__num);
   }
}
