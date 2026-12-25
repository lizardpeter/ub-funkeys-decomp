class controls.popup.buddyList.CBuddyListPopUp extends CPopup
{
   var _visible;
   var add_btn;
   var buddy_id;
   var buddy_name;
   var chatPluginMng;
   var close_btn;
   var gotoAndStop;
   var name_txt;
   var no_btn;
   var no_str;
   var oParameters;
   var ok_btn;
   var ok_str;
   var root;
   var type_str;
   var yes_btn;
   var yes_str;
   function CBuddyListPopUp()
   {
      super();
   }
   function init(Void)
   {
      super.init();
      var _loc4_ = this.name_txt.getTextFormat();
      _loc4_.font = "DefFont_b";
      this.name_txt.setTextFormat(_loc4_);
      this.name_txt.setNewTextFormat(_loc4_);
      this.name_txt.embedFonts = true;
      this.name_txt.restrict = "A-Za-z0-9ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this.name_txt.maxChars = 20;
      Selection.setFocus(this.name_txt);
      this.gotoAndStop(this.type_str);
      var _loc3_ = this.getMsgMng();
      this.yes_str = _loc3_.getMsgById("label_yes");
      this.no_str = _loc3_.getMsgById("label_no");
      this.ok_str = _loc3_.getMsgById("label_ok");
      this.setMessage(_loc3_.getMsgById("buddy_popup_" + this.type_str,[this.buddy_name + "\n"]));
      this.initEvent();
      this._visible = true;
   }
   function initEvent(Void)
   {
      this.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNoBtnClick);
      this.add_btn.onRelease = utils.delegate.DelegateX.create(this,this.onAddBtnClick);
      this.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.onYesBtnClick);
      this.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.onNoBtnClick);
      this.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.onYesBtnClick);
   }
   function onAddBtnClick(Void)
   {
      CLogger.trace("CBuddyListPopUp:: ADD NEW FUNKEY!");
      var _loc3_ = this.name_txt.text;
      var _loc4_;
      if(_loc3_ == "")
      {
         _loc4_ = this.getMsgMng().getMsgById("buddy_add_noname");
         this.root.popupMng_mc.openPopup("small",_loc4_,5);
         return undefined;
      }
      if(_loc3_ == this.root.User.getName())
      {
         _loc4_ = this.getMsgMng().getMsgById("buddy_add_r6");
         this.root.popupMng_mc.openPopup("small",_loc4_,5);
         return undefined;
      }
      this.root.UserPlugin.sendAddBuddy(_loc3_);
      super.clickOnClose();
   }
   function onYesBtnClick(Void)
   {
      CLogger.trace("CBuddyListPopUp::onYesBtnClick: " + this.type_str + " id=" + this.buddy_id);
      switch(this.type_str)
      {
         case "del":
            this.root.UserPlugin.sendDeleteBuddy(this.buddy_id,this.buddy_name);
            break;
         case "kick":
            if(this.chatPluginMng != null)
            {
               this.chatPluginMng.sendKickOutFromCrib(this.buddy_id);
            }
            break;
         case "inv":
            this.root.UserPlugin.sendInvitation(this.buddy_id,this.oParameters);
            break;
         case "del_req":
            this.root.UserPlugin.sendDeleteBuddyResponse(this.buddy_id,this.buddy_name,true);
            break;
         case "add_req":
            this.root.UserPlugin.sendAddBuddyResponse(this.buddy_name,"1");
            break;
         case "inv_req":
            utils.storages.CStaticStorage.setData("CHAT_CRIB_XML",null);
            this.root.screenMng_mc.openNewScreen("crib_chat",{id:this.oParameters.id});
      }
      super.clickOnClose();
   }
   function onNoBtnClick(Void)
   {
      CLogger.trace("CBuddyListPopUp::onNoBtnClick: " + this.type_str + " id=" + this.buddy_id);
      switch(this.type_str)
      {
         case "del_req":
            this.root.UserPlugin.sendDeleteBuddyResponse(this.buddy_id,this.buddy_name,true);
            break;
         case "add_req":
            this.root.UserPlugin.sendAddBuddyResponse(this.buddy_name,"0");
            break;
         case "inv_req":
            this.root.UserPlugin.sendInvitationResponse(this.buddy_id,"0",this.oParameters);
      }
      super.clickOnClose();
   }
   function clickOnClose(Void)
   {
      this.onNoBtnClick();
   }
   function setLabelForMe(__btn, __txt, __state)
   {
      var _loc3_ = __txt.getTextFormat();
      _loc3_.font = "DefFont_b";
      __txt.setTextFormat(_loc3_);
      __txt.setNewTextFormat(_loc3_);
      __txt.embedFonts = true;
      switch(__btn)
      {
         case this.yes_btn:
            __txt.text = this.yes_str;
            break;
         case this.no_btn:
            __txt.text = this.no_str;
            break;
         case this.ok_btn:
            __txt.text = this.ok_str;
         default:
            return;
      }
   }
}
