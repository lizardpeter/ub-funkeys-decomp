class rooms.CCarMart extends CWalkScreen
{
   var BITTY_DEPTH;
   var GRID_DEPTH;
   var MUSIC_DEPTH;
   var PATH_STORE;
   var _DataMng;
   var _parent;
   var activateBots;
   var attachMovie;
   var awardItem;
   var bg_mc;
   var bittyStartNode;
   var bitty_mc;
   var botCrds_array;
   var bots_array;
   var carCrds_array;
   var carIds_array;
   var carSfxs_array;
   var cars_array;
   var click_sfx;
   var createEmptyMovieClip;
   var createGrid;
   var getNextHighestDepth;
   var grid_mc;
   var isActive;
   var loadBittyByte;
   var loading_array;
   var message_cl;
   var music_mc;
   var nBotsQnt;
   var nPopupTimeout;
   var onEnterFrame;
   var onEnterScreen;
   var owner;
   var popup_mc;
   var purchase_sfx;
   var root;
   var sCurrency;
   var sCurrencyName;
   var sId;
   var sType;
   var sZone;
   var screen;
   var screenWidth;
   var selectedCar;
   var setAccess;
   var setSoundFXVolume;
   var storeId;
   var xmlData;
   var xmlStore;
   var VERSION = "4.0.01";
   var BG_DEPTH = 150;
   function CCarMart()
   {
      super();
      this.sType = "carmart";
      this.nBotsQnt = 1;
      this.sCurrency = "coins";
      this.sCurrencyName = "coins";
      this.carCrds_array = new Array({x:10,y:10},{x:14,y:10},{x:18,y:10},{x:23,y:10},{x:24,y:17},{x:23,y:24},{x:18,y:24},{x:14,y:24},{x:10,y:24},{x:30,y:18});
      this.carSfxs_array = new Array("a","b","c","d","e","f","g");
      this.botCrds_array = new Array({x:27,y:13},{x:28,y:25},{x:16,y:31});
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
   }
   function setActive(__flag)
   {
      CLogger.trace("CarMart::setActive:" + __flag);
      this.isActive = __flag;
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.activateBots(this.isActive);
      var _loc2_;
      if(this.isActive)
      {
         this.bitty_mc.setActive(this.isActive);
         this.music_mc.startMusic();
         this.startAnimation();
         _loc2_ = this.root.User.getMusicVolume();
         if(_loc2_ > 0)
         {
            this.setSoundFXVolume(_loc2_);
         }
      }
      else
      {
         this.bitty_mc.addAction({name:"setActive",arg:this.isActive});
         this.music_mc.setVolume(0);
         this.stopAnimation();
         this.setSoundFXVolume(0);
      }
   }
   function setData(__data, __access)
   {
      CLogger.trace("CarMart::setData: " + __data);
      this.xmlData = __data;
      this.loading_array = new Array();
      this.sId = this._parent.sId;
      this.sZone = this._parent.sZone;
      if(__access == null)
      {
         __access = this._DataMng.getZoneData(this.sZone)._xAccess;
      }
      this.setAccess(__access);
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc14_ = utils.xml.CXMLUtils.getAttributeAsString(_loc6_,"bgurl","");
      var _loc10_ = utils.xml.CXMLUtils.getAttributeAsString(_loc6_,"fgurl","");
      var _loc13_ = utils.xml.CXMLUtils.getAttributeAsString(_loc6_,"pdurl","");
      var _loc11_ = utils.xml.CXMLUtils.findChildByName(_loc6_,"grid",true);
      this.createGrid(_loc11_);
      this.loadLayout(_loc14_,_loc10_,_loc13_);
      var _loc15_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"store",true);
      this.storeId = utils.xml.CXMLUtils.getAttributeAsNumber(_loc15_,"id",0);
      var _loc4_;
      var _loc3_;
      var _loc5_;
      var _loc7_;
      var _loc2_;
      if(this.storeId > 0)
      {
         this.xmlStore = this._DataMng.getMartData(String(this.storeId)).xmlData;
         this.setCurrency(utils.xml.CXMLUtils.getAttributeAsString(this.xmlStore,"currency","coins"));
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlStore,"items",true);
         _loc3_ = new Array();
         _loc5_ = _loc4_.childNodes.length;
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc2_ = parseInt(_loc4_.childNodes[_loc7_].attributes.id);
            if(_loc3_[_loc2_.toString()] == null)
            {
               _loc3_[_loc2_.toString()] = 1;
            }
            _loc7_ = _loc7_ + 1;
         }
         this.carIds_array = new Array();
         for(_loc7_ in _loc3_)
         {
            this.carIds_array.push(Number(_loc7_));
         }
      }
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.loadBittyByte(this.root.User.getBittyByte());
      this.bittyStartNode = {x:parseInt(_loc9_.attributes.x),y:parseInt(_loc9_.attributes.y)};
      this.grid_mc.startTracePaths(new Array(this.bittyStartNode,this.botCrds_array[0]));
      var _loc8_;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false)
      {
         this.initCars();
         _loc8_ = this._DataMng.getMusicData("store");
         if(_loc8_ != null)
         {
            this.music_mc.init(_loc8_.url);
         }
         this.initSounds();
      }
      this.onEnterFrame = this.checkLoading;
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc","purchase_sfx",this.getNextHighestDepth());
      this.purchase_sfx.init("pur_item");
      this.attachMovie("soundfx_mc","click_sfx",this.getNextHighestDepth());
      this.click_sfx.init("click");
   }
   function loadLayout(__bgurl, __fgurl, __pdurl)
   {
      CLogger.trace("CarMart::loadLayout: " + __bgurl + " " + __fgurl + " " + __pdurl);
      if(__bgurl != null && __bgurl != "")
      {
         if(this.bg_mc == null)
         {
            this.bg_mc = this.createEmptyMovieClip("bg_mc",this.BG_DEPTH);
         }
         if(this.bg_mc.container_mc == null)
         {
            this.bg_mc.createEmptyMovieClip("container_mc",1);
         }
         this.bg_mc.container_mc.loadMovie(this.PATH_STORE + __bgurl);
         this.loading_array.push(this.bg_mc);
      }
   }
   function checkLoading(Void)
   {
      var _loc5_ = this.loading_array.length;
      var _loc3_ = _loc5_ - 1;
      var _loc4_;
      while(_loc3_ >= 0)
      {
         _loc4_ = this.loading_array[_loc3_];
         if(_loc4_.container_mc.getBytesLoaded() == _loc4_.container_mc.getBytesTotal())
         {
            this.loading_array.splice(_loc3_,1);
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this.loading_array.length == 0 && this.grid_mc._bPathTraced)
      {
         this.initBots(this.nBotsQnt);
         this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
         this.onEnterScreen();
         _global.setTimeout(this._parent,"initialized",1000);
         delete this.onEnterFrame;
      }
   }
   function initCars(Void)
   {
      CLogger.trace("CarMart::initCars: ");
      this.cars_array = new Array();
      var _loc8_ = this.carIds_array.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc6_;
      var _loc3_;
      var _loc7_;
      var _loc5_;
      while(_loc2_ < _loc8_)
      {
         _loc4_ = Math.floor(Math.random() * this.carIds_array.length);
         _loc6_ = this.carIds_array[_loc4_] + this.carSfxs_array[Math.floor(Math.random() * this.carSfxs_array.length)];
         this.carIds_array.splice(_loc4_,1);
         _loc3_ = this._DataMng.getItemData(_loc6_);
         if(_loc3_ != null)
         {
            _loc7_ = this.grid_mc.getNodeAt(this.carCrds_array[_loc2_]);
            _loc5_ = this.attachMovie("item_mc","item_" + _loc2_,this.GRID_DEPTH + 1 + _loc2_,{data:_loc3_,node:_loc7_,cnt:_loc2_});
            this.grid_mc.moveToNode(_loc5_,_loc7_);
            this.cars_array.push(_loc5_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function onItemLoaded(__item)
   {
      __item.container_mc._btn.addHint(__item.data.name + " - " + __item.data.cost + " " + this.sCurrency);
      __item.container_mc._btn.onRelease = function()
      {
         this._parent._parent._parent.selectCar(this._parent._parent);
      };
   }
   function onShowScreen(__owner)
   {
      this.owner = __owner;
      this.popup_mc = __owner.popup_mc;
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("gr_" + this.sId)]);
      if(_loc2_ != null)
      {
         this.showPopup(_loc2_,5000,false);
      }
      if(this.isActive)
      {
         this.setActive(this.isActive);
      }
   }
   function selectCar(__car)
   {
      CLogger.trace("CarMart::selectCar: " + __car);
      if(__car == null)
      {
         return undefined;
      }
      this.click_sfx.playSound(1);
      this.selectedCar = __car;
      var _loc3_;
      var _loc4_;
      if(this.root.User.getBalance(this.sCurrency) >= __car.data.cost)
      {
         _loc3_ = this.root.Format.triadFormatter(parseInt(__car.data.cost));
         _loc4_ = this.message_cl.getMsgById("mart_brg",[_loc3_,this.message_cl.getMsgById(this.sCurrency)]);
         this.showPopup(_loc4_,5000,true);
      }
      else
      {
         _loc4_ = this.message_cl.getMsgById("mart_sor",[this.message_cl.getMsgById(this.sCurrency)]);
         this.showPopup(_loc4_,5000,false);
      }
   }
   function clickOnDoor(__crd)
   {
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"leaveRoom",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.leaveRoom();
      }
   }
   function leaveRoom(Void)
   {
      this.click_sfx.playSound(1);
      var _loc3_ = this.message_cl.getMsgById("mart_snx",[this.message_cl.getMsgById("gr_" + this.sId)]);
      this.showPopup(_loc3_,0,false);
      this.root.toolBar_mc.clearMessage();
      _global.setTimeout(this.root.screenMng_mc,"closeScreen",2000,this.screen);
   }
   function showPopup(__msg, __timeout, __btn_visible)
   {
      CLogger.trace("CarMart::showPopup: " + __msg);
      _global.clearTimeout(this.nPopupTimeout);
      var _loc3_ = __btn_visible != null ? __btn_visible : false;
      this.popup_mc.bubble_mc.back_btn._visible = _loc3_;
      this.popup_mc.bubble_mc.yes_btn._visible = _loc3_;
      this.popup_mc.bubble_mc.no_btn._visible = _loc3_;
      this.popup_mc.bubble_mc.msg_txt._y = -186;
      this.popup_mc.bubble_mc.msg_txt.text = __msg;
      var _loc4_ = !_loc3_ ? 130 : 110;
      if(this.popup_mc.bubble_mc.msg_txt.textHeight < _loc4_)
      {
         this.popup_mc.bubble_mc.msg_txt._y += Math.round((_loc4_ - this.popup_mc.bubble_mc.msg_txt.textHeight) / 2);
      }
      this.bots_array[0].stopWalking();
      this.bots_array[0].addAction({name:"rotateTo",arg:"stop"});
      this.bots_array[0].addAction({name:"setActive",arg:false});
      _global.setTimeout(this,"fitBubble",500);
      this.popup_mc.bubble_mc._visible = false;
      this.popup_mc._visible = true;
      if(__timeout != null && __timeout > 0)
      {
         this.nPopupTimeout = _global.setTimeout(this,"hidePopup",__timeout);
      }
   }
   function fitBubble(Void)
   {
      CLogger.trace("CarMart::fitBubble: ");
      var _loc2_ = {x:this.bots_array[0]._x,y:this.bots_array[0]._y - 18};
      if(_loc2_.x + this.popup_mc.bubble_mc._width > this.screenWidth)
      {
         this.popup_mc.bubble_mc.b_mc.gotoAndStop("left");
         _loc2_.x -= 370;
      }
      else
      {
         this.popup_mc.bubble_mc.b_mc.gotoAndStop("right");
      }
      this.popup_mc.globalToLocal(_loc2_);
      this.popup_mc.bubble_mc._x = _loc2_.x;
      this.popup_mc.bubble_mc._y = _loc2_.y;
      this.popup_mc.bubble_mc._visible = true;
   }
   function hidePopup(Void)
   {
      CLogger.trace("CarMart::hidePopup: " + this.bots_array[0]);
      this.popup_mc._visible = false;
      this.bots_array[0].stopWalking();
      this.bots_array[0].setActive(true);
      this.bots_array[0].walking();
   }
   function clickOnBuyYes(Void)
   {
      CLogger.trace("CarMart::clickOnBuyYes: ");
      this.click_sfx.playSound(1);
      this.purchase_sfx.playSound(1);
      var _loc3_ = this.getCurrency();
      this.root.User.changeBalance(-1 * this.selectedCar.data.cost,_loc3_);
      this.root.User.buyItem(this.selectedCar.data.id,1,_loc3_);
      var _loc2_ = this._DataMng.getItemData(this.selectedCar.data.id);
      if(_loc2_ != null && _loc2_.type == 22)
      {
         this.root.User.setCar(true);
         if(this.root.User.findMilestone("22") == null)
         {
            this.root.popupMng_mc.openMilestonePopup("22",this.sZone);
         }
      }
      this.hidePopup();
   }
   function clickOnBuyNo()
   {
      this.click_sfx.playSound(1);
      this.hidePopup();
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
   function initBots(__n)
   {
      if(__n == null || __n == 0)
      {
         return undefined;
      }
      var _loc10_ = {x:this.grid_mc._x,y:this.grid_mc._y};
      var _loc12_ = {x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height};
      var _loc3_ = 0;
      var _loc7_;
      var _loc5_;
      var _loc6_;
      var _loc4_;
      while(_loc3_ < __n)
      {
         _loc7_ = this._DataMng.getFunkeyData("S0000001");
         _loc5_ = Math.floor(Math.random() * this.botCrds_array.length);
         _loc6_ = this.grid_mc.getNodeAt(this.botCrds_array[_loc5_]);
         this.botCrds_array.splice(_loc5_);
         _loc4_ = this.attachMovie("bot_mc","bot" + _loc3_ + "_mc",this.BITTY_DEPTH + _loc3_ + 1,{data:_loc7_});
         this.grid_mc.moveToNode(_loc4_,_loc6_);
         _global.setTimeout(_loc4_,"walking",1000);
         this.bots_array.push(_loc4_);
         _loc3_ = _loc3_ + 1;
      }
   }
   function startAnimation(Void)
   {
   }
   function stopAnimation(Void)
   {
   }
   function activeObject(__obj)
   {
      var _loc0_;
      if((_loc0_ = __obj.kind) === "questItem")
      {
         this.awardItem(__obj.sid);
         __obj.removeMovieClip();
      }
   }
   function onCloseScreen(Void)
   {
      _global.setTimeout(this.root.QuestMng,"checkEvents",35,"enter");
   }
}
