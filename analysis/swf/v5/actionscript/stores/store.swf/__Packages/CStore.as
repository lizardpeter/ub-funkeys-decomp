class CStore extends MovieClip
{
   var PATH_ITEMS;
   var PATH_STORE;
   var _DataMng;
   var _oMartData;
   var allitems_array;
   var click_sfx;
   var container_mc;
   var currItem;
   var hColor;
   var isActive;
   var isMega;
   var item;
   var items_array;
   var keyListener;
   var layout_mc;
   var message_cl;
   var music_mc;
   var nPopupTimeout;
   var nShowItems;
   var onEnterFrame;
   var owner;
   var popup_mc;
   var purchase_sfx;
   var rarity_array;
   var root;
   var sCurrency;
   var sCurrencyName;
   var sId;
   var sZone;
   var screen;
   var selectedItem;
   var showitems_array;
   var xmlData;
   var VERSION = "4.0.02";
   var sType = "store";
   var screenWidth = 800;
   var screenHeight = 600;
   var MUSIC_DEPTH = 100;
   var LAYOUT_DEPTH = 150;
   function CStore()
   {
      super();
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.screen = this._parent._parent;
      this.message_cl = this.root.MsgMng;
      this._DataMng = this.root.DataMng;
      this.isMega = false;
      this.nShowItems = 0;
      this.sCurrency = "coins";
      this.sCurrencyName = "coins";
      this.items_array = new Array();
      this.selectedItem = null;
      this.rarity_array = ["Normal","Rare","Very Rare"];
      this.PATH_STORE = String(utils.storages.CStaticStorage.getData("PATH_STORE",""));
      this.PATH_ITEMS = String(utils.storages.CStaticStorage.getData("PATH_ITEMS",""));
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
      this.popup_mc = this._parent.popup_mc;
      this.popup_mc.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnBuyYes);
      this.popup_mc.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnBuyNo);
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      if(__flag == true)
      {
         this.music_mc.startMusic();
         this.startAnimation();
         this.music_mc.setVolume(this.root.User.getMusicVolume());
      }
      else
      {
         this.music_mc.setVolume(0);
         this.stopAnimation();
      }
   }
   function setData(__data)
   {
      this.xmlData = __data;
      this.sId = this._parent.sId;
      this.sZone = this._parent.sZone;
      this._oMartData = this._DataMng.getMartData(this.sId);
      this.setCurrency(utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"currency","coins"));
      this.isMega = this.screen.isMega == null ? this.isMega : this.screen.isMega;
      this.nShowItems = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"show-items",0);
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"url","");
      this.loadLayout(this.PATH_STORE + _loc5_);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"items",true);
      this.setItems(_loc4_);
      this.rotateItems();
      this.filterItemsByRarity();
      var _loc3_;
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         _loc3_ = this._DataMng.getMusicData(this.sType);
         if(_loc3_ != null)
         {
            this.music_mc.init(_loc3_.url);
         }
      }
      this.currItem = -1;
      this.displayItems();
      _global.setTimeout(this,"selectItem",1000,this._parent.item1_mc);
      this.initSounds();
      this._parent.initialized();
   }
   function getCurrency(Void)
   {
      return this.sCurrency;
   }
   function setCurrency(__curr)
   {
      this.sCurrency = __curr;
      this.sCurrencyName = this.message_cl.getMsgById(__curr);
   }
   function onShowStore(Void)
   {
      this.displayNaviBtns();
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("mart_" + this.sId)]);
      if(_loc2_ != null)
      {
         this.showPopup(_loc2_,5000,false);
      }
      this.root.QuestMng.checkEvents("enter");
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc","purchase_sfx",this.getNextHighestDepth());
      this.purchase_sfx.init("pur_item");
      this.attachMovie("soundfx_mc","click_sfx",this.getNextHighestDepth());
      this.click_sfx.init("click");
   }
   function initBtns(Void)
   {
      this.layout_mc.container_mc.buy_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnBuy);
      this.layout_mc.container_mc.right_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnForward);
      this.layout_mc.container_mc.left_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnBackward);
      this.layout_mc.container_mc.back_btn.onRelease = utils.delegate.DelegateX.create(this,this.leaveRoom);
      this.keyListener = new Object();
      this.keyListener.owner = this;
      this.keyListener.onKeyDown = function()
      {
         switch(Key.getCode())
         {
            case 37:
               this.owner.clickOnBackward();
               break;
            case 39:
               this.owner.clickOnForward();
            default:
               return;
         }
      };
      Key.addListener(this.keyListener);
      this.displayNaviBtns();
   }
   function getData(Void)
   {
      return this.xmlData;
   }
   function getGrid(Void)
   {
      return null;
   }
   function loadLayout(__url)
   {
      if(__url == null)
      {
         return undefined;
      }
      if(this.layout_mc == null)
      {
         this.layout_mc = this.createEmptyMovieClip("layout_mc",this.LAYOUT_DEPTH);
      }
      else
      {
         this.layout_mc.swapDepths(this.LAYOUT_DEPTH);
      }
      if(this.layout_mc.container_mc == null)
      {
         this.layout_mc.createEmptyMovieClip("container_mc",1);
      }
      else
      {
         this.layout_mc.container_mc.unloadMovie();
      }
      this.layout_mc.container_mc.loadMovie(__url);
      this.layout_mc.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            this._parent.initBtns();
            this.onEnterFrame = null;
         }
      };
   }
   function setItems(__data)
   {
      this.allitems_array = new Array();
      var _loc5_ = __data.childNodes.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         if(__data.childNodes[_loc2_].nodeName == "item")
         {
            _loc3_ = this.setItem(__data.childNodes[_loc2_]);
            if(_loc3_ != null)
            {
               this.allitems_array.push(_loc3_);
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setItem(__data)
   {
      return this._DataMng.getItemData(String(__data.attributes.id));
   }
   function rotateItems(Void)
   {
      CLogger.trace("Store::rotateItems: " + this.nShowItems + " from " + this.allitems_array.length);
      this.showitems_array = new Array();
      var _loc2_ = this.allitems_array.slice();
      var _loc6_ = _loc2_.length;
      var _loc5_ = _loc6_ - 1;
      while(_loc5_ >= 0)
      {
         if(_loc2_[_loc5_].rarity != "0")
         {
            this.showitems_array.push(_loc2_[_loc5_]);
            _loc2_.splice(_loc5_,1);
         }
         _loc5_ = _loc5_ - 1;
      }
      CLogger.trace("rotateItems: R-VR result = " + this.showitems_array.length);
      _loc6_ = _loc2_.length < this.nShowItems ? _loc2_.length : this.nShowItems;
      _loc5_ = _loc6_ - 1;
      var _loc3_;
      var _loc4_;
      while(_loc5_ >= 0)
      {
         _loc3_ = Math.floor(Math.random() * _loc2_.length);
         _loc4_ = _loc2_[_loc3_];
         _loc2_.splice(_loc3_,1);
         if(_loc4_ != null)
         {
            this.showitems_array.push(_loc4_);
         }
         _loc5_ = _loc5_ - 1;
      }
      false;
      CLogger.trace("rotateItems: result = " + this.showitems_array.length);
   }
   function filterItemsByRarity(Void)
   {
      this.items_array = new Array();
      var _loc5_ = this.root.User.getBittyByte();
      var _loc4_ = parseInt(_loc5_.rarity);
      _loc4_ = !isNaN(_loc4_) ? _loc4_ : 0;
      CLogger.trace("Store::filterItemsByRarity: " + _loc4_);
      var _loc6_ = this.showitems_array.length;
      var _loc2_ = 0;
      var _loc3_;
      for(; _loc2_ < _loc6_; _loc2_ = _loc2_ + 1)
      {
         _loc3_ = parseInt(this.showitems_array[_loc2_].rarity);
         if(_loc3_ <= _loc4_)
         {
            if(_loc4_ > 0 && _loc3_ > 0)
            {
               if(this._oMartData.checkAccess(_loc5_.id) == false)
               {
                  continue;
               }
            }
            this.items_array.push(this.showitems_array[_loc2_]);
         }
      }
   }
   function displayItems(Void)
   {
      var _loc3_ = this.currItem;
      var _loc4_;
      var _loc2_;
      while(_loc3_ < this.currItem + 3)
      {
         var item = this.items_array[_loc3_];
         _loc4_ = _loc3_ - this.currItem;
         _loc2_ = this._parent["item" + _loc4_ + "_mc"];
         _loc2_.index = _loc4_;
         _loc2_.container_mc.removeMovieClip();
         if(item != null)
         {
            _loc2_._btn.enabled = true;
            _loc2_.item = item;
            _loc2_.createEmptyMovieClip("container_mc",10);
            _loc2_.container_mc.loadMovie(this.PATH_ITEMS + item.iconurl);
            _loc2_.container_mc._visible = false;
            _loc2_.onEnterFrame = function()
            {
               if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal() && this.container_mc._width > 0)
               {
                  if(this.item.type == 0)
                  {
                     this.hColor = this.item.fill;
                  }
                  else
                  {
                     this.container_mc.gotoAndStop(this.item.frame);
                  }
                  this.container_mc._btn._visible = false;
                  this.container_mc._visible = true;
                  delete this.onEnterFrame;
               }
            };
         }
         else
         {
            _loc2_._btn.enabled = false;
            _loc2_.item = null;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function displayNaviBtns(Void)
   {
      var _loc2_ = this.items_array.length;
      this.layout_mc.container_mc.buy_btn.enabled = _loc2_ > 0;
      this.layout_mc.container_mc.right_btn.enabled = this.currItem + 3 <= _loc2_;
      this.layout_mc.container_mc.left_btn.enabled = this.currItem >= 0;
   }
   function lockBtns(__flag)
   {
      this.layout_mc.container_mc.buy_btn.enabled = __flag;
      this.layout_mc.container_mc.right_btn.enabled = __flag;
      this.layout_mc.container_mc.left_btn.enabled = __flag;
      this.layout_mc.container_mc.back_btn.enabled = __flag;
   }
   function selectItem(__mc)
   {
      if(__mc == null)
      {
         return undefined;
      }
      this.root.cteateTempFocus();
      var _loc2_ = this.currItem + (__mc.index - 1);
      if(_loc2_ != this.currItem)
      {
         this.currItem = _loc2_;
         this.displayNaviBtns();
         this.displayItems();
      }
      this.selectedItem = this._parent.item1_mc;
      this.previewSelected();
      var _loc3_;
      if(this.selectedItem.item != null)
      {
         this._parent.selection_mc._visible = true;
         _loc3_ = this.root.Format.triadFormatter(parseInt(this.selectedItem.item.cost)) + " ";
         this.root.toolBar_mc.showMessage(this.selectedItem.item.name + " - " + _loc3_ + this.sCurrencyName);
      }
      else
      {
         this._parent.selection_mc._visible = true;
      }
   }
   function previewSelected(Void)
   {
      var clip = this._parent.preview_mc.item_mc;
      clip.item = this.selectedItem.item;
      clip.container_mc.removeMovieClip();
      if(this.selectedItem.item == null)
      {
         return undefined;
      }
      clip.createEmptyMovieClip("container_mc",1);
      clip.container_mc._visible = false;
      var _loc2_;
      var _loc3_;
      var _loc4_;
      var _loc9_;
      var _loc6_;
      if(this.selectedItem.item.type == 0)
      {
         clip.container_mc._x = clip.container_mc._y = -100;
         clip.container_mc.beginFill(this.selectedItem.item.fill,100);
         clip.container_mc.lineTo(200,0);
         clip.container_mc.lineTo(200,200);
         clip.container_mc.lineTo(0,200);
         clip.container_mc.lineTo(0,0);
         clip.container_mc.endFill();
         clip.container_mc._visible = true;
      }
      else if(this.selectedItem.item.type == 1 || this.selectedItem.item.isPaint)
      {
         _loc2_ = parseInt(this.selectedItem.item.id);
         _loc3_ = new flash.geom.Matrix();
         _loc4_ = String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + this.selectedItem.item.fill;
         if(_loc2_ == 183 || _loc2_ == 206 || _loc2_ == 456)
         {
            _loc9_ = 800;
            _loc6_ = 600;
            clip.container_mc._x = -700;
            clip.container_mc._y = -500;
         }
         else
         {
            _loc9_ = 800;
            _loc6_ = 600;
            clip.container_mc._x = clip.container_mc._y = -100;
         }
         clip.container_mc.init_obj = {fill_str:this.selectedItem.item.sid,width_num:_loc9_,height_num:_loc6_,matrix_obj:_loc3_,ovner_mc:clip.container_mc};
         clip.container_mc.createEmptyMovieClip("bmp_fill_mc",clip.container_mc.getNextHighestDepth()).loadMovie(_loc4_);
         clip.container_mc._visible = false;
      }
      else
      {
         clip.container_mc.loadMovie(this.PATH_ITEMS + this.selectedItem.item.fill);
         clip.onEnterFrame = function()
         {
            if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal() && this.container_mc._width > 0)
            {
               this.container_mc.gotoAndStop(this.item.frame);
               if(this.container_mc._currentframe == this.item.frame)
               {
                  if(clip.item.m_x != null && clip.item.m_y != null)
                  {
                     this.container_mc._x = clip.item.m_x;
                     this.container_mc._y = clip.item.m_y;
                  }
                  else
                  {
                     this.container_mc._x = - Math.round(this.container_mc._width / 2);
                     this.container_mc._y = this.container_mc._height <= 160 ? - Math.round(this.container_mc._height / 2) : - Math.round(this.container_mc._height - 80);
                  }
                  this.container_mc._visible = true;
                  delete this.onEnterFrame;
               }
            }
         };
      }
   }
   function clickOnBackward(Void)
   {
      var _loc2_ = this;
      if(_loc2_.isActive == false)
      {
         return undefined;
      }
      if(_loc2_.layout_mc.container_mc.left_btn.enabled == false)
      {
         return undefined;
      }
      this.root.cteateTempFocus();
      _loc2_.hidePopup();
      _loc2_.currItem--;
      _loc2_.displayNaviBtns();
      _loc2_.displayItems();
      _loc2_.click_sfx.playSound(1);
      _loc2_.selectItem(_loc2_._parent.item1_mc);
   }
   function clickOnForward(Void)
   {
      var _loc2_ = this;
      if(_loc2_.isActive == false)
      {
         return undefined;
      }
      if(_loc2_.layout_mc.container_mc.right_btn.enabled == false)
      {
         return undefined;
      }
      this.root.cteateTempFocus();
      _loc2_.hidePopup();
      _loc2_.currItem++;
      _loc2_.displayNaviBtns();
      _loc2_.displayItems();
      _loc2_.click_sfx.playSound(1);
      _loc2_.selectItem(_loc2_._parent.item1_mc);
   }
   function clickOnBuy(Void)
   {
      var _loc2_ = this;
      _loc2_.hidePopup();
      this.root.cteateTempFocus();
      var _loc3_ = _loc2_.selectedItem.item;
      _loc2_.click_sfx.playSound(1);
      var _loc4_;
      var _loc5_;
      if(_loc2_.root.User.getBalance(_loc2_.sCurrency) >= _loc3_.cost)
      {
         _loc4_ = _loc2_.root.Format.triadFormatter(parseInt(_loc3_.cost));
         _loc5_ = _loc2_.message_cl.getMsgById("mart_brg",[_loc4_,_loc2_.message_cl.getMsgById(_loc2_.sCurrency)]);
         _loc2_.showPopup(_loc5_,0,true);
      }
      else
      {
         _loc5_ = _loc2_.message_cl.getMsgById("mart_sor",[_loc2_.message_cl.getMsgById(_loc2_.sCurrency)]);
         _loc2_.showPopup(_loc5_,5000,false);
      }
   }
   function leaveRoom(Void)
   {
      var _loc3_ = this;
      _loc3_.lockBtns(false);
      _loc3_.click_sfx.playSound(1);
      var _loc4_ = _loc3_.message_cl.getMsgById("mart_snx",[_loc3_.message_cl.getMsgById("mart_" + _loc3_.sId)]);
      _loc3_.showPopup(_loc4_,0,false);
      _loc3_.root.toolBar_mc.clearMessage();
      _global.setTimeout(_loc3_.root.toolBar_mc,"showCurrency",1980,"coins");
      _global.setTimeout(_loc3_.root.toolBar_mc,"showBalance",1980,_loc3_.root.User.getBalance("coins"));
      _global.setTimeout(_loc3_.root.screenMng_mc,"closeScreen",2000,_loc3_.screen);
   }
   function updateBittyByte(__bb)
   {
      this.filterItemsByRarity();
      if(this.items_array.length - 2 < this.currItem)
      {
         this.currItem = this.items_array.length != 0 ? this.items_array.length - 2 : -1;
      }
      this.displayNaviBtns();
      this.displayItems();
      this.selectItem(this._parent.item1_mc);
   }
   function startAnimation(Void)
   {
      this.layout_mc.container_mc.playIt();
   }
   function stopAnimation(Void)
   {
      this.layout_mc.container_mc.stopIt();
   }
   function showPopup(__msg, __timeout, __btn_visible)
   {
      var _loc3_ = __btn_visible != null ? __btn_visible : false;
      this.popup_mc.back_btn._visible = _loc3_;
      this.popup_mc.yes_btn._visible = _loc3_;
      this.popup_mc.no_btn._visible = _loc3_;
      this.popup_mc.msg_txt._y = -190;
      this.popup_mc.msg_txt.text = __msg;
      var _loc4_ = !_loc3_ ? 130 : 110;
      if(this.popup_mc.msg_txt.textHeight < _loc4_)
      {
         this.popup_mc.msg_txt._y += Math.round((_loc4_ - this.popup_mc.msg_txt.textHeight) / 2);
      }
      _global.clearTimeout(this.nPopupTimeout);
      if(__timeout != null && __timeout > 0)
      {
         this.nPopupTimeout = _global.clearTimeout(this,"hidePopup",__timeout);
      }
      this.popup_mc._visible = true;
   }
   function hidePopup(Void)
   {
      this.popup_mc._visible = false;
   }
   function clickOnBuyYes(Void)
   {
      this.click_sfx.playSound(1);
      this.purchase_sfx.playSound(1);
      var _loc3_ = this.getCurrency();
      this.root.User.changeBalance(-1 * this.selectedItem.item.cost,_loc3_);
      this.root.User.buyItem(this.selectedItem.item.id,1,_loc3_);
      var _loc2_ = parseInt(this.selectedItem.item.id);
      if(_loc2_ == 422)
      {
         if(this.root.User.findMilestone("35") == null)
         {
            this.root.popupMng_mc.openMilestonePopup("35");
         }
         this.root.User.setCPhone(true);
         this.root.UserPlugin.sendChangePhoneStatus("1");
         this.root.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
      }
      else if(_loc2_ == 349 || _loc2_ == 353 || _loc2_ == 357 || _loc2_ == 361)
      {
         if(this.root.User.findMilestone("36") == null)
         {
            this.root.popupMng_mc.openMilestonePopup("36");
         }
         this.root.User.setPhone(true);
         this.root.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
      }
      this.hidePopup();
   }
   function clickOnBuyNo()
   {
      this.click_sfx.playSound(1);
      this.hidePopup();
   }
}
