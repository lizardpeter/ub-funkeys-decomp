class controls.popup.trunk.CWizardLabPopUp extends controls.popup.trunk.CTrunkData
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
   var _mcTransition;
   var _oParams;
   var _sfxClick;
   var chatStatus;
   var closePopup;
   var createEmptyMovieClip;
   var mcl;
   var owner;
   var setDefaultFont;
   function CWizardLabPopUp()
   {
      super();
      this._mcPopup.type = "wizard_lab";
      this.init();
   }
   function init(Void)
   {
      super.init();
      this.chatStatus = this._mcRoot.toolBar_mc.chatMng_mc.getStatus();
      this._mcRoot.toolBar_mc.chatMng_mc.setStatus(1);
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      var _loc5_ = this._mcSmartPopup.content_mc.getNextHighestDepth();
      _loc5_ = _loc5_ >= 0 ? _loc5_ : 100;
      this._mcTransition = this.createEmptyMovieClip("_mcTransition",_loc5_);
      var _loc6_ = new MovieClipLoader();
      var _loc4_ = new Object();
      _loc4_.root = this._mcRoot;
      _loc4_.owner = this;
      _loc4_.mcl = _loc6_;
      _loc4_.url = this.PATH_TRUNK + "wizard_transition.swf";
      _loc4_.onLoadError = function(target_mc, errorCode)
      {
         this.owner.transitionOver();
         this.owner._mcPopup._visible = true;
         this.owner.removeMCLListener(this.mcl,this);
      };
      _loc4_.onLoadComplete = function(target_mc)
      {
         _global.setTimeout(this.owner,"showTransition",50);
         this.owner.removeMCLListener(this.mcl,this);
      };
      _loc6_.addListener(_loc4_);
      this._mcTransition._visible = false;
      _loc6_.loadClip(this.PATH_TRUNK + "wizard_transition.swf",this._mcTransition);
      var _loc7_ = this._mcScreenMng.getTop();
      if(_loc7_ != null && _loc7_.type == "zone")
      {
         _loc7_.container.container.henchmanStopHunting();
      }
      this._aPages = new Array("popup_wizard1.swf","popup_trunk2.swf","popup_trunk3.swf","popup_trunk4.swf");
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
   }
   function removeMCLListener(__mcl, __listener)
   {
      __mcl.removeListener(__listener);
      __mcl = null;
   }
   function showTransition(Void)
   {
      this._mcPopup._visible = true;
      this._mcTransition._visible = true;
   }
   function transitionOver(Void)
   {
      this._mcTransition.removeMovieClip();
      this.loadPage(0);
   }
   function loadPage(index)
   {
      CLogger.trace("CWizardLabPopUp::loadPage: " + index + "  " + this._mcCurrPage);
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
      CLogger.trace("CWizardLabPopUp::onPageLoaded: " + page);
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
      this._oParams.wizard.setActive(true);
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
