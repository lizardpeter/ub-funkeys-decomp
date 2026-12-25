class CStore extends MovieClip
{
   var PATH_ITEMS;
   var PATH_STORE;
   var allitems_array;
   var click_sfx;
   var container_mc;
   var currItem;
   var hColor;
   var isActive;
   var item;
   var items_array;
   var keyListener;
   var layout_mc;
   var message_cl;
   var music_mc;
   var nPrevVisitTime;
   var nVisitTime;
   var objDataSet;
   var onEnterFrame;
   var owner;
   var purchase_sfx;
   var rarity_array;
   var root;
   var sId;
   var screen;
   var selectedItem;
   var showitems_array;
   var xmlData;
   var sType = "store";
   var sName = "";
   var isMega = false;
   var nShowItems = 0;
   var screenWidth = 800;
   var screenHeight = 600;
   var MUSIC_DEPTH = 100;
   var LAYOUT_DEPTH = 150;
   var sr_array = new Array();
   var rotation_array = new Array();
   function CStore()
   {
      super();
      this.screen = this._parent._parent;
      this.root = this.screen._parent._parent;
      this.message_cl = this.root.MsgMng;
      this.items_array = new Array();
      this.selectedItem = null;
      this.rarity_array = ["Normal","Rare","Very Rare"];
      if(utils.storages.CStaticStorage == undefined)
      {
         this.PATH_STORE = "";
         this.PATH_ITEMS = "";
      }
      else
      {
         this.PATH_STORE = String(utils.storages.CStaticStorage.getData("PATH_STORE",""));
         this.PATH_ITEMS = String(utils.storages.CStaticStorage.getData("PATH_ITEMS",""));
      }
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      if(__flag == true)
      {
         this.music_mc.startMusic();
         this.music_mc.setVolume(this.root.User.getMusicVolume());
      }
      else
      {
         this.music_mc.setVolume(0);
      }
   }
   function setData(__data)
   {
      this.xmlData = __data;
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.sId = this._parent.sId;
      this.sName = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"name","");
      this.isMega = this.screen.isMega == null ? this.isMega : this.screen.isMega;
      this.nShowItems = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"show-items",0);
      if(this.isMega == false)
      {
         this.initRotation();
      }
      var _loc3_ = this.root.User.findMart(this.sId);
      this.nPrevVisitTime = _loc3_ != null ? parseInt(_loc3_.attributes.time) : 0;
      var _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"url","");
      this.loadLayout(this.PATH_STORE + _loc6_);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"items",true);
      this.setItems(_loc5_);
      this.nVisitTime = this.root.User.getPlayTime();
      this.root.User.saveLastVisit2Mart(this.sId,this.nVisitTime);
      this.rotateItems();
      this.filterItemsByRarity();
      var _loc4_;
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         _loc4_ = this.objDataSet.getMusicData(this.sType);
         if(_loc4_ != undefined)
         {
            this.music_mc.init(_loc4_.url);
         }
      }
      this.currItem = -1;
      this.displayItems();
      _global.setTimeout(this,"selectItem",1000,this._parent.item1_mc);
      this.initSounds();
      this._parent.initialized();
   }
   function onShowStore(Void)
   {
      this.displayNaviBtns();
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("mart_" + this.sId)]);
      if(_loc2_ != null)
      {
         this._parent.showPopup(_loc2_,5000,false);
      }
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc","purchase_sfx",this.getNextHighestDepth());
      this.purchase_sfx.init("pur_item");
      this.attachMovie("soundfx_mc","click_sfx",this.getNextHighestDepth());
      this.click_sfx.init("click");
   }
   function initRotation(Void)
   {
      CLogger.trace("Store::initRotation: ");
      this.rotation_array = this.objDataSet.getAllStockRotation();
      var _loc4_ = this.rotation_array.length;
      this.sr_array = new Array(_loc4_);
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = String(this.rotation_array[_loc2_].id);
         this.sr_array[_loc3_] = new Object();
         this.sr_array[_loc3_].time = parseInt(this.rotation_array[_loc2_].time);
         this.sr_array[_loc3_].percent = parseInt(this.rotation_array[_loc2_].percent);
         this.sr_array[_loc3_].items_array = new Array();
         _loc2_ = _loc2_ + 1;
      }
   }
   function initBtns(Void)
   {
      this.layout_mc.container_mc.buy_btn.onRelease = this.clickOnBuy;
      this.layout_mc.container_mc.right_btn.onRelease = function()
      {
         this._parent._parent._parent.clickOnForward();
      };
      this.layout_mc.container_mc.left_btn.onRelease = function()
      {
         this._parent._parent._parent.clickOnBackward();
      };
      this.layout_mc.container_mc.back_btn.onRelease = function()
      {
         this._parent._parent._parent.leaveRoom();
      };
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
      if(__url == undefined)
      {
         return undefined;
      }
      if(this.layout_mc == undefined)
      {
         this.layout_mc = this.createEmptyMovieClip("layout_mc",this.LAYOUT_DEPTH);
      }
      else
      {
         this.layout_mc.swapDepths(this.LAYOUT_DEPTH);
      }
      if(this.layout_mc.container_mc == undefined)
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
      var _loc6_ = __data.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      while(_loc3_ < _loc6_)
      {
         if(__data.childNodes[_loc3_].nodeName == "item")
         {
            _loc2_ = this.setItem(__data.childNodes[_loc3_]);
            if(_loc2_ != undefined)
            {
               if(this.isMega == true)
               {
                  this.allitems_array.push(_loc2_);
               }
               else
               {
                  _loc4_ = this.root.User.findItemInMart(this.sId,_loc2_.id);
                  _loc2_.lastTime = _loc4_ == null ? 0 : parseInt(_loc4_.attributes.time);
                  _loc2_.nextTime = _loc2_.lastTime + this.sr_array[String(_loc2_.stock_rotation)].time;
                  this.sr_array[String(_loc2_.stock_rotation)].items_array.push(_loc2_);
               }
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function setItem(__data)
   {
      var _loc2_ = new Object();
      var _loc3_ = __data.attributes.id;
      _loc2_ = this.objDataSet.getStaffData(String(_loc3_));
      return _loc2_;
   }
   function rotateItems(Void)
   {
      CLogger.trace("Store::rotateItems:");
      this.showitems_array = new Array();
      var _loc7_;
      var _loc8_;
      var _loc3_;
      var _loc5_;
      var _loc6_;
      var _loc2_;
      var _loc4_;
      if(this.isMega == true)
      {
         _loc7_ = this.allitems_array.slice();
         _loc8_ = _loc7_.length < this.nShowItems ? _loc7_.length : this.nShowItems;
         _loc3_ = _loc8_ - 1;
         while(_loc3_ >= 0)
         {
            _loc5_ = Math.floor(Math.random() * _loc7_.length);
            _loc6_ = _loc7_[_loc5_];
            _loc7_.splice(_loc5_,1);
            if(_loc6_ != null)
            {
               this.showitems_array.push(_loc6_);
            }
            _loc3_ = _loc3_ - 1;
         }
         false;
      }
      else
      {
         for(var _loc9_ in this.sr_array)
         {
            _loc2_ = this.sr_array[_loc9_];
            _loc2_.items_array.sortOn("nextTime",Array.NUMERIC);
            _loc4_ = _loc2_.percent != 0 ? Math.round(this.nShowItems * _loc2_.percent / 100) : _loc2_.items_array.length;
            _loc4_ = _loc4_ <= _loc2_.items_array.length ? _loc4_ : _loc2_.items_array.length;
            _loc3_ = 0;
            while(_loc3_ < _loc4_)
            {
               if(_loc2_.items_array[_loc3_] != null)
               {
                  this.showitems_array.push(_loc2_.items_array[_loc3_]);
               }
               _loc3_ = _loc3_ + 1;
            }
         }
      }
      CLogger.trace("rotateItems: result = " + this.showitems_array.length);
   }
   function filterItemsByRarity(Void)
   {
      CLogger.trace("Store::filterItemsByRarity:");
      this.items_array = new Array();
      var _loc3_ = parseInt(this.root.User.getBittyByte().rarity);
      _loc3_ = !isNaN(_loc3_) ? _loc3_ : 0;
      var _loc4_ = this.showitems_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(parseInt(this.showitems_array[_loc2_].rarity) <= _loc3_)
         {
            this.items_array.push(this.showitems_array[_loc2_]);
            this.root.User.saveLastTime4Item(this.sId,this.showitems_array[_loc2_].id,this.nVisitTime);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.root.User.forceSaveProfile();
   }
   function displayItems(Void)
   {
      CLogger.trace("Store::displayItems: " + this.currItem + " from " + this.items_array.length);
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
      CLogger.trace("Store::displayNaviBtns: " + this.currItem);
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
      if(__mc == undefined)
      {
         return undefined;
      }
      var _loc2_ = this.currItem + (__mc.index - 1);
      CLogger.trace("Store::selectItem: " + _loc2_ + "  " + this.currItem);
      if(_loc2_ != this.currItem)
      {
         this.currItem = _loc2_;
         this.displayNaviBtns();
         this.displayItems();
      }
      this.selectedItem = this._parent.item1_mc;
      this.previewSelected();
      var _loc4_;
      var _loc3_;
      if(this.selectedItem.item != null)
      {
         this._parent.selection_mc._visible = true;
         _loc4_ = this.selectedItem.item.cost != 1 ? " Coins" : " Coin";
         _loc3_ = this.root.Format.triadFormatter(parseInt(this.selectedItem.item.cost));
         this.root.toolBar_mc.showMessage(this.selectedItem.item.name + " - " + _loc3_ + _loc4_);
      }
      else
      {
         this._parent.selection_mc._visible = true;
      }
   }
   function previewSelected(Void)
   {
      var _loc2_ = this._parent.preview_mc.item_mc;
      _loc2_.item = this.selectedItem.item;
      _loc2_.container_mc.removeMovieClip();
      if(this.selectedItem.item == null)
      {
         return undefined;
      }
      _loc2_.createEmptyMovieClip("container_mc",1);
      _loc2_.container_mc._visible = false;
      var _loc3_;
      var _loc4_;
      if(this.selectedItem.item.type == 0)
      {
         _loc2_.container_mc._x = _loc2_.container_mc._y = -100;
         _loc2_.container_mc.beginFill(this.selectedItem.item.fill,100);
         _loc2_.container_mc.lineTo(200,0);
         _loc2_.container_mc.lineTo(200,200);
         _loc2_.container_mc.lineTo(0,200);
         _loc2_.container_mc.lineTo(0,0);
         _loc2_.container_mc.endFill();
         _loc2_.container_mc._visible = true;
      }
      else if(this.selectedItem.item.type == 1)
      {
         _loc2_.container_mc._x = _loc2_.container_mc._y = -100;
         _loc3_ = new flash.geom.Matrix();
         _loc4_ = new controls.bmpdLoader.CBmDataLoader(_loc2_.container_mc,this.selectedItem.item.fill,200,200,_loc3_);
         _loc2_.container_mc._visible = true;
      }
      else
      {
         _loc2_.container_mc.loadMovie(this.PATH_ITEMS + this.selectedItem.item.fill);
         _loc2_.onEnterFrame = function()
         {
            if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal() && this.container_mc._width > 0)
            {
               this.container_mc._x = - Math.round(this.container_mc._width / 2);
               this.container_mc._y = this.container_mc._height <= 160 ? - Math.round(this.container_mc._height / 2) : - Math.round(this.container_mc._height - 80);
               this.container_mc.gotoAndStop(this.item.frame);
               this.container_mc._visible = true;
               delete this.onEnterFrame;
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
      _loc2_._parent.hidePopup();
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
      _loc2_._parent.hidePopup();
      _loc2_.currItem++;
      _loc2_.displayNaviBtns();
      _loc2_.displayItems();
      _loc2_.click_sfx.playSound(1);
      _loc2_.selectItem(_loc2_._parent.item1_mc);
   }
   function clickOnBuy(Void)
   {
      var _loc2_ = this._parent._parent._parent;
      _loc2_._parent.hidePopup();
      var _loc3_ = _loc2_.selectedItem.item;
      _loc2_.click_sfx.playSound(1);
      var _loc4_;
      var _loc5_;
      if(_loc2_.root.User.getBalance() >= _loc3_.cost)
      {
         _loc4_ = _loc2_.root.Format.triadFormatter(parseInt(_loc3_.cost));
         _loc5_ = _loc2_.message_cl.getMsgById("mart_brg",[_loc4_]);
         _loc2_._parent.showPopup(_loc5_,0,true);
      }
      else
      {
         _loc5_ = _loc2_.message_cl.getMsgById("mart_sor");
         _loc2_._parent.showPopup(_loc5_,5000,false);
      }
   }
   function leaveRoom(Void)
   {
      var _loc3_ = this;
      _loc3_.lockBtns(false);
      _loc3_.click_sfx.playSound(1);
      var _loc4_ = _loc3_.message_cl.getMsgById("mart_snx",[_loc3_.message_cl.getMsgById("mart_" + _loc3_.sId)]);
      _loc3_._parent.showPopup(_loc4_,0,false);
      this.root.toolBar_mc.clearMessage("");
      _global.setTimeout(_loc3_.root.screenMng_mc,"closeScreen",2000,_loc3_.screen);
   }
   function updateBittyByte(__bb)
   {
      CLogger.trace("Store::updateBittyByte: " + __bb.id);
      this.filterItemsByRarity();
      if(this.items_array.length - 2 < this.currItem)
      {
         this.currItem = this.items_array.length != 0 ? this.items_array.length - 2 : -1;
      }
      this.displayNaviBtns();
      this.displayItems();
      this.selectItem(this._parent.item1_mc);
   }
}
