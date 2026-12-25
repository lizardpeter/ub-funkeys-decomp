class controls.popup.distractions.forge.CForgePopUpWindow extends CSmartPopup
{
   function CForgePopUpWindow()
   {
      super();
      _global.setTimeout(this, "init", 500);
   }
   function init(Void)
   {
      this.init_obj = this._mcPopup.oParams;
      this.toolBar_mc = this._mcRoot.toolBar_mc;
      this.startY_num = this._mcSmartPopup.mes_txt._y;
      this.phone_arr = new Array(349, 353, 357, 361);
      this.yes_btn = this._mcSmartPopup.yes_btn;
      this.yes_btn._visible = false;
      this.no_btn = this._mcSmartPopup.no_btn;
      this.no_btn._visible = false;
      this._aBtnLabels.yes_btn = this._MsgMng.getMsgById("label_yes");
      this._aBtnLabels.no_btn = this._MsgMng.getMsgById("label_no");
      this.yes_btn.onRelease = utils.delegate.DelegateX.create(this, this.clickOnYes);
      this.no_btn.onRelease = utils.delegate.DelegateX.create(this, this.clickOnNo);
      for(var _loc2_ in this.yes_btn)
      {
         if(this.yes_btn[_loc2_]._txt != null)
         {
            this.yes_btn[_loc2_]._txt.text = this._MsgMng.getMsgById("label_yes");
         }
      }
      for(var _loc2_ in this.no_btn)
      {
         if(this.no_btn[_loc2_]._txt != null)
         {
            this.no_btn[_loc2_]._txt.text = this._MsgMng.getMsgById("label_no");
         }
      }
      this.menu_mc = this._mcSmartPopup.menu_mc;
      this.menu_mc.init();
      this.sDistrName = String(this._mcSmartPopup._parent._name);
      if(this.sDistrName == "green_forge_mc")
      {
         this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_green_recycle_display"));
      }
      else
      {
         this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_realm_forge_display"));
      }
      this.attachMovie("soundfx_mc", "selectItem_sfx", this.SOUNDS_DEPTH + this._aSoundsFX.length).init("addCoins_snd", false);
      this._aSoundsFX.push(this.selectItem_sfx);
      this.attachMovie("soundfx_mc", "addCoin_sfx", this.SOUNDS_DEPTH + this._aSoundsFX.length).init("recycled_snd", false);
      this._aSoundsFX.push(this.addCoin_sfx);
      this.attachMovie("soundfx_mc", "recycledItem_sfx", this.SOUNDS_DEPTH + this._aSoundsFX.length).init("select_snd", false);
      this._aSoundsFX.push(this.recycledItem_sfx);
      this._User.addDistractionStats(this._mcPopup.type);
      this._mcPopup._visible = true;
   }
   function setMessage(__txt, __str, __bln)
   {
      this.setDefaultFont(__txt);
      __txt.text = __str;
      if(__bln == false && __bln != null)
      {
         return;
      }
      __txt._y = this.startY_num;
      var _loc4_ = __txt._y;
      var _loc5_ = __txt._height;
      var _loc3_ = __txt.textHeight;
      __txt._y = _loc4_ + (_loc5_ - _loc3_) / 2;
   }
   function onItemSelect(__cell)
   {
      this.delGrateful();
      this.selectItem_sfx.playSound(1);
      var _loc2_ = __cell.item;
      this.sOldItemName = _loc2_.name;
      var _loc3_ = Math.floor(_loc2_.cost / 4);
      if(_loc3_ == 0 || _loc3_ == null)
      {
         if(this.sDistrName == "green_forge_mc")
         {
            this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_green_recycle_nosell"));
         }
         else
         {
            this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_realm_forge_nosell"));
         }
         this.yes_btn._visible = false;
         this.no_btn._visible = false;
      }
      else
      {
         if(this.sDistrName == "green_forge_mc")
         {
            this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_green_recycle_sell", [_loc2_.name, _loc3_]));
         }
         else
         {
            this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_realm_forge_sell", [_loc2_.name, _loc3_]));
         }
         this.setMessage(this._mcSmartPopup.cnt_txt, utils.xml.CXMLUtils.getAttributeAsString(__cell.xml, "total", ""), false);
         this.yes_btn._visible = true;
         this.no_btn._visible = true;
      }
      var clip = this._mcSmartPopup.preview_mc.item_mc;
      clip.item = __cell;
      clip.container_mc.removeMovieClip();
      if(_loc2_ == null)
      {
         return;
      }
      clip.createEmptyMovieClip("container_mc", 1);
      clip.container_mc._visible = false;
      if(_loc2_.type == 0)
      {
         clip.container_mc._x = clip.container_mc._y = -200;
         clip.container_mc.beginFill(_loc2_.fill, 100);
         clip.container_mc.lineTo(400, 0);
         clip.container_mc.lineTo(400, 400);
         clip.container_mc.lineTo(0, 400);
         clip.container_mc.lineTo(0, 0);
         clip.container_mc.endFill();
         clip.container_mc._visible = true;
      }
      else if(_loc2_.type == 1)
      {
         _loc4_ = parseInt(_loc2_.id);
         _loc5_ = new flash.geom.Matrix();
         _loc6_ = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc2_.fill;
         if(_loc4_ == 183 || _loc4_ == 206)
         {
            _loc12_ = 800;
            _loc9_ = 600;
            clip.container_mc._x = -600;
            clip.container_mc._y = -500;
         }
         else
         {
            _loc12_ = 800;
            _loc9_ = 600;
            clip.container_mc._x = clip.container_mc._y = -200;
         }
         clip.container_mc.init_obj = {fill_str: _loc2_.sid, width_num: _loc12_, height_num: _loc9_, matrix_obj: _loc5_, ovner_mc: clip.container_mc};
         clip.container_mc.createEmptyMovieClip("bmp_fill_mc", clip.container_mc.getNextHighestDepth()).loadMovie(_loc6_);
         clip.container_mc._visible = false;
      }
      else
      {
         clip.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + _loc2_.fill);
         clip.onEnterFrame = function()
         {
            if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal() && this.container_mc._width > 0)
            {
               this.container_mc.gotoAndStop(this.item.item.frame);
               if(this.container_mc._currentframe == this.item.item.frame)
               {
                  if(clip.item.item.m_x != null && clip.item.item.m_y != null)
                  {
                     this.container_mc._x = clip.item.item.m_x;
                     this.container_mc._y = clip.item.item.m_y;
                  }
                  else
                  {
                     this.container_mc._x = -Math.round(this.container_mc._width / 2);
                     this.container_mc._y = this.container_mc._height > 200 ? -Math.round(this.container_mc._height - 100) : -Math.round(this.container_mc._height / 2);
                  }
                  this.container_mc._visible = true;
                  delete this.onEnterFrame;
               }
            }
         };
      }
   }
   function clickOnYes(Void) /*: 7 0 */
   {
      this._mcRoot.cteateTempFocus();
      var _loc2_ = this._mcSmartPopup.preview_mc.item_mc;
      if(_loc2_.item.item == null)
      {
         if(this.sDistrName == "green_forge_mc")
         {
            this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_green_recycle_nosell"));
         }
         else
         {
            this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_realm_forge_nosell"));
         }
         this.yes_btn._visible = false;
         this.no_btn._visible = false;
         return;
      }
      this._mcSmartPopup.fire_mc.gotoAndPlay("flare_up");
      this.recycledItem_sfx.playSound(1);
      var _loc5_ = Math.floor(_loc2_.item.item.cost / 4);
      this._User.changeBalance(_loc5_, "coins");
      this._User.addDistractionStats(this._mcPopup.type, null, {items_count: 1});
      this.addCoin_sfx.playSound(1);
      var _loc4_ = _loc2_.item.item.id;
      var _loc3_ = _loc2_.item.xml;
      this._User.removeItem(_loc2_.item.item.id, 1);
      this.setMessage(this._mcSmartPopup.cnt_txt, utils.xml.CXMLUtils.getAttributeAsString(_loc3_, "total", ""), false);
      if(this._User.findItem(_loc2_.item.item.id) == null || this._User.findItem(_loc2_.item.item.id) == "")
      {
         this.removePrevItem(_loc2_);
         this.checkPhones(_loc4_);
         this.menu_mc.createItems();
      }
      this.setGrateful();
   }
   function checkPhones(__id)
   {
      var _loc4_ = parseInt(__id);
      if(_loc4_ == 422)
      {
         if(this.checkItemPhoneCnt(_loc4_))
         {
            this._User.setCPhone(false);
            this._mcRoot.UserPlugin.sendChangePhoneStatus("0");
            this.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
            this.toolBar_mc.chatMng_mc.chatBoard_mc.removeAllTabs();
            this.toolBar_mc.stopFlashing();
            this.toolBar_mc.setChatVisible(false);
            this.toolBar_mc.initChatBtn();
         }
         return;
      }
      for(var _loc3_ = 0; _loc3_ < this.phone_arr.length; _loc3_++)
      {
         if(_loc4_ == this.phone_arr[_loc3_])
         {
            for(_loc2_ = 0; _loc2_ < this.phone_arr.length; _loc2_++)
            {
               if(!this.checkItemPhoneCnt(this.phone_arr[_loc2_]))
               {
                  return;
               }
            }
         }
      }
      this._User.setPhone(false);
      this.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
   }
   function checkItemPhoneCnt(__id)
   {
      var _loc3_ = this._User.itemsDP_cls.findAllItemsByUniqueId(__id);
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         _loc4_ = parseInt(this._User.findItem(_loc3_[_loc2_].attributes.id).attributes.total);
         if(_loc4_ > 0 && _loc3_ != null)
         {
            return false;
         }
      }
      return true;
   }
   function setGrateful(Void)
   {
      if(this.sDistrName == "green_forge_mc")
      {
         this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_green_recycle_grateful", [this.sOldItemName]));
      }
      else
      {
         this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_realm_forge_grateful"));
      }
      this.yes_btn._visible = false;
      this.no_btn._visible = false;
      this.blockTime_num = _global.setTimeout(this, "clickOnNo", 3000);
   }
   function delGrateful(Void)
   {
      this._mcSmartPopup.fire_mc.gotoAndPlay(1);
      _global.clearTimeout(this.blockTime_num);
      this.blockTime_num = null;
   }
   function clickOnNo(Void)
   {
      var _loc2_ = this._mcSmartPopup.preview_mc.item_mc;
      this.removePrevItem(_loc2_);
   }
   function removePrevItem(__clip)
   {
      if(this.sDistrName == "green_forge_mc")
      {
         this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_green_recycle_display"));
      }
      else
      {
         this.setMessage(this._mcSmartPopup.mes_txt, this._MsgMng.getMsgById("popup_realm_forge_display"));
      }
      this._mcSmartPopup.cnt_txt.text = "";
      this.yes_btn._visible = false;
      this.no_btn._visible = false;
      __clip.item = null;
      __clip.container_mc.removeMovieClip();
   }
   function clickOnOk(Void)
   {
      this._mcPopupMng.playClickSFX();
      this.closePopup();
   }
   function clickOnClose(Void)
   {
      this._mcPopupMng.playClickSFX();
      this.closePopup();
   }
   function closePopup(Void)
   {
      this.init_obj.owner_mc[this.init_obj.fun]();
      this._mcPopupMng.closePopup(this._mcPopup);
   }
}
