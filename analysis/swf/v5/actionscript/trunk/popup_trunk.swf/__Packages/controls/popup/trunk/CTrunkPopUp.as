class controls.popup.trunk.CTrunkPopUp extends controls.popup.trunk.CTrunkData
{
   var PATH_TRUNK;
   var _MsgMng;
   var _User;
   var _aBtnLabels;
   var _aPages;
   var _mcCurrPage;
   var _mcPopup;
   var _mcRoot;
   var _mcScreenMng;
   var _mcSmartPopup;
   var _sfxClick;
   var chatStatus;
   var closePopup;
   var setDefaultFont;
   function CTrunkPopUp()
   {
      super();
      this._mcPopup.type = "trunk";
      this.init();
   }
   function init(Void)
   {
      super.init();
      this.chatStatus = this._mcRoot.toolBar_mc.chatMng_mc.getStatus();
      this._mcRoot.toolBar_mc.chatMng_mc.setStatus(1);
      this._mcSmartPopup.back_btn.useHandCursor = false;
      var _loc3_ = this._mcScreenMng.getTop();
      if(_loc3_ != null && _loc3_.type == "zone")
      {
         _loc3_.container.container.henchmanStopHunting();
      }
      this._aPages = new Array("popup_trunk1.swf","popup_trunk2.swf","popup_trunk3.swf","popup_trunk4.swf");
      this.setDefaultFont(this._mcSmartPopup.title_txt);
      this._aBtnLabels.addLoot_btn = this._MsgMng.getMsgById("trunk_btn_add");
      this._aBtnLabels.shop_btn = this._MsgMng.getMsgById("trunk_btn_shop");
      this._aBtnLabels.exit_btn = this._MsgMng.getMsgById("trunk_btn_exit");
      this._aBtnLabels.faq_btn = this._MsgMng.getMsgById("trunk_btn_faq");
      this._aBtnLabels.help_btn = this._MsgMng.getMsgById("trunk_btn_help");
      this._aBtnLabels.transactions_btn = this._MsgMng.getMsgById("trunk_btn_transactions");
      this._mcSmartPopup.addLoot_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnAddLoot);
      this._mcSmartPopup.shop_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnShop);
      this._mcSmartPopup.exit_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.transactions_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnTransactions);
      this._mcSmartPopup.help_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnHelp);
      this._mcSmartPopup.faq_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnFAQ);
      this.initSounds();
      this.loadPage(0);
      this._mcPopup._visible = true;
   }
   function loadPage(index)
   {
      CLogger.trace("CTrunkPopUp::loadPage: " + index + "  " + this._mcCurrPage);
      if(this._mcCurrPage != null && this._mcCurrPage == this._mcSmartPopup.content_mc["mcPage" + index])
      {
         return undefined;
      }
      var _loc2_ = this._mcSmartPopup.content_mc.getNextHighestDepth();
      _loc2_ = _loc2_ >= 0 ? _loc2_ : 100;
      var _loc4_ = this._mcSmartPopup.content_mc.createEmptyMovieClip("mcPage" + index,_loc2_);
      _loc4_._visible = false;
      _loc4_.loadMovie(this.PATH_TRUNK + this._aPages[index]);
   }
   function onPageLoaded(page)
   {
      CLogger.trace("CTrunkPopUp::onPageLoaded: " + page);
      if(page == null)
      {
         return undefined;
      }
      if(this._mcCurrPage != null)
      {
         this._mcCurrPage.removeMovieClip();
      }
      this._mcCurrPage = page;
   }
   function removePage(page)
   {
      page.removeMovieClip();
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function clickOnShop(Void)
   {
      this._sfxClick.playSound(1);
      this.loadPage(0);
   }
   function clickOnTransactions(Void)
   {
      this._sfxClick.playSound(1);
      this.loadPage(1);
   }
   function clickOnFAQ(Void)
   {
      this._sfxClick.playSound(1);
      this.loadPage(2);
   }
   function clickOnHelp(Void)
   {
      this._sfxClick.playSound(1);
      this.loadPage(3);
   }
   function initSounds(Void)
   {
   }
   function showLootBalance(n)
   {
      this._mcSmartPopup.title_txt.text = this._MsgMng.getMsgById("trunk_header",[this._User.getName(),this._mcRoot.Format.triadFormatter(n)]);
   }
   function onClosePopup(Void)
   {
      super.onClosePopup();
      if(this.chatStatus != null)
      {
         this._mcRoot.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
      }
      var _loc3_ = this._mcScreenMng.getTop();
      if(_loc3_ != null && _loc3_.type == "zone")
      {
         _loc3_.container.container.henchmanContinueHunting();
      }
   }
}
