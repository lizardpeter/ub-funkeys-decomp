class controls.popup.trunk.CTrunkSmPopUp extends CSmartPopup
{
   var PATH_TRUNK;
   var _MsgMng;
   var _User;
   var _aBtnLabels;
   var _aCategories;
   var _aCrds1;
   var _aCrds2;
   var _aItems;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcScreenMng;
   var _mcSmartPopup;
   var _nShowIndex1;
   var _nShowIndex2;
   var _oCurrCategory;
   var _oCurrItem;
   var _oParams;
   var _parent;
   var _sfxClick;
   var sTrunkHint1;
   var sTrunkHint2;
   function CTrunkSmPopUp()
   {
      super();
      this._mcPopup.type = "trunk_sm";
      this.PATH_TRUNK = String(utils.storages.CStaticStorage.getData("PATH_TRUNK"));
      this.init();
   }
   function init(Void)
   {
      super.init();
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      var _loc4_ = this._mcScreenMng.getTop();
      if(_loc4_ != null && _loc4_.type == "zone")
      {
         _loc4_.container.container.henchmanStopHunting();
      }
      this.setDefaultFont(this._mcSmartPopup.title_txt);
      this.setDefaultFont(this._mcSmartPopup.empty_txt);
      this.setDefaultFont(this._mcSmartPopup.desc_txt);
      this._aBtnLabels.act_btn = this._MsgMng.getMsgById("trunk_btn_activate");
      this._aBtnLabels.deact_btn = this._MsgMng.getMsgById("trunk_btn_deactivate");
      this._aCrds1 = new Array({x:309,y:159},{x:425,y:159},{x:541,y:159});
      this._aCrds2 = new Array({x:163,y:283},{x:264,y:283},{x:365,y:283},{x:466,y:283},{x:567,y:283});
      this._nShowIndex1 = 0;
      this._nShowIndex2 = 0;
      this.setCategories();
      var _loc3_;
      if(this._oParams.cat != null)
      {
         _loc3_ = 0;
         while(_loc3_ < this._aCategories.length)
         {
            if(this._aCategories[_loc3_].id == this._oParams.cat)
            {
               this.selectCategory(_loc3_);
               break;
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         this.selectCategory(0);
      }
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.trunk_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnTrunk);
      this.sTrunkHint1 = this._MsgMng.getMsgById("btn_open_trunk");
      this.sTrunkHint2 = this._MsgMng.getMsgById("web_reg_needs2");
      this.onConnectStatus();
      this._mcSmartPopup.left1_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnPrev1);
      this._mcSmartPopup.right1_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnNext1);
      this._mcSmartPopup.left2_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnPrev2);
      this._mcSmartPopup.right2_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnNext2);
      this._mcSmartPopup.act_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnActivate);
      this._mcSmartPopup.deact_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnDeActivate);
      this.initSounds();
      this._mcPopup._visible = true;
   }
   function setCategories(Void)
   {
      CLogger.trace("CTrunkSmPopUp::setCategories: ");
      this._aCategories = new Array();
      this._aCategories.push(new Object({id:"familiars",cnt:this._User._Trunk.dpFamiliars.length,dp:this._User._Trunk.dpFamiliars,title:this._MsgMng.getMsgById("cat_myfamiliars"),empty:this._MsgMng.getMsgById("cat_familiars_empty")}));
      this._aCategories.push(new Object({id:"moods",cnt:this._User._Trunk.dpMoods.length,dp:this._User._Trunk.dpMoods,title:this._MsgMng.getMsgById("cat_mymoods"),empty:this._MsgMng.getMsgById("cat_moods_empty")}));
      this._aCategories.push(new Object({id:"jammers",cnt:0,dp:this._User._Trunk.dpJammers,title:this._MsgMng.getMsgById("cat_myjammers"),empty:this._MsgMng.getMsgById("cat_jammers_empty")}));
      this.showCategories();
   }
   function showCategories(Void)
   {
      CLogger.trace("CTrunkSmPopUp::showCategories: " + this._nShowIndex1 + "  " + this._aCategories.length);
      this._nShowIndex1 = this._nShowIndex1 <= this._aCategories.length - 1 ? this._nShowIndex1 : this._aCategories.length - 1;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < 3)
      {
         this._mcSmartPopup["cat" + _loc2_ + "_mc"].removeMovieClip;
         _loc4_ = this._nShowIndex1 + _loc2_;
         if(this._aCategories[_loc4_] != null)
         {
            _loc3_ = this._mcSmartPopup.attachMovie(this._aCategories[_loc4_].id,"cat" + _loc2_ + "_mc",100 + _loc2_);
            _loc3_._x = this._aCrds1[_loc2_].x;
            _loc3_._y = this._aCrds1[_loc2_].y;
            _loc3_._btn.onRelease = this.clickOnCategory;
            _loc3_._btn.addHint(this._aCategories[_loc4_].title);
            _loc3_._txt.text = this._aCategories[_loc4_].cnt <= 0 ? "" : this._aCategories[_loc4_].cnt;
            _loc3_.index = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      this._mcSmartPopup.left1_btn._visible = this._nShowIndex1 > 0;
      this._mcSmartPopup.right1_btn._visible = this._nShowIndex1 < this._aCategories.length - 3;
   }
   function selectCategory(index)
   {
      CLogger.trace("CTrunkSmPopUp::selectCategory: " + index);
      var _loc2_;
      if(index == null)
      {
         this._oCurrCategory = null;
         this._mcSmartPopup.title_txt.text = "";
         this.setItems();
      }
      else
      {
         if(this._oCurrCategory != null && this._oCurrCategory == this._aCategories[this._nShowIndex1 + index])
         {
            return undefined;
         }
         this._mcSmartPopup.title_txt.text = this._aCategories[this._nShowIndex1 + index].title;
         this._oCurrCategory = this._aCategories[this._nShowIndex1 + index];
         this._nShowIndex2 = 0;
         this.setItems();
         if(this._oCurrCategory.id == "familiars" && this._User._Trunk._oFamiliar != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this._oCurrCategory.dp.length)
            {
               if(this._oCurrCategory.dp[_loc2_].data == this._User._Trunk._oFamiliar)
               {
                  this.selectItem(this._oCurrCategory.dp[_loc2_]);
                  this._nShowIndex2 = _loc2_ >= 5 ? _loc2_ - 4 : 0;
                  break;
               }
               _loc2_ = _loc2_ + 1;
            }
         }
         else if(this._oCurrCategory.id == "moods" && this._User._Trunk._oMood != null)
         {
            _loc2_ = 0;
            while(_loc2_ < this._oCurrCategory.dp.length)
            {
               if(this._oCurrCategory.dp[_loc2_].data == this._User._Trunk._oMood)
               {
                  this.selectItem(this._oCurrCategory.dp[_loc2_]);
                  this._nShowIndex2 = _loc2_ >= 5 ? _loc2_ - 4 : 0;
                  break;
               }
               _loc2_ = _loc2_ + 1;
            }
         }
         else
         {
            this.selectItem(this._aItems[0],this._aCrds2[0]);
         }
         this.showItems();
      }
   }
   function setItems(Void)
   {
      CLogger.trace("CTrunkSmPopUp::setItems: " + this._oCurrCategory.id);
      this.selectItem(null,null);
      var _loc2_;
      if(this._oCurrCategory != null)
      {
         this._aItems = this._oCurrCategory.dp;
         if(this._aItems.length > 0)
         {
            this._mcSmartPopup.list2_bg_mc.gotoAndStop("list");
            this._mcSmartPopup.empty_txt._visible = false;
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               this._mcSmartPopup["item" + _loc2_ + "_mc"].removeMovieClip();
               _loc2_ = _loc2_ + 1;
            }
            this._mcSmartPopup.list2_bg_mc.gotoAndStop("open");
            this._mcSmartPopup.empty_txt.text = this._oCurrCategory.empty;
            this._mcSmartPopup.empty_txt._visible = true;
         }
      }
   }
   function showItems(Void)
   {
      CLogger.trace("CTrunkSmPopUp::showItems: " + this._nShowIndex2 + "  " + this._aItems.length);
      this._mcSmartPopup.selector2_mc._visible = false;
      this._nShowIndex2 = this._nShowIndex2 <= this._aItems.length - 1 ? this._nShowIndex2 : this._aItems.length - 1;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < 5)
      {
         this._mcSmartPopup["item" + _loc2_ + "_mc"].removeMovieClip();
         _loc4_ = this._nShowIndex2 + _loc2_;
         if(this._aItems[_loc4_] != null)
         {
            _loc3_ = this._mcSmartPopup.attachMovie("item_" + this._oCurrCategory.id,"item" + _loc2_ + "_mc",200 + _loc2_);
            _loc3_._x = this._aCrds2[_loc2_].x;
            _loc3_._y = this._aCrds2[_loc2_].y;
            _loc3_.container_mc.loadMovie(this.PATH_TRUNK + this._aItems[_loc4_].data.iconurl);
            _loc3_._btn.onRelease = this.clickOnItem;
            _loc3_._btn.addHint(this._aItems[_loc4_].data.name);
            _loc3_._txt.text = this._oCurrCategory.id != "jammers" ? "" : this._aItems[_loc4_].total - this._aItems[_loc4_].used;
            _loc3_.item = this._aItems[_loc4_];
            _loc3_.cell = this._aCrds2[_loc2_];
            if(this._oCurrItem != null && this._oCurrItem == this._aItems[_loc4_])
            {
               this._mcSmartPopup.selector2_mc._x = this._aCrds2[_loc2_].x;
               this._mcSmartPopup.selector2_mc._visible = true;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function clickOnPrev1(Void)
   {
      this._sfxClick.playSound(1);
      if(this._nShowIndex1 > 0)
      {
         this._nShowIndex1 -= 1;
         this.showCategories();
      }
   }
   function clickOnNext1(Void)
   {
      this._sfxClick.playSound(1);
      if(this._nShowIndex1 + 3 < this._aCategories.length)
      {
         this._nShowIndex1 += 1;
         this.showCategories();
      }
   }
   function clickOnCategory(Void)
   {
      this._sfxClick.playSound(1);
      this._parent._parent.code_mc.selectCategory(this._parent.index);
   }
   function clickOnPrev2(Void)
   {
      CLogger.trace("CTrunkSmPopUp::clickOnPrev2: " + this._nShowIndex2);
      this._sfxClick.playSound(1);
      if(this._nShowIndex2 > 0)
      {
         this._nShowIndex2 -= 1;
         this.showItems();
      }
   }
   function clickOnNext2(Void)
   {
      this._sfxClick.playSound(1);
      if(this._nShowIndex2 + 5 < this._aItems.length)
      {
         this._nShowIndex2 += 1;
         this.showItems();
      }
   }
   function clickOnItem(Void)
   {
      this._sfxClick.playSound(1);
      this._parent._parent.code_mc.selectItem(this._parent.item,this._parent.cell);
   }
   function selectItem(item, cell)
   {
      CLogger.trace("CTrunkSmPopUp::selectItem: " + item + "  " + cell);
      var _loc3_;
      var _loc4_;
      var _loc2_;
      var _loc7_;
      if(item == null)
      {
         this._oCurrItem = null;
         this._mcSmartPopup.selector2_mc._visible = false;
         this._mcSmartPopup.act_btn._visible = false;
         this._mcSmartPopup.deact_btn._visible = false;
         this._mcSmartPopup.details_bg_mc._visible = false;
         this._mcSmartPopup.desc_txt._visible = false;
      }
      else
      {
         if(cell != null)
         {
            this._mcSmartPopup.selector2_mc._x = cell.x;
            this._mcSmartPopup.selector2_mc._visible = true;
         }
         this._oCurrItem = item;
         if(this._oCurrCategory.id == "moods")
         {
            if(this._oCurrItem.data == this._User._Trunk._oMood)
            {
               this._mcSmartPopup.act_btn._visible = false;
               this._mcSmartPopup.deact_btn._visible = true;
            }
            else
            {
               this._mcSmartPopup.act_btn._visible = true;
               this._mcSmartPopup.deact_btn._visible = false;
            }
         }
         else if(this._oCurrCategory.id == "familiars")
         {
            if(this._oCurrItem.data == this._User._Trunk._oFamiliar)
            {
               this._mcSmartPopup.act_btn._visible = false;
               this._mcSmartPopup.deact_btn._visible = true;
            }
            else
            {
               this._mcSmartPopup.act_btn._visible = true;
               this._mcSmartPopup.deact_btn._visible = false;
            }
         }
         else
         {
            this._mcSmartPopup.act_btn._visible = false;
            this._mcSmartPopup.deact_btn._visible = false;
         }
         this._mcSmartPopup.details_bg_mc._visible = true;
         _loc3_ = this._oCurrItem.data.name;
         if(this._oCurrCategory.id == "familiars")
         {
            _loc3_ += "\nDURATION: " + (this._oCurrItem.time != 0 ? this._mcRoot.Format.formatMinutesToDays(this._oCurrItem.time) : "DOES NOT EXPIRE");
            if(this._oCurrItem.time > 0 && this._oCurrItem.start > 0)
            {
               _loc4_ = this._oCurrItem.time - (this._User.getTimeAsMinutes(new Date()) - this._oCurrItem.start);
               _loc2_ = this._mcRoot.Format.formatMinutesToDays(_loc4_);
               if(_loc2_.indexOf("DAY",0) != -1)
               {
                  _loc7_ = _loc2_.indexOf("DAY",0) + 4;
                  _loc2_ = _loc2_.substr(0,_loc7_);
               }
               _loc3_ += "\nEXPIRES IN " + _loc2_;
            }
         }
         this._mcSmartPopup.desc_txt.text = _loc3_;
         this._mcSmartPopup.desc_txt._visible = true;
      }
   }
   function clickOnActivate(Void)
   {
      CLogger.trace("CTrunkSmPopUp::clickOnActivate: " + this._oCurrItem.id);
      if(this._oCurrItem == null)
      {
         return undefined;
      }
      this._sfxClick.playSound(1);
      switch(this._oCurrCategory.id)
      {
         case "familiars":
            this._User._Trunk.setFamiliar(this._oCurrItem);
            break;
         case "moods":
            this._User._Trunk.setMood(this._oCurrItem);
      }
      this._mcSmartPopup.act_btn._visible = false;
      this._mcSmartPopup.deact_btn._visible = true;
   }
   function clickOnDeActivate(Void)
   {
      CLogger.trace("CTrunkSmPopUp::clickOnDeActivate: " + this._oCurrItem.label);
      if(this._oCurrItem == null)
      {
         return undefined;
      }
      this._sfxClick.playSound(1);
      switch(this._oCurrCategory.id)
      {
         case "familiars":
            this._User._Trunk.setFamiliar(null);
            break;
         case "moods":
            this._User._Trunk.setMood(null);
      }
      this._mcSmartPopup.act_btn._visible = true;
      this._mcSmartPopup.deact_btn._visible = false;
   }
   function clickOnTrunk(Void)
   {
      if(Boolean(utils.storages.CStaticStorage.getData("CHECK_TRUNK_UPDATE")))
      {
         this._mcRoot.popupMng_mc.openPopup("small",this._MsgMng.getMsgById("trunk_update_inprogress"),5);
         return undefined;
      }
      if(this._mcRoot.ArkOne != null && this._mcRoot.ArkOne.getUser().guest == "0" && this._mcRoot.ArkOne.getUser().logged)
      {
         this._mcPopupMng.openSmartPopup("trunk");
         this.closePopup();
      }
      else if(this._mcRoot.User.hasWebRegistration())
      {
         this._mcRoot.popupMng_mc.openPopup("small",this.sTrunkHint2,5);
      }
      else if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")))
      {
         this._mcRoot.openWebRegPopup(true,this,"clickOnTrunk",null);
      }
      else
      {
         this._mcRoot.popupMng_mc.openPopup("small",this.sTrunkHint2,5);
      }
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function onClosePopup(Void)
   {
      var _loc2_ = this._mcScreenMng.getTop();
      if(_loc2_ != null && _loc2_.type == "zone")
      {
         _loc2_.container.container.henchmanContinueHunting();
      }
   }
   function initSounds(Void)
   {
   }
   function onConnectStatus(flag)
   {
      if(this._mcRoot.ArkOne != null && this._mcRoot.ArkOne.getUser().guest == "0" && this._mcRoot.ArkOne.getUser().logged)
      {
         this._mcSmartPopup.trunk_btn.addHint(this.sTrunkHint1);
      }
      else
      {
         this._mcSmartPopup.trunk_btn.addHint(this.sTrunkHint2);
      }
   }
}
