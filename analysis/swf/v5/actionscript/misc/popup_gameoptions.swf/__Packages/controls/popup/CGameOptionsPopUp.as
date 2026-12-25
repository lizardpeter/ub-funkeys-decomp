class controls.popup.CGameOptionsPopUp extends CSmartPopup
{
   var _DataMng;
   var _MsgMng;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CGameOptionsPopUp()
   {
      super();
      this._mcPopup.type = "game_options";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this._mcSmartPopup.cbxHeader_mc.on_lbl.setStyle("color",10079487);
      this._mcSmartPopup.cbxHeader_mc.on_lbl.setStyle("fontSize",11);
      this._mcSmartPopup.cbxHeader_mc.on_lbl.text = this._MsgMng.getMsgById("label_on");
      this._mcSmartPopup.cbxHeader_mc.off_lbl.setStyle("color",10079487);
      this._mcSmartPopup.cbxHeader_mc.off_lbl.setStyle("fontSize",11);
      this._mcSmartPopup.cbxHeader_mc.off_lbl.text = this._MsgMng.getMsgById("label_off");
      this._mcSmartPopup.update_lbl.setStyle("color",16777215);
      this._mcSmartPopup.update_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.update_lbl.text = this._MsgMng.getMsgById("mm_o_upd");
      this._mcSmartPopup.screen_lbl.setStyle("color",16777215);
      this._mcSmartPopup.screen_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.screen_lbl.text = this._MsgMng.getMsgById("mm_o_scr");
      this._mcSmartPopup.promo_lbl.setStyle("color",16777215);
      this._mcSmartPopup.promo_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.promo_lbl.text = this._MsgMng.getMsgById("mm_o_promo");
      var _loc3_ = Boolean(Number(utils.storages.CStaticStorage.getData("OPTIONS_CHECKUPDATE")));
      this._mcSmartPopup.autoupdate_cbx.selected = _loc3_;
      this._mcSmartPopup.autoupdate_off_cbx.selected = !_loc3_;
      var _loc2_ = Boolean(Number(utils.storages.CStaticStorage.getData("OPTIONS_FULLSCREEN")));
      this._mcSmartPopup.fullscreen_cbx.selected = _loc2_;
      this._mcSmartPopup.fullscreen_off_cbx.selected = !_loc2_;
      this._mcSmartPopup.promocode_txt.restrict = "A-Z0-9 \\-";
      this.setDefaultFont(this._mcSmartPopup.promocode_txt);
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcPopup._visible = true;
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      var _loc5_ = Boolean(this._mcSmartPopup.autoupdate_cbx.selected);
      var _loc4_ = Boolean(this._mcSmartPopup.fullscreen_cbx.selected);
      var _loc2_ = false;
      var _loc3_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"fullscreen",true);
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"checkupdate",true);
      if(_loc5_ != Boolean(utils.storages.CStaticStorage.getData("OPTIONS_CHECKUPDATE")))
      {
         utils.storages.CStaticStorage.setData("OPTIONS_CHECKUPDATE",Number(_loc5_));
         _loc6_.attributes.value = Number(_loc5_);
         _loc2_ = true;
      }
      if(_loc4_ != Boolean(utils.storages.CStaticStorage.getData("OPTIONS_FULLSCREEN")))
      {
         utils.storages.CStaticStorage.setData("OPTIONS_FULLSCREEN",_loc4_);
         _loc7_.attributes.value = Number(_loc4_);
         this._mcRoot.Comm.sendFullScreen(Number(_loc4_));
         fscommand("fullscreen",true);
         _loc2_ = true;
      }
      if(this._mcSmartPopup.promocode_txt.text != "")
      {
         _loc2_ = this.checkPromocode(this._mcSmartPopup.promocode_txt.text,_loc3_);
      }
      if(_loc2_)
      {
         this._mcRoot.Comm.saveOptions(_loc3_);
      }
      this.closePopup();
   }
   function checkPromocode(__code, __options_xml)
   {
      var _loc8_ = utils.storages.promoCodes.CPromoCodes(utils.storages.CStaticStorage.getData("PROMOCODES_DATA"));
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(__options_xml,"promocodes",true);
      if(_loc6_ == null)
      {
         _loc6_ = this._mcRoot.User.addNewNode(__options_xml,"promocodes");
      }
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"promocode",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(__code.toLowerCase() == _loc3_[_loc2_].attributes.value.toLowerCase())
         {
            this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_o_pc_used"));
            return false;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc7_ = _loc8_.checkCode(__code);
      if(_loc7_ == null)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_o_pc_invd"));
         return false;
      }
      if(this.checkPromocodeType(_loc7_))
      {
         _loc6_.appendChild(_loc7_);
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_o_pc_ok"));
         return true;
      }
      this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_o_pc_up"));
      return false;
   }
   function checkPromocodeType(__xml)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(__xml,"item",true);
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"value","");
         if(_loc2_ == "*")
         {
            return true;
         }
         if(_loc2_ == "")
         {
            return false;
         }
         if(this._DataMng.getItemData(_loc2_) == null)
         {
            return false;
         }
         _loc3_ = _loc3_ + 1;
      }
      return true;
   }
}
