class rooms.CStation extends CWalkScreen
{
   var BITTY_DEPTH;
   var MUSIC_DEPTH;
   var _DataMng;
   var _parent;
   var _xmouse;
   var _ymouse;
   var access_array;
   var activateBots;
   var active_mc;
   var addSFXSound;
   var attachMovie;
   var awardItem;
   var bittyStartNode;
   var bitty_mask_mc;
   var bitty_mc;
   var bots_array;
   var chatStatus;
   var createGrid;
   var env_sfx;
   var fpColor_num;
   var getNextHighestDepth;
   var grid_mc;
   var helpDesk_mc;
   var helpScreen_mc;
   var isActive;
   var isBittyClose;
   var isBittyOpen;
   var loadBittyByte;
   var loadCrib_mc;
   var loading_array;
   var localToGlobal;
   var menu_mc;
   var message_cl;
   var music_mc;
   var nBotsQnt;
   var nameCrib;
   var onEnterFrame;
   var onEnterScreen;
   var open_room;
   var popUp_cl;
   var popup_sfx;
   var root;
   var sCribOpenMode;
   var sId;
   var sType;
   var sZone;
   var screen;
   var screenHeight;
   var screenWidth;
   var setAccess;
   var soundfx1_mc;
   var soundfx0_mc;
   var toolBar_mc;
   var train_mc;
   var waypoint_mask_mc;
   var waypoint_mc;
   var xmlData;
   var VERSION = "4.0.01";
   var HELP_DEPTH = 100000;
   var MENU_DEPTH = 100100;
   var LOAD_DEPTH = 100200;
   var MASK_DEPTH = 10000;
   var door_node = {x:20,y:13};
   var stop_node = {x:21,y:14};
   var start_node = {x:20,y:9};
   function CStation()
   {
      super();
      this.sType = "station";
      this.nBotsQnt = 0;
      this.sCribOpenMode = "";
      this.toolBar_mc = this.root.toolBar_mc;
      this.popUp_cl = this.root.popupMng_mc;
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
      if(__access == null)
      {
         __access = this.root.DataMng.getZoneData(this.sZone)._xAccess;
      }
      this.setAccess(__access);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"grid",true);
      this.createGrid(_loc5_);
      if(this.helpDesk_mc == null)
      {
         this.helpDesk_mc = this.attachMovie("helpDesk_mc","helpDesk_mc",this.BITTY_DEPTH + 100);
         this.helpDesk_mc._btn.addHint(this.message_cl.getMsgById("station_hd_over"));
      }
      var _loc7_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
      this._parent.door_btn.addHint(_loc7_);
      var _loc8_ = this.grid_mc.getNodeAtCrd({x:350,y:490});
      this.grid_mc.moveToNode(this.helpDesk_mc,_loc8_);
      if(this.train_mc == null)
      {
         this.train_mc = this.attachMovie("train_mc","train_mc",this.BITTY_DEPTH + 101);
         this.train_mc.hintMsg = this.root.MsgMng.getMsgById("station_tr");
      }
      this.loadBittyByte(this.root.User.getBittyByte());
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc3_.attributes.x),y:parseInt(_loc3_.attributes.y)};
      this.grid_mc.startTracePaths(new Array(this.bittyStartNode));
      var _loc2_;
      var _loc9_;
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         _loc2_ = this._DataMng.getMusicData(this.sType);
         if(_loc2_ != null)
         {
            this.music_mc.init(_loc2_.url);
         }
         if(this.root.User.getMusicVolume() == 0)
         {
            this.env_sfx.playSound(1000);
         }
         this.initSounds();
         _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bots",true);
         this.nBotsQnt = parseInt(_loc9_.attributes.qnt);
      }
      this.onEnterFrame = this.checkLoading;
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
         this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
         _global.setTimeout(this,"initMask",500);
         this.initBots(this.nBotsQnt);
         this.onEnterScreen();
         _global.setTimeout(this._parent,"initialized",1000);
         delete this.onEnterFrame;
      }
   }
   function onShowScreen(Void)
   {
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("station")]);
      if(_loc2_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc2_);
      }
   }
   function initSounds(Void)
   {
      super.initSounds();
      var _loc3_ = 0;
      var _loc4_;
      while(_loc3_ < 2)
      {
         _loc4_ = this.attachMovie("soundfx_mc","soundfx" + _loc3_ + "_mc",this.getNextHighestDepth());
         _loc4_.init("station" + _loc3_);
         _loc3_ = _loc3_ + 1;
      }
   }
   function initMask(Void)
   {
      if(this.bitty_mask_mc != null)
      {
         return undefined;
      }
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
      if(__crd == null)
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
      if(__crd == null)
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
      if(this.menu_mc == null)
      {
         this.attachMovie("menu_mc","menu_mc",this.MENU_DEPTH);
         this.popup_sfx.playSound(1);
         this.root.toolBar_mc.showMessage(this.root.MsgMng.getMsgById("station_tr_door"));
         this.chatStatus = this.root.toolBar_mc.chatMng_mc.getStatus();
         this.root.toolBar_mc.chatMng_mc.setStatus(1);
      }
   }
   function closeMenu(Void)
   {
      if(this.menu_mc != null)
      {
         this.menu_mc.removeMovieClip();
      }
      this.isBittyClose = true;
      this.soundfx0_mc.playSound(1);
      this.train_mc.trainmovie_mc.gotoAndPlay("close");
      this.root.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
   }
   function openHelpScreen(Void)
   {
      this.bitty_mc.addAction({name:"rotateTo",arg:"up"});
      if(this.helpScreen_mc == null)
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
      if(this.helpScreen_mc != null)
      {
         this.helpScreen_mc.mes_txt.text = "";
         this.helpScreen_mc.removeMovieClip();
      }
      this._parent.door_btn._visible = true;
      this.toolBar_mc.showMessage("");
   }
   function initBots(__n)
   {
      CLogger.trace("Station::initBots:" + __n);
      if(__n == null || __n == 0)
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
         CLogger.trace("Bot:" + _loc7_.url);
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
      var _loc4_ = this.access_array.slice();
      var _loc5_ = _loc4_.length;
      var _loc3_;
      var _loc2_;
      while(_loc5_ > 0)
      {
         _loc3_ = Math.floor(Math.random() * _loc5_);
         _loc2_ = this._DataMng.getFunkeyData(_loc4_[_loc3_]);
         if(!_loc2_.mega && Number(_loc2_.series) != 2.5 && _loc2_.special == "0")
         {
            return _loc2_;
         }
         _loc4_.splice(_loc3_,1);
         _loc5_ = _loc4_.length;
      }
      return null;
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
      this.fpColor_num = this.bitty_mc.getFootPrintsColor();
      this.bitty_mc.setFootPrintsColor(null);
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
      this._parent.door_btn.enabled = false;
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
         _global.setTimeout(this.root.screenMng_mc,"openNewScreen",500,"crib");
      }
      else
      {
         this.setActive(false);
         this.root.screenMng_mc.openNewScreen("crib_v");
      }
   }
   function trainGets(Void)
   {
      this.train_mc.gotoAndPlay(2);
      this.soundfx1_mc.playSound(1);
      this.hideBtn();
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
      this.bitty_mc.setFootPrintsColor(this.fpColor_num);
      this.train_mc.trainmovie_mc.gotoAndPlay("close");
      this.soundfx0_mc.playSound(1);
      this.setTrainActive(false);
      this.toolBar_mc.setVisibleBtnAll(true);
      this._parent.door_btn.enabled = true;
      this.root.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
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
         this.popup_sfx.playSound(1);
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
      if(__name == null || __name == "")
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
         _global.setTimeout(this,"hideBtn",100);
      }
      this.setOpenRoom();
   }
   function hideBtn(Void)
   {
      this.toolBar_mc.gotoAndStop(1);
      this.toolBar_mc.setVisibleBtnAll(false);
      this._parent.door_btn.enabled = false;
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
