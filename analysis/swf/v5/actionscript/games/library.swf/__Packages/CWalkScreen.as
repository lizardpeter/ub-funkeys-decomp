class CWalkScreen extends MovieClip
{
   var PATH_BITTY;
   var PATH_GAME;
   var PATH_ITEMS;
   var PATH_MISC;
   var PATH_STORE;
   var PATH_TRUNK;
   var PATH_ZONE;
   var _DataMng;
   var access_array;
   var activeNodes_array;
   var activeObjs_array;
   var addCoin_sfx;
   var addItem_sfx;
   var bittyStartNode;
   var bitty_mc;
   var bots_array;
   var btmObjectsCnt;
   var click_sfx;
   var dirtReject_sfx;
   var grid_mc;
   var halfHeight;
   var halfWidth;
   var isActive;
   var isVisible;
   var layoutHeight;
   var layoutWidth;
   var loading_array;
   var message_cl;
   var oParams;
   var objDataSet;
   var objects_array;
   var popupMng_mc;
   var popup_sfx;
   var root;
   var sId;
   var screen;
   var screenHeight;
   var screenWidth;
   var soundsFX_array;
   var topObjectsCnt;
   var user_cls;
   var xmlAccess;
   var xmlData;
   var MUSIC_DEPTH = 50;
   var SOUNDS_DEPTH = 51;
   var GRID_DEPTH = 400;
   var LAYOUT_DEPTH = 350;
   var CAMERA_DEPTH = 360;
   var BITTY_DEPTH = 500;
   var OBJECT_DEPTH = 700;
   function CWalkScreen()
   {
      super();
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.screen = this._parent._parent;
      this.message_cl = this.root.MsgMng;
      this.user_cls = this.root.User;
      this.popupMng_mc = this.root.popupMng_mc;
      this._DataMng = this.root.DataMng;
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.PATH_ZONE = String(utils.storages.CStaticStorage.getData("PATH_ZONE",""));
      this.PATH_GAME = String(utils.storages.CStaticStorage.getData("PATH_GAME",""));
      this.PATH_MISC = String(utils.storages.CStaticStorage.getData("PATH_MISC",""));
      this.PATH_BITTY = String(utils.storages.CStaticStorage.getData("PATH_BITTY",""));
      this.PATH_STORE = String(utils.storages.CStaticStorage.getData("PATH_STORE",""));
      this.PATH_ITEMS = String(utils.storages.CStaticStorage.getData("PATH_ITEMS",""));
      this.PATH_TRUNK = String(utils.storages.CStaticStorage.getData("PATH_TRUNK",""));
      this.soundsFX_array = new Array();
      this.bots_array = new Array();
      this.bittyStartNode = new Object();
      this.activeObjs_array = new Array();
      this.objects_array = new Array();
      this.topObjectsCnt = 0;
      this.btmObjectsCnt = 0;
      this.loading_array = new Array();
      this.activeNodes_array = new Array();
      this.access_array = new Array();
      this.screenWidth = 800;
      this.screenHeight = 600;
      this.layoutWidth = 800;
      this.layoutHeight = 600;
      this.halfWidth = Math.floor(this.screenWidth * 0.5);
      this.halfHeight = Math.floor(this.screenHeight * 0.5);
      this.isActive = true;
      this.isVisible = true;
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
   }
   function setVisible(__flag)
   {
      this.isVisible = __flag;
   }
   function onEnterScreen(Void)
   {
      CLogger.trace("WalkScreen::onEnterScreen: " + this.sId);
      this.root.QuestMng.checkEvents("enter");
   }
   function onShowScreen(Void)
   {
   }
   function getData(Void)
   {
      return this.xmlData;
   }
   function getGrid(Void)
   {
      return this.grid_mc;
   }
   function createGrid(xData)
   {
      if(xData == null)
      {
         return undefined;
      }
      if(this.grid_mc != null)
      {
         this.grid_mc.removeMovieClip();
      }
      this.grid_mc = this.attachMovie("grid_mc","grid_mc",this.GRID_DEPTH,{xmlData:xData});
      return this.grid_mc;
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc","addItem_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.addItem_sfx.init("rec_item");
      this.addSFXSound(this.addItem_sfx);
      this.attachMovie("soundfx_mc","addCoin_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.addCoin_sfx.init("coin_ding");
      this.addSFXSound(this.addCoin_sfx);
      this.attachMovie("soundfx_mc","click_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.click_sfx.init("click");
      this.addSFXSound(this.click_sfx);
      this.attachMovie("soundfx_mc","popup_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.popup_sfx.init("pop_up");
      this.addSFXSound(this.popup_sfx);
      this.attachMovie("soundfx_mc","dirtReject_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.dirtReject_sfx.init("dirt_reject");
      this.addSFXSound(this.dirtReject_sfx);
   }
   function loadBittyByte(oFunkey)
   {
      CLogger.trace("WalkScreen::loadBittyByte: " + oFunkey);
      this.bitty_mc.removeMovieClip();
      this.attachMovie("bitty_mc","bitty_mc",this.BITTY_DEPTH,{data:oFunkey});
      this.setFamiliar(this.user_cls._Trunk._oFamiliar);
      this.setMood(this.user_cls._Trunk._oMood);
      return this.bitty_mc;
   }
   function updateBittyByte(oFunkey)
   {
      this.bitty_mc.setData(oFunkey);
   }
   function setFamiliar(oFamiliar)
   {
      this.bitty_mc.setFamiliar(oFamiliar);
   }
   function setMood(oMood)
   {
      this.bitty_mc.setMood(oMood);
   }
   function setBittyActions(__name, __arg)
   {
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:__name,arg:__arg});
   }
   function initWizard(xData)
   {
      CLogger.trace("WalkScreen::initWizard: " + xData);
      if(xData == null)
      {
         return null;
      }
      var _loc18_ = xData.attributes.id;
      var _loc17_ = this.getNextFreeDepth(this.BITTY_DEPTH + 1);
      var _loc15_ = this._DataMng.getFunkeyData(_loc18_);
      var _loc6_ = this.attachMovie("bot_mc","wizard_mc",_loc17_,{data:_loc15_});
      if(_loc6_ == null)
      {
         return null;
      }
      var _loc7_;
      var _loc11_ = xData.attributes.start;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc2_;
      if(_loc11_ != null && _loc11_ != "")
      {
         _loc3_ = _loc11_.split(",");
         while(_loc3_.length > 0)
         {
            _loc4_ = Math.floor(Math.random() * _loc3_.length);
            _loc5_ = _loc3_[_loc4_].split(":");
            _loc2_ = this.grid_mc.getNodeAt({x:_loc5_[0],y:_loc5_[1]});
            if(_loc2_ != null && !_loc2_.busy && _loc2_.path)
            {
               _loc7_ = _loc2_;
               break;
            }
            _loc3_.splice(_loc4_,1);
            if(_loc3_.length == 0)
            {
               return null;
            }
         }
      }
      else
      {
         _loc7_ = this.grid_mc.getRandomNode({x:this.grid_mc._x,y:this.grid_mc._y},{x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height});
      }
      this.grid_mc.moveToNode(_loc6_,_loc7_);
      _loc6_.dispatchNewNode();
      _loc6_.addHint(_loc15_.name);
      this.bots_array.push(_loc6_);
      var _loc12_ = xData.attributes.state;
      var _loc9_;
      var _loc13_;
      var _loc16_;
      var _loc14_;
      var _loc10_;
      if(_loc12_ == "walk")
      {
         _loc6_.isWalker = true;
         _loc9_ = xData.attributes.area;
         if(_loc9_ != null && _loc9_ != "")
         {
            _loc13_ = _loc9_.split(",");
            _loc16_ = _loc13_[0].split(":");
            _loc14_ = _loc13_[1].split(":");
            _loc6_._oWalkArea = {from:{x:Number(_loc16_[0]),y:Number(_loc16_[1])},to:{x:Number(_loc14_[0]),y:Number(_loc14_[1])}};
         }
      }
      else
      {
         _loc6_.isWalker = false;
         _loc10_ = _loc12_.split(":");
         if(_loc10_[0] == "idle" && _loc10_[1] != null)
         {
            _loc6_.idle_lables_array = new Array();
            _loc6_.idle_lables_array.push(_loc10_[1]);
         }
      }
      return _loc6_;
   }
   function addQuestBot(xData)
   {
      CLogger.trace("WalkScreen::addQuestBot: " + xData);
      if(xData == null)
      {
         return null;
      }
      var _loc21_ = xData.attributes.loc;
      var _loc18_ = xData.attributes.funkid;
      var _loc17_ = xData.attributes.botid;
      var _loc6_ = this[_loc17_];
      var _loc14_;
      var _loc7_;
      var _loc10_;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      var _loc2_;
      if(_loc6_ == null)
      {
         _loc14_ = this.getNextFreeDepth(this.BITTY_DEPTH + 1);
         if(_loc14_ == null)
         {
            return null;
         }
         _loc6_ = this.attachMovie("bot_mc",_loc17_,_loc14_,{data:this._DataMng.getFunkeyData(_loc18_)});
         if(_loc6_ == null)
         {
            return null;
         }
         _loc10_ = xData.attributes.start;
         if(_loc10_ != null && _loc10_ != "")
         {
            _loc3_ = _loc10_.split(",");
            while(_loc3_.length > 0)
            {
               _loc4_ = Math.floor(Math.random() * _loc3_.length);
               _loc5_ = _loc3_[_loc4_].split(":");
               _loc2_ = this.grid_mc.getNodeAt({x:_loc5_[0],y:_loc5_[1]});
               if(_loc2_ != null && !_loc2_.busy && _loc2_.path)
               {
                  _loc7_ = _loc2_;
                  break;
               }
               _loc3_.splice(_loc4_,1);
               if(_loc3_.length == 0)
               {
                  return null;
               }
            }
         }
         else
         {
            _loc7_ = this.grid_mc.getRandomNode({x:this.grid_mc._x,y:this.grid_mc._y},{x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height});
         }
         _loc6_.nCoins = 1;
         _loc6_.isVisible = false;
         this.grid_mc.moveToNode(_loc6_,_loc7_);
         _loc6_.dispatchNewNode();
         this.bots_array.push(_loc6_);
      }
      var _loc15_ = xData.attributes.state;
      var _loc9_;
      var _loc12_;
      var _loc16_;
      var _loc13_;
      var _loc11_;
      if(_loc15_ == "walk")
      {
         _loc6_.isWalker = true;
         _loc9_ = xData.attributes.area;
         if(_loc9_ != null && _loc9_ != "")
         {
            _loc12_ = _loc9_.split(",");
            _loc16_ = _loc12_[0].split(":");
            _loc13_ = _loc12_[1].split(":");
            _loc6_._oWalkArea = {from:{x:Number(_loc16_[0]),y:Number(_loc16_[1])},to:{x:Number(_loc13_[0]),y:Number(_loc13_[1])}};
         }
      }
      else
      {
         _loc6_.isWalker = false;
         _loc11_ = _loc15_.split(":");
         if(_loc11_[0] == "idle" && _loc11_[1] != null)
         {
            _loc6_.idle_lables_array = new Array();
            _loc6_.idle_lables_array.push(_loc11_[1]);
         }
      }
      _loc6_.isQuestBot = true;
      _loc6_.addQuestIcon();
      return _loc6_;
   }
   function removeQuestBot(xData)
   {
      CLogger.trace("WalkScreen::removeQuestBot: " + xData);
      if(xData == null)
      {
         return undefined;
      }
      var _loc2_ = xData.attributes.botid;
      var _loc4_;
      if(this[_loc2_] != null)
      {
         _loc4_ = this[_loc2_];
         this.removeBot(_loc4_);
      }
   }
   function removeBot(mcBot)
   {
      if(mcBot == null)
      {
         return undefined;
      }
      var _loc3_ = this.bots_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(mcBot == this.bots_array[_loc2_])
         {
            this.bots_array[_loc2_].destroy();
            this.bots_array[_loc2_].removeMovieClip();
            this.bots_array.splice(_loc2_,1);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addQuestItem(xData)
   {
      CLogger.trace("WalkScreen::addQuestItem: " + xData);
      if(xData == null)
      {
         return undefined;
      }
      var _loc11_ = xData.attributes.loc;
      if(_loc11_ == null || _loc11_ == "")
      {
         return undefined;
      }
      var _loc9_ = xData.attributes.id;
      if(this["questItem_" + _loc9_] != null)
      {
         return undefined;
      }
      var _loc14_ = _loc11_.split(":");
      var _loc0_;
      var _loc8_;
      var _loc12_;
      var _loc4_;
      var _loc5_;
      var _loc6_;
      var _loc3_;
      var _loc15_;
      var _loc7_;
      var _loc13_;
      if((_loc0_ = _loc14_[0]) !== "obj")
      {
         _loc12_ = xData.attributes.start;
         if(_loc12_ != null && _loc12_ != "")
         {
            _loc4_ = _loc12_.split(",");
            while(_loc4_.length > 0)
            {
               _loc5_ = Math.floor(Math.random() * _loc4_.length);
               _loc6_ = _loc4_[_loc5_].split(":");
               _loc3_ = this.grid_mc.getNodeAt({x:_loc6_[0],y:_loc6_[1]});
               if(_loc3_ != null && !_loc3_.busy && _loc3_.path)
               {
                  _loc8_ = _loc3_;
                  break;
               }
               _loc4_.splice(_loc5_,1);
               if(_loc4_.length == 0)
               {
                  return undefined;
               }
            }
         }
         else
         {
            _loc8_ = this.grid_mc.getRandomNode({x:this.grid_mc._x,y:this.grid_mc._y},{x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height});
         }
         this.btmObjectsCnt = this.btmObjectsCnt + 1;
         _loc15_ = this._DataMng.getItemData(_loc9_);
         _loc7_ = this.attachMovie("object_mc","questItem_" + _loc9_,this.grid_mc.START_DEPTH + this.btmObjectsCnt,{xmlData:_loc15_.xmlData});
         _loc7_.node = _loc8_;
         _loc7_.url = _loc15_.fill;
         _loc7_.PATH_ZONE = String(utils.storages.CStaticStorage.getData("PATH_ITEMS",""));
         var _temp_5 = _loc7_;
         _loc7_.height = _loc0_ = 20;
         _temp_5.width = _loc0_;
         _loc7_.init();
         _loc7_.kind = "questItem";
         _loc7_.type = "distraction";
         this.objects_array.push(_loc7_);
         this.activeObjs_array.push(_loc7_);
         this.grid_mc.clearObjectBusy(_loc7_);
         _global.setTimeout(_loc7_,"initHint",1000,_loc7_.name);
         _global.setTimeout(_loc7_,"initOnRelease",1000,this,this.clickOnObject);
      }
      else
      {
         _loc13_ = this.getActiveObjectByName(_loc14_[1]);
         if(_loc13_ != null)
         {
            _loc13_.container_mc.addQuestItem(_loc9_);
         }
      }
   }
   function getNextFreeDepth(nStartDepth)
   {
      if(nStartDepth == null)
      {
         return null;
      }
      var _loc2_ = 0;
      while(true)
      {
         if(this.getInstanceAtDepth(nStartDepth + _loc2_) == null)
         {
            return nStartDepth + _loc2_;
         }
         _loc2_ = _loc2_ + 1;
         if(_loc2_ > 100)
         {
            return null;
         }
      }
   }
   function runEvent(__ev)
   {
      if(__ev == null)
      {
         return undefined;
      }
      var _loc2_ = __ev.owner[__ev.method];
      _loc2_.apply(__ev.owner,__ev.arg);
   }
   function addEventForNode(__ev)
   {
      var _loc5_ = this.activeNodes_array.length;
      var _loc4_ = false;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(this.activeNodes_array[_loc2_].node.x == __ev.node.x && this.activeNodes_array[_loc2_].node.y == __ev.node.y)
         {
            if(this.activeNodes_array[_loc2_].method == __ev.method)
            {
               this.activeNodes_array[_loc2_] = __ev;
               _loc4_ = true;
               break;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      if(!_loc4_)
      {
         this.activeNodes_array.push(__ev);
      }
   }
   function addSFXSound(__snd)
   {
      this.soundsFX_array.push(__snd);
   }
   function setSoundFXVolume(__n)
   {
      var _loc3_ = this.soundsFX_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.soundsFX_array[_loc2_] != null)
         {
            this.soundsFX_array[_loc2_].setVolume(__n);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function activateBots(__flag)
   {
      var _loc4_ = this.bots_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this.bots_array[_loc2_].setActive(__flag);
         this.bots_array[_loc2_].isVisible = __flag;
         _loc2_ = _loc2_ + 1;
      }
   }
   function initActiveObjects(__doc)
   {
      var _loc3_ = this.activeObjs_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.activeObjs_array[_loc2_].container_mc.initIt();
         _loc2_ = _loc2_ + 1;
      }
   }
   function getActiveObject(__type, __kind)
   {
      var _loc3_ = this.activeObjs_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.activeObjs_array[_loc2_].type == __type && this.activeObjs_array[_loc2_].kind == __kind)
         {
            return this.activeObjs_array[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getActiveObjectByName(__name)
   {
      var _loc3_ = this.activeObjs_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.activeObjs_array[_loc2_].name == __name)
         {
            return this.activeObjs_array[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getActiveObjectByParams(__type, __kind, __kind_1)
   {
      var _loc7_ = new Array();
      var _loc8_ = this.activeObjs_array.length;
      var _loc4_ = 0;
      var _loc2_;
      while(_loc4_ < _loc8_)
      {
         _loc2_ = this.activeObjs_array[_loc4_];
         if(__type != null && __kind == null && __kind_1 == null)
         {
            if(_loc2_.type == __type)
            {
               _loc7_.push(_loc2_);
            }
         }
         else if(__type != null && __kind != null && __kind_1 == null)
         {
            if(_loc2_.type == __type && _loc2_.kind == __kind)
            {
               _loc7_.push(_loc2_);
            }
         }
         else if(__type != null && __kind != null && __kind_1 != null)
         {
            if(_loc2_.type == __type && _loc2_.kind == __kind && _loc2_.kind_1 == __kind_1)
            {
               _loc7_.push(_loc2_);
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      return _loc7_;
   }
   function clickOnObject(__object, __crd, __rotation, __color, __noactive)
   {
      if(__object == null)
      {
         return undefined;
      }
      if(!this.bitty_mc.isActive || !this.bitty_mc.isGuided)
      {
         return undefined;
      }
      var _loc2_;
      if(__crd == null)
      {
         _loc2_ = __object.node;
      }
      else
      {
         _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
         __object.targer_node = _loc2_;
      }
      if(this.grid_mc.isNodeFree(_loc2_))
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"activeObject",arg:[__object,__rotation,__color,__noactive]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.activeObject(__object,__rotation,__color,__noactive);
      }
   }
   function activeObject(__obj, __rotation, __color, __noactive, __setDLevel)
   {
      if(__obj == null || __noactive != null && __noactive)
      {
         if(__noactive)
         {
            this.bitty_mc.rotate(__rotation);
         }
         return undefined;
      }
      if(__obj.type == "game-room")
      {
         this.openGameRoom(__obj);
         return undefined;
      }
      if(__obj.type == "mart")
      {
         this.openMart(__obj);
         return undefined;
      }
      if(!__obj.checkAccess(this.bitty_mc.data.id))
      {
         this.portalClosed(__obj.sObjectName);
         return undefined;
      }
      var _loc4_;
      switch(__obj.type)
      {
         case "hall":
            this.root.screenMng_mc.openNewScreen("hall",{id:__obj.kind,zoneid:this.sId,jammer:null,familiar:null});
            this.removeHenchman();
            break;
         case "game":
            if(this.checkingDirtLevel() == false)
            {
               return undefined;
            }
            this.openGame(__obj.kind);
            break;
         case "station":
            _loc4_ = this._DataMng.getGameRoomData(String(__obj.kind)).xmlData;
            this.root.screenMng_mc.openStation(_loc4_,__obj.getAccess(),this.sId);
            this.removeHenchman();
            break;
         case "distraction":
            this.activeDistractionObjects(__obj,__rotation,__color);
            return undefined;
         case "portal":
            this.activePortalObjects(__obj);
            return undefined;
         case "cleaning":
            this.activeCleaningObjects(__obj,__rotation,__setDLevel);
            return undefined;
      }
      this.setBittyActions("rotateTo","stop");
   }
   function activeDistractionObjects(__obj, __rotation, __color)
   {
   }
   function activePortalObjects(__obj, __rotation, __color)
   {
   }
   function activeCleaningObjects(__obj, __rotation, __setDLevel)
   {
   }
   function removeHenchman(__h)
   {
   }
   function changeBalance(__n, __currency)
   {
      if(__n == null || __n == 0)
      {
         return undefined;
      }
      var _loc3_ = __currency != null ? __currency : "coins";
      this.user_cls.changeBalance(__n,_loc3_);
      if(__n > 0)
      {
         switch(_loc3_)
         {
            case "coins":
               this.addCoin_sfx.playSound(1);
               break;
            case "coconuts":
            default:
               return;
         }
      }
   }
   function awardItem(__sid)
   {
      var _loc2_ = this._DataMng.getItemData(__sid);
      if(_loc2_ != null)
      {
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("got_item",[_loc2_.name]));
         this.user_cls.addItem(__sid,1);
         this.addItem_sfx.playSound(1);
      }
   }
   function setAccess(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      this.xmlAccess = __data;
      this.access_array = new Array();
      var _loc4_ = this.xmlAccess.childNodes.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = this.xmlAccess.childNodes[_loc2_].attributes.id == null ? this.xmlAccess.childNodes[_loc2_].attributes.type : this.xmlAccess.childNodes[_loc2_].attributes.id;
         this.access_array.push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getAccess(Void)
   {
      return this.access_array;
   }
   function checkAccess(__id)
   {
      if(__id == null || __id == "")
      {
         return false;
      }
      var _loc3_ = this.access_array.length;
      if(this.access_array == null || _loc3_ == 0)
      {
         return true;
      }
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.access_array[_loc2_] == __id)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function onMouseRelease(nX, nY)
   {
      if(nX == null || nY == null)
      {
         return undefined;
      }
      var _loc3_;
      var _loc2_;
      if(this.bitty_mc.isGuided == true && this.bitty_mc.isActive == true)
      {
         _loc3_ = new Object({x:nX,y:nY});
         _loc2_ = this.grid_mc.getNodeAtCrd(_loc3_);
         if(_loc2_ != null && _loc2_.path)
         {
            this.bitty_mc.clearEvents();
            this.bitty_mc.walkToNode(_loc2_);
         }
      }
   }
   function jumpToNode(__n)
   {
      if(__n == null)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getCrdForNode(__n);
      this.globalToLocal(_loc2_);
      this.shiftScreen(_loc2_);
   }
   function shiftScreen(__n)
   {
      if(__n == null || Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         return undefined;
      }
      var _loc2_ = {x:Math.floor(__n.x),y:Math.floor(__n.y)};
      var _loc5_ = _loc2_.x >= this.halfWidth ? (this.layoutWidth - _loc2_.x >= this.halfWidth ? this.halfWidth - _loc2_.x : this.screenWidth - this.layoutWidth) : 0;
      var _loc4_ = _loc2_.y >= this.halfHeight ? (this.layoutHeight - _loc2_.y >= this.halfHeight ? this.halfHeight - _loc2_.y : this.screenHeight - this.layoutHeight) : 0;
      this._x = _loc5_;
      this._y = _loc4_;
   }
   function onCloseScreen(Void)
   {
   }
   function openZone(__param)
   {
      this.root.popupMng_mc.closePopupByName("menu");
      this.root.toolBar_mc.hideMap();
      this.root.toolBar_mc.hideBtomHUD();
      if(__param.from != null && __param.to != null && __param.from != "stand" && __param.to != "stand")
      {
         this.user_cls.addPortalStats(__param.from,__param.to);
      }
      _global.setTimeout(this.root.screenMng_mc,"openNewScreen",100,"zone",__param);
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function openMart(__obj)
   {
      if(this.checkingDirtLevel() == false)
      {
         return undefined;
      }
      if(this.oParams.jammer == null && !__obj.checkAccess(this.bitty_mc.data.id))
      {
         this.portalClosed(__obj.sObjectName);
         return undefined;
      }
      if(__obj.kind == "36" && !this.user_cls.hasGem(this.sId))
      {
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("mart_36_need_gem"));
      }
      else
      {
         this.root.screenMng_mc.openStore(__obj.kind,this._DataMng.getMartData(__obj.kind).xmlData,__obj.getAccess(),this.sId,true);
         this.removeHenchman();
      }
   }
   function openGameRoom(__obj)
   {
      CLogger.trace("WalkScreen::openGameRoom: " + __obj.kind);
      if(this.checkingDirtLevel() == false)
      {
         return undefined;
      }
      var _loc10_;
      var _loc7_;
      if(__obj.checkAccess(this.bitty_mc.data.id))
      {
         this.openingGameRoom({id:__obj.kind,room:__obj,jammer:null,familiar:null});
      }
      else if(this.user_cls._Trunk._oFamiliar != null && __obj.checkAccess(this.user_cls._Trunk._oFamiliar.funkID))
      {
         this.openingGameRoom({id:__obj.kind,room:__obj,jammer:null,familiar:this.user_cls._Trunk._oFamiliar.funkID});
      }
      else if(this.user_cls._Trunk.hasJammer())
      {
         _loc10_ = {owner:this,method:"activateJammer",args:[{id:__obj.kind,room:__obj,owner:this,method:"openingGameRoom"}]};
         _loc7_ = {owner:this,method:"portalClosed",args:[__obj.sObjectName]};
         this.popupMng_mc.openSmartPopup("jammer",{msg:__obj.sObjectName,okEvent:_loc10_,closeEvent:_loc7_});
      }
      else
      {
         this.portalClosed(__obj.sObjectName);
      }
   }
   function activateJammer(oParams)
   {
      var _loc4_ = this.user_cls._Trunk.activateJammer();
      var _loc3_;
      var _loc5_;
      if(_loc4_ != null)
      {
         this.bitty_mc.rotate("stop");
         _loc3_ = oParams.room.getRandomID();
         _loc5_ = this._DataMng.getFunkeyData(_loc3_);
         oParams.jammer = _loc3_;
         oParams.familiar = null;
         this.bitty_mc.addJammer(this.PATH_TRUNK + _loc4_.data.url,{funkeyURL:this.PATH_BITTY + _loc5_.url,owner:oParams.owner,method:oParams.method,args:[oParams]});
      }
   }
   function portalClosed(portalName)
   {
      CLogger.trace("WalkScreen::portalClosed: " + portalName);
      if(this.user_cls.findMilestone("2") == null)
      {
         this.popupMng_mc.openMilestonePopup("2");
      }
      else
      {
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("zn_access",[portalName,this.bitty_mc.data.name]));
      }
   }
   function openingGameRoom(oParams)
   {
      CLogger.trace("GameRoom::openingGameRoom: " + oParams.room.kind);
      if(oParams.room.kind_1 == "chat" && this.user_cls.findMilestone("34") == null)
      {
         this.popupMng_mc.openMilestonePopup("34",null,this,"openingGameRoom",oParams);
         return undefined;
      }
      var _loc3_ = oParams.id;
      var _loc4_ = this._DataMng.getGameRoomData(_loc3_).xmlData;
      oParams.gametype = oParams.room.kind_1;
      oParams.zoneid = this.sId;
      if(_loc3_ == "labs")
      {
         this.root.screenMng_mc.openLabs(_loc4_,oParams.room.getAccess(),this.sId);
      }
      else if(_loc3_ == "slide")
      {
         this.root.screenMng_mc.openSlideRoom(_loc4_,oParams.room.getAccess(),this.sId);
      }
      else if(_loc3_ == "library")
      {
         this.root.screenMng_mc.openNewScreen("library",oParams);
      }
      else if(_loc3_.substr(0,7) == "carmart")
      {
         this.root.screenMng_mc.openCarMart(_loc3_,_loc4_,oParams.room.getAccess(),this.sId);
      }
      else
      {
         this.root.screenMng_mc.openNewScreen("game_room",oParams);
      }
      this.removeHenchman();
      this.bitty_mc.removeJammer();
      this.setBittyActions("rotateTo","stop");
   }
   function openGame(gameID)
   {
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      if(this.checkingDirtLevel() == false)
      {
         return undefined;
      }
      var _loc2_ = this._DataMng.getGameData(gameID);
      var _loc10_;
      if(!_loc2_.checkAccess(this.bitty_mc.data.id))
      {
         this.portalClosed(this.message_cl.getMsgById("game_" + gameID));
      }
      else if(_loc2_.mp == "1")
      {
         if(this.root.ArkOne != null && this.root.ArkOne.getUser().guest == "0" && this.root.ArkOne.getUser().logged)
         {
            if(this.popupMng_mc.getPopupByType("mpgame") == null)
            {
               _loc10_ = this.popupMng_mc.openMPGamePopup(gameID,"0",null,"start");
               this.removeHenchman();
            }
         }
         else
         {
            this.webAccessDenied({room:_loc2_,jammer:null,familiar:null});
         }
      }
      else
      {
         this.root.screenMng_mc.openNewScreen("game",{id:gameID,zoneid:this.sId,mode:"0",jammer:null,familiar:null});
         this.removeHenchman();
      }
   }
   function webAccessDenied(oParams)
   {
      CLogger.trace("GameRoom::webAccessDenied: " + oParams.room);
      var _loc4_;
      var _loc3_;
      if(this.root.User.hasWebRegistration())
      {
         if(oParams.room.chat)
         {
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("web_login_needs"));
         }
         else
         {
            _loc4_ = this.popupMng_mc.openMPGamePopup(oParams.room.id,"0",null,"start",oParams);
         }
      }
      else
      {
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("web_reg_needs"));
         if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")))
         {
            _loc3_ = this.root.openWebRegPopup(true,this,"openGame",oParams.room.id);
            _loc3_.sGameRoomType = !oParams.room.chat ? "game" : "chat";
            _loc3_.sGameId = oParams.room.id;
            _loc3_.oParams = oParams;
         }
         else if(!oParams.room.chat)
         {
            _loc4_ = this.popupMng_mc.openMPGamePopup(oParams.room.id,"0",null,"start");
         }
      }
      this.bitty_mc.removeJammer();
   }
   function checkingDirtLevel(Void)
   {
      if(this.bitty_mc.data.special == "0" && this.bitty_mc.nDirtLevel > 4)
      {
         if(this.user_cls.findMilestone("19") == null)
         {
            this.popupMng_mc.openMilestonePopup("19");
         }
         else
         {
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dirt_access"));
            this.dirtReject_sfx.playSound(1);
         }
         return false;
      }
      return true;
   }
   function randRange(min, max)
   {
      return Math.floor(Math.random() * (max - min + 1)) + min;
   }
}
