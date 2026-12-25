class CStation extends MovieClip
{
   var PATH_STATION;
   var active_mc;
   var bittyStartNode;
   var bitty_mask_mc;
   var bitty_mc;
   var env_sfx;
   var grid_mc;
   var helpDesk_mc;
   var helpScreen_mc;
   var isActive;
   var isBittyClose;
   var isBittyOpen;
   var layout_mc;
   var loadCrib_mc;
   var menu_mc;
   var message_cl;
   var music_mc;
   var nameCrib;
   var objDataSet;
   var onEnterFrame;
   var open_room;
   var popUp_cl;
   var popupSfx_mc;
   var root;
   var sId;
   var sZone;
   var screen;
   var soundfx1_mc;
   var soundfx0_mc;
   var toolBar_mc;
   var train_mc;
   var waypoint_mask_mc;
   var waypoint_mc;
   var xmlAccess;
   var xmlData;
   var sType = "station";
   var access_array = new Array();
   var screenWidth = 800;
   var screenHeight = 600;
   var MUSIC_DEPTH = 100;
   var LAYOUT_DEPTH = 150;
   var GRID_DEPTH = 200;
   var nBotsQnt = 0;
   var bots_array = new Array();
   var BITTY_DEPTH = 500;
   var HELP_DEPTH = 100000;
   var MENU_DEPTH = 100100;
   var LOAD_DEPTH = 100200;
   var MASK_DEPTH = 10000;
   var sCribOpenMode = "";
   var door_node = {x:20,y:13};
   var stop_node = {x:21,y:14};
   var start_node = {x:20,y:9};
   var soundsFX_array = new Array();
   function CStation()
   {
      super();
      this.screen = this._parent._parent;
      this.root = this.screen._parent._parent;
      this.toolBar_mc = this.root.toolBar_mc;
      this.message_cl = this.root.MsgMng;
      this.popUp_cl = this.root.popupMng_mc;
      if(utils.storages.CStaticStorage == undefined)
      {
         this.PATH_STATION = "";
      }
      else
      {
         this.PATH_STATION = String(utils.storages.CStaticStorage.getData("PATH_STATION",""));
      }
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
      this.attachMovie("soundfx_mc","env_sfx",this.MUSIC_DEPTH + 1);
      this.env_sfx.init("env_station");
      this.addSFXSound(this.env_sfx);
   }
   function setActive(__flag)
   {
      CLogger.trace("CStation::setActive:" + __flag);
      this.isActive = __flag;
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.bitty_mc.setActive(this.isActive);
      this.bitty_mc.isVisible = this.isActive;
      this.activateBots(this.isActive);
      if(this.isActive == true)
      {
         if(this.root.User.getMusicVolume() == 0)
         {
            this.env_sfx.playSound(1000);
         }
         else
         {
            this.music_mc.startMusic();
         }
      }
      else
      {
         this.env_sfx.stopSound();
         this.music_mc.setVolume(0);
      }
   }
   function setData(__data, __access)
   {
      this.xmlData = __data;
      this.sId = this._parent.sId;
      this.sZone = this._parent.sZone;
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.setAccess(__access);
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"grid",true);
      this.createGrid(_loc5_);
      if(this.helpDesk_mc == undefined)
      {
         this.helpDesk_mc = this.attachMovie("helpDesk_mc","helpDesk_mc",this.BITTY_DEPTH + 100);
         this.helpDesk_mc._btn.addHint(this.message_cl.getMsgById("station_hd_over"));
      }
      var _loc6_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
      this._parent.door_btn.addHint(_loc6_);
      var _loc7_ = this.grid_mc.getNodeAtCrd({x:350,y:490});
      this.grid_mc.moveToNode(this.helpDesk_mc,_loc7_);
      if(this.train_mc == undefined)
      {
         this.train_mc = this.attachMovie("train_mc","train_mc",this.BITTY_DEPTH + 101);
         this.train_mc.hintMsg = this.root.MsgMng.getMsgById("station_tr");
      }
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"bitty-start",true);
      this.loadBittyByte(this.root.User.getBittyByte());
      this.bittyStartNode = {x:parseInt(_loc4_.attributes.x),y:parseInt(_loc4_.attributes.y)};
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bots",true);
      this.nBotsQnt = parseInt(_loc8_.attributes.qnt);
      var _loc3_;
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         _loc3_ = this.objDataSet.getMusicData(this.sType);
         if(_loc3_ != undefined)
         {
            this.music_mc.init(_loc3_.url);
         }
         if(this.root.User.getMusicVolume() == 0)
         {
            this.env_sfx.playSound(1000);
         }
         this.initBots(this.nBotsQnt);
      }
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode,Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")));
      this.initSounds();
      this._parent.initialized();
   }
   function onStationShow(Void)
   {
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("station")]);
      if(_loc2_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc2_);
      }
   }
   function initSounds(Void)
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < 2)
      {
         _loc3_ = this.attachMovie("soundfx_mc","soundfx" + _loc2_ + "_mc",this.getNextHighestDepth());
         _loc3_.init("station" + _loc2_);
         _loc2_ = _loc2_ + 1;
      }
      this.attachMovie("soundfx_mc","popupSfx_mc",this.getNextHighestDepth());
      this.popupSfx_mc.init("pop_up");
   }
   function getData(Void)
   {
      return this.xmlData;
   }
   function getGrid(Void)
   {
      return this.grid_mc;
   }
   function loadBittyByte(__bb)
   {
      if(this.bitty_mc == undefined)
      {
         this.attachMovie("bitty_mc","bitty_mc",this.BITTY_DEPTH,{data:__bb});
      }
      else
      {
         this.bitty_mc.setData(__bb);
      }
      _global.setTimeout(this,"initMask",500);
   }
   function initMask(Void)
   {
      if(this.bitty_mask_mc == null)
      {
         this.bitty_mask_mc = this.attachMovie("mask_mc","bitty_mask_mc",this.MASK_DEPTH);
         this.waypoint_mask_mc = this.attachMovie("mask1_mc","waypoint_mask_mc",this.MASK_DEPTH + 10);
         this.onEnterFrame = function()
         {
            if(this.waypoint_mc.getBytesLoaded() >= this.waypoint_mc.getBytesTotal() && this.waypoint_mc._width > 0)
            {
               this.waypoint_mc.setMask(this.waypoint_mask_mc);
               delete this.onEnterFrame;
            }
         };
         this.bitty_mc.setMask(this.bitty_mask_mc);
      }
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
      if(this.layout_mc.container_mc == undefined)
      {
         this.layout_mc.createEmptyMovieClip("container_mc",1);
      }
      else
      {
         this.layout_mc.container_mc.unloadMovie();
      }
      this.layout_mc.container_mc.loadMovie(__url);
   }
   function createGrid(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      this.grid_mc.removeMovieClip();
      this.attachMovie("grid_mc","grid_mc",this.GRID_DEPTH,{xmlData:__data,blnDrow:false});
      this.grid_mc._btn.useHandCursor = false;
      this.setPressGridFuntion();
      return this.grid_mc;
   }
   function setPressGridFuntion(Void)
   {
      this.grid_mc._btn.onRelease = function()
      {
         var _loc2_ = {x:this._xmouse,y:this._ymouse};
         this.localToGlobal(_loc2_);
         var _loc3_ = this._parent.getNodeAtCrd(_loc2_);
         if(this._parent.isNodeFree(_loc3_) == true)
         {
            this._parent._parent.bitty_mc.walkToNode(_loc3_);
            this._parent._parent.setNodeBusy();
         }
      };
   }
   function clickOnDoor(__crd)
   {
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"leaveStation",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.leaveStation();
      }
   }
   function clickOnTrain(__crd)
   {
      if(__crd == undefined)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openMenu",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openMenu();
      }
   }
   function clickOnHelp(__crd)
   {
      if(__crd == undefined)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openHelpScreen",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openHelpScreen();
      }
   }
   function leaveStation(Void)
   {
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function openMenu(Void)
   {
      if(this.menu_mc == undefined)
      {
         this.attachMovie("menu_mc","menu_mc",this.MENU_DEPTH);
         this.popupSfx_mc.playSound(1);
         this.root.toolBar_mc.showMessage(this.root.MsgMng.getMsgById("station_tr_door"));
      }
   }
   function closeMenu(Void)
   {
      if(this.menu_mc != undefined)
      {
         this.menu_mc.removeMovieClip();
      }
      this.isBittyClose = true;
      this.soundfx0_mc.playSound(1);
      this.train_mc.trainmovie_mc.gotoAndPlay("close");
   }
   function openHelpScreen(Void)
   {
      this.bitty_mc.addAction({name:"rotateTo",arg:"up"});
      if(this.helpScreen_mc == undefined)
      {
         this.attachMovie("helpScreen_mc","helpScreen_mc",this.HELP_DEPTH);
         this.helpScreen_mc._x = this.screenWidth / 2;
         this.helpScreen_mc._y = this.screenHeight / 2;
      }
      this.playOpen();
      this._parent.door_btn._visible = false;
   }
   function closeHelpScreen(Void)
   {
      this.playClick();
      if(this.helpScreen_mc != undefined)
      {
         this.helpScreen_mc.mes_txt.text = "";
         this.helpScreen_mc.removeMovieClip();
      }
      this._parent.door_btn._visible = true;
      this.toolBar_mc.showMessage("");
   }
   function setAccess(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      this.xmlAccess = __data;
      this.access_array = new Array();
      var _loc4_ = __data.childNodes.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this.access_array.push(__data.childNodes[_loc2_].attributes.type);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getAccess(Void)
   {
      return this.xmlAccess;
   }
   function runEvent(__ev)
   {
      if(__ev == undefined)
      {
         return undefined;
      }
      var _loc2_ = __ev.owner[__ev.method];
      _loc2_.apply(__ev.owner,__ev.arg);
   }
   function initBots(__n)
   {
      if(__n == undefined || __n == 0)
      {
         return undefined;
      }
      var _loc8_ = {x:this.grid_mc._x,y:this.grid_mc._y};
      var _loc9_ = {x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height};
      var _loc6_ = 0;
      var _loc7_;
      var _loc3_;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      while(_loc6_ < __n)
      {
         _loc7_ = this.getRandomBot();
         _loc3_ = this.attachMovie("bot_mc","bot" + _loc6_ + "_mc",this.BITTY_DEPTH + _loc6_ + 1,{data:_loc7_});
         _loc4_ = 0;
         while(true)
         {
            _loc2_ = this.grid_mc.getRandomNode(_loc8_,_loc9_);
            if(!(_loc2_ == null || this.bittyStartNode.x == _loc2_.x && this.bittyStartNode.y == _loc2_.y))
            {
               _loc5_ = this.grid_mc.pathFinder.getPath(_loc2_,this.bittyStartNode);
               _loc4_ = _loc4_ + 1;
               if(_loc5_.length > 0)
               {
                  this.grid_mc.moveToNode(_loc3_,_loc2_);
                  _loc3_.walking();
                  _loc3_.walk_snf.removeMovieClip();
                  this.bots_array.push(_loc3_);
                  break;
               }
               if(_loc4_ > 30)
               {
                  break;
               }
            }
         }
         _loc6_ = _loc6_ + 1;
      }
   }
   function getRandomBot(Void)
   {
      var _loc4_ = this.access_array.length;
      var _loc3_;
      var _loc2_;
      if(_loc4_ <= 1)
      {
         _loc3_ = this.objDataSet.getBittyData(this.access_array[_loc4_ - 1]);
      }
      else
      {
         while(true)
         {
            _loc2_ = Math.floor(Math.random() * _loc4_);
            _loc3_ = this.objDataSet.getBittyData(this.access_array[_loc2_]);
            if(_loc3_.mega == false)
            {
               break;
            }
         }
      }
      return _loc3_;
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
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
   function onTrainDoorClick(Void)
   {
      var _loc2_ = this.getNode(this.stop_node);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"bittyOpenDoor",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.bittyOpenDoor();
      }
   }
   function bittyOpenDoor(Void)
   {
      this.isBittyOpen = true;
      this.bitty_mc.addAction({name:"rotateTo",arg:"right_up"});
      this.train_mc.trainmovie_mc.gotoAndPlay("open");
      this.soundfx0_mc.playSound(1);
   }
   function onTrainDoorOpen(Void)
   {
      if(this.isBittyOpen)
      {
         _global.setTimeout(this,"openMenu",100);
      }
      else
      {
         this.setTrainActive(true);
         this.getNode(this.door_node).busy = false;
         this.getNode(this.stop_node).busy = false;
         this.bitty_mc.addEvent({node:this.stop_node,owner:this,method:"setNodeBusy",arg:[]});
         this.bitty_mc.walkToNode(this.getNode(this.stop_node));
         this.bitty_mc.addEvent({node:this.stop_node,owner:this,method:"bittyExitTrain",arg:[]});
      }
      this.isBittyOpen = false;
   }
   function onTrainDoorClose(Void)
   {
      if(!this.isBittyClose)
      {
         this.train_mc.play();
         this.soundfx1_mc.playSound(1);
      }
      this.isBittyClose = true;
   }
   function trainSends(Void)
   {
      this.isBittyClose = false;
      this.loadCrib_mc.removeMovieClip();
      this.loadCrib_mc = null;
      this.menu_mc.removeMovieClip();
      this.setTrainActive(true);
      this.getNode(this.door_node).busy = false;
      this.bitty_mc.addEvent({node:{x:this.door_node.x,y:this.door_node.y - 1},owner:this,method:"setNodeBusy",arg:[]});
      this.bitty_mc.walkToNode(this.getNode(this.start_node));
      this.bitty_mc.addEvent({node:this.start_node,owner:this,method:"bittyInTrain",arg:[]});
      this.toolBar_mc.setVisibleBtnAll(false);
      this.toolBar_mc.hideMap();
      this.toolBar_mc.gotoAndStop(1);
      this.toolBar_mc.setVisibleBtn(false);
   }
   function onTrainIn(Void)
   {
      if(this.isBittyClose)
      {
         this.train_mc.trainmovie_mc.gotoAndPlay("open");
         this.soundfx0_mc.playSound(1);
      }
   }
   function onTrainOut(Void)
   {
      if(this.open_room == "crib")
      {
         _global.setTimeout(this.root.screenMng_mc,"openCrib",500);
      }
      else
      {
         this.setActive(false);
         this.root.screenMng_mc.openCribViewer();
      }
   }
   function trainGets(Void)
   {
      this.train_mc.gotoAndPlay(2);
      this.soundfx1_mc.playSound(1);
   }
   function bittyInTrain(Void)
   {
      this.setNodeBusy();
      this.grid_mc.setNodeBusy(this.stop_node);
      this.train_mc.trainmovie_mc.gotoAndPlay("close");
      this.soundfx0_mc.playSound(1);
   }
   function bittyExitTrain(Void)
   {
      this.setNodeBusy();
      this.train_mc.trainmovie_mc.gotoAndPlay("close");
      this.soundfx0_mc.playSound(1);
      this.setTrainActive(false);
      this.toolBar_mc.setVisibleBtnAll(true);
   }
   function setNodeBusy(Void)
   {
      this.grid_mc.setNodeBusy(this.door_node);
   }
   function getNode(__node)
   {
      return grid.CNode(this.grid_mc.getNodeAt(__node));
   }
   function clickMenu(__type)
   {
      if(__type == "crib")
      {
         this.openCrib();
      }
      else
      {
         this.openLoadCrib(__type);
      }
   }
   function openCrib(Void)
   {
      this.trainSends();
      this.open_room = "crib";
   }
   function correctOpenCrib(Void)
   {
      this.trainSends();
      this.open_room = "frends";
   }
   function errorOpenCrib(Void)
   {
      this.closeLoadCrib();
   }
   function openLoadCrib(__mode)
   {
      this.sCribOpenMode = __mode;
      var _loc2_;
      if(this.sCribOpenMode == "friends")
      {
         _loc2_ = "input";
         this.popupSfx_mc.playSound(1);
      }
      else
      {
         if(this.sCribOpenMode != "random")
         {
            return undefined;
         }
         _loc2_ = "wait";
         this.getRandomCrib();
      }
      if(this.loadCrib_mc == null || this.loadCrib_mc == "")
      {
         this.loadCrib_mc = this.attachMovie("loadCrib_mc","loadCrib_mc",this.LOAD_DEPTH,{sLabel:_loc2_});
         this.loadCrib_mc._x = this.screenWidth / 2;
         this.loadCrib_mc._y = this.screenHeight / 2;
      }
      else
      {
         this.loadCrib_mc.gotoAndStop(_loc2_);
      }
   }
   function closeLoadCrib(__label)
   {
      this.loadCrib_mc.removeMovieClip();
      this.loadCrib_mc = null;
   }
   function getRandomCrib(Void)
   {
      this.nameCrib = "";
      this.root.Comm.sendLoadCrib("");
   }
   function getFriendsCrib(__name)
   {
      if(__name == undefined || __name == "")
      {
         this.root.popupMng_mc.openPopup("small",this.message_cl.getMsgById("station_m_name"),5);
         return undefined;
      }
      this.nameCrib = __name;
      this.root.Comm.sendLoadCrib(this.nameCrib);
   }
   function setTrainActive(__bln)
   {
      this.active_mc.removeMovieClip();
      if(__bln)
      {
         this.active_mc = this.attachMovie("active_mc","active_mc",this.HELP_DEPTH - 100);
      }
   }
   function bittyLeaveCrib(Void)
   {
      if(this.open_room != "" && this.open_room != null)
      {
         _global.setTimeout(this,"trainGets",1000);
         this.toolBar_mc.gotoAndStop(1);
         this.toolBar_mc.setVisibleBtnAll(false);
      }
      this.setOpenRoom();
   }
   function setOpenRoom(__str)
   {
      this.open_room = __str;
   }
   function hdRollOwer(Void)
   {
   }
   function playClick(Void)
   {
      this.popUp_cl.playClickSFX();
   }
   function playOpen(Void)
   {
      this.popUp_cl.playPopUpSFX();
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
}
