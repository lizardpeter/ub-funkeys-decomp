class zone.CHall extends CWalkScreen
{
   var BITTY_DEPTH;
   var CAMERA_DEPTH;
   var LAYOUT_DEPTH;
   var OBJECT_DEPTH;
   var PATH_ZONE;
   var _DataMng;
   var _parent;
   var access_array;
   var activateBots;
   var activeNodes_array;
   var activeObjs_array;
   var addSFXSound;
   var attachMovie;
   var awardItem;
   var bittyStartNode;
   var bitty_mc;
   var bots_array;
   var createEmptyMovieClip;
   var createGrid;
   var env_sfx;
   var getNextHighestDepth;
   var globalToLocal;
   var grid_mc;
   var halfHeight;
   var halfWidth;
   var initActiveObjects;
   var initWizard;
   var isActive;
   var isVisible;
   var jumpToNode;
   var layoutHeight;
   var layoutWidth;
   var layout_mc;
   var loadBittyByte;
   var loading_array;
   var message_cl;
   var music_mc;
   var objHint_arr;
   var objLoadedNum;
   var objects_array;
   var onEnterFrame;
   var onEnterScreen;
   var popupMng_mc;
   var root;
   var runEvent;
   var sId;
   var sType;
   var sZone;
   var screen;
   var setBittyActions;
   var visibleAreaHeight;
   var visibleAreaWidth;
   var visibleArea_mc;
   var xmlData;
   var VERSION = "4.0.01";
   function CHall()
   {
      super();
      this.sType = "hall";
      this.visibleAreaWidth = 900;
      this.visibleAreaHeight = 650;
      this.objLoadedNum = 0;
   }
   function initSounds(Void)
   {
      super.initSounds();
      this.attachMovie("soundfx_mc","env_sfx",this.getNextHighestDepth());
      this.env_sfx.init("env_" + this.sId);
      this.addSFXSound(this.env_sfx);
   }
   function init(Void)
   {
      this._parent.transition_sfx.stopSound();
      this.createVisibleArea();
      var _loc3_ = this._DataMng.getMusicData(this.sId);
      if(_loc3_ != null)
      {
         this.music_mc.init(_loc3_.url);
      }
      this.initSounds();
      if(this.root.User.getMusicVolume() == 0)
      {
         this.env_sfx.playSound(1000);
      }
      this.initBots();
      this.initWizard(utils.xml.CXMLUtils.findChildByName(this.xmlData,"wizard",true));
      this.initActiveObjects();
      this.jumpToNode(this.bittyStartNode);
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
      this.dispatchPlayersNode(this.bitty_mc);
      if(this.sId == "rib")
      {
         this.bitty_mc.hide();
      }
      this.onEnterScreen();
      _global.setTimeout(this._parent,"initialized",1000);
   }
   function initHint(__obj, __type, __kind)
   {
      var _loc2_;
      switch(__type)
      {
         case "game-room":
            _loc2_ = this.message_cl.getMsgById("gr_" + __kind);
            break;
         case "distraction":
            switch(__kind)
            {
               case "escalator":
                  _loc2_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
                  break;
               case "elevator":
                  __obj.container_mc.doorTop_btn.addHint(this.message_cl.getMsgById("rib_elevator"));
                  __obj.container_mc.doorBot_btn.addHint(this.message_cl.getMsgById("rib_elevator"));
            }
      }
      if(_loc2_ != null)
      {
         __obj.sObjectName = _loc2_;
         __obj.container_mc.door_btn.addHint(_loc2_);
         __obj.container_mc._btn.addHint(_loc2_);
      }
   }
   function initBots(Void)
   {
      var _loc22_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bots",true);
      var _loc19_ = utils.xml.CXMLUtils.findChildrenByName(_loc22_,"bot",true);
      var _loc21_ = _loc19_.length;
      if(_loc21_ == 0)
      {
         return undefined;
      }
      var _loc2_ = new Array({r:"0",s:"*",p:80},{r:"1",s:"*",p:16},{r:"2",s:"*",p:4});
      var _loc18_ = _loc2_.length;
      var _loc20_ = this.access_array.length;
      var _loc3_ = 0;
      var _loc12_;
      var _loc9_;
      var _loc5_;
      while(_loc3_ < _loc18_)
      {
         _loc2_[_loc3_].cnt = 0;
         _loc2_[_loc3_].num = Math.round(_loc21_ * _loc2_[_loc3_].p / 100);
         _loc12_ = this.access_array.slice();
         _loc2_[_loc3_]._arr = new Array();
         _loc2_[_loc3_].t_arr = new Array();
         _loc9_ = 0;
         while(_loc9_ < _loc20_)
         {
            _loc5_ = this._DataMng.getFunkeyData(_loc12_[_loc9_]);
            if(!_loc5_.mega && _loc5_.special == "0" && _loc2_[_loc3_].r == _loc5_.rarity)
            {
               if(_loc2_[_loc3_].s == "*" && _loc5_.series != "2.5" || _loc2_[_loc3_].s != "*" && _loc2_[_loc3_].s == _loc5_.series)
               {
                  _loc2_[_loc3_]._arr.push({id:_loc12_[_loc9_],cnt:0});
               }
            }
            _loc9_ = _loc9_ + 1;
         }
         _loc2_[_loc3_].max = Math.ceil(_loc2_[_loc3_].num / _loc2_[_loc3_]._arr.length);
         _loc3_ = _loc3_ + 1;
      }
      _loc9_ = 0;
      var _loc10_;
      var _loc17_;
      var _loc14_;
      var _loc13_;
      var _loc6_;
      var _loc11_;
      var _loc8_;
      var _loc7_;
      var _loc4_;
      while(_loc9_ < _loc21_)
      {
         _loc10_ = utils.xml.CXMLUtils.getAttributeAsString(_loc19_[_loc9_],"id","");
         _loc17_ = utils.xml.CXMLUtils.getAttributeAsBoolean(_loc19_[_loc9_],"walk",true);
         _loc14_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc19_[_loc9_],"nx",null);
         _loc13_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc19_[_loc9_],"ny",null);
         _loc6_ = false;
         if(_loc10_ != null && _loc10_ != "")
         {
            _loc3_ = 0;
            while(_loc3_ < _loc18_)
            {
               _loc11_ = _loc2_[_loc3_]._arr.length;
               _loc8_ = 0;
               while(_loc8_ < _loc11_)
               {
                  if(_loc2_[_loc3_]._arr[_loc8_].id == _loc10_)
                  {
                     _loc2_[_loc3_].cnt++;
                     _loc2_[_loc3_]._arr[_loc8_].cnt++;
                     _loc6_ = true;
                     break;
                  }
                  _loc8_ = _loc8_ + 1;
               }
               if(_loc6_)
               {
                  break;
               }
               _loc3_ = _loc3_ + 1;
            }
            this.initBot(_loc9_,this._DataMng.getFunkeyData(_loc10_),_loc17_,{x:_loc14_,y:_loc13_});
            if(!_loc6_)
            {
               _loc2_[0].cnt++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < _loc18_)
            {
               if(_loc2_[_loc3_].num > _loc2_[_loc3_].cnt && _loc2_[_loc3_]._arr.length > 0)
               {
                  if(_loc2_[_loc3_].t_arr.length == 0)
                  {
                     _loc2_[_loc3_].t_arr = _loc2_[_loc3_]._arr.slice();
                  }
                  _loc11_ = _loc2_[_loc3_]._arr.length;
                  _loc8_ = 0;
                  while(_loc8_ < _loc11_)
                  {
                     _loc7_ = Math.floor(Math.random() * _loc2_[_loc3_].t_arr.length);
                     _loc4_ = _loc2_[_loc3_].t_arr[_loc7_];
                     _loc2_[_loc3_].t_arr.splice(_loc7_,1);
                     if(_loc4_.cnt < _loc2_[_loc3_].max)
                     {
                        _loc2_[_loc3_].cnt++;
                        _loc4_.cnt++;
                        _loc6_ = true;
                        this.initBot(_loc9_,this._DataMng.getFunkeyData(_loc4_.id),_loc17_,{x:_loc14_,y:_loc13_});
                        break;
                     }
                     _loc8_ = _loc8_ + 1;
                  }
                  if(_loc6_)
                  {
                     break;
                  }
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         _loc9_ = _loc9_ + 1;
      }
   }
   function initBot(__i, __data, __wk, __node)
   {
      if(__data == null)
      {
         return undefined;
      }
      var _loc2_ = this.attachMovie("bot_mc","bot" + __i + "_mc",this.BITTY_DEPTH + __i + 1,{data:__data});
      if(_loc2_ == null)
      {
         return undefined;
      }
      _loc2_.isWalker = __wk;
      _loc2_.isVisible = false;
      this.grid_mc.moveToNode(_loc2_,__node);
      this.bots_array.push(_loc2_);
   }
   function createVisibleArea(Void)
   {
      this.createEmptyMovieClip("visibleArea_mc",this.CAMERA_DEPTH);
      this.visibleArea_mc._visible = false;
      this.visibleArea_mc.beginFill(0,100);
      this.visibleArea_mc.moveTo(0,0);
      this.visibleArea_mc.lineTo(this.visibleAreaWidth,0);
      this.visibleArea_mc.lineTo(this.visibleAreaWidth,this.visibleAreaHeight);
      this.visibleArea_mc.lineTo(0,this.visibleAreaHeight);
      this.visibleArea_mc.lineTo(0,0);
      this.visibleArea_mc.endFill();
   }
   function setData(__data)
   {
      delete this.onEnterFrame;
      this.xmlData = __data;
      this.VERSION = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"version","");
      this.access_array = this._DataMng.getZoneData(this.sId).getAccess();
      this.loading_array = new Array();
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      this.loadLayout(_loc7_);
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(_loc7_,"grid",true);
      this.createGrid(_loc8_);
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"objects",true);
      this.loadObjects(_loc9_);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc3_.attributes.x),y:parseInt(_loc3_.attributes.y)};
      this.loadBittyByte(this.root.User.getBittyByte());
      this.loading_array.push(this.bitty_mc);
      var _loc6_ = new Array();
      var _loc2_;
      if(_loc3_.childNodes.length > 0)
      {
         _loc2_ = 0;
         while(_loc2_ < _loc3_.childNodes.length)
         {
            _loc6_.push({x:parseInt(_loc3_.childNodes[_loc2_].attributes.x),y:parseInt(_loc3_.childNodes[_loc2_].attributes.y)});
            _loc2_ = _loc2_ + 1;
         }
      }
      else
      {
         _loc6_.push(this.bittyStartNode);
      }
      this.grid_mc.startTracePaths(_loc6_);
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
         _global.setTimeout(this,"init",1000);
         delete this.onEnterFrame;
      }
   }
   function setVisibleArea(Void)
   {
      var _loc4_ = {x:this.halfWidth - this.visibleAreaWidth * 0.5,y:this.halfHeight - this.visibleAreaHeight * 0.5};
      this.globalToLocal(_loc4_);
      this.visibleArea_mc._x = _loc4_.x;
      this.visibleArea_mc._y = _loc4_.y;
      var _loc3_ = this.activeObjs_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.checkIsVisible(this.activeObjs_array[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = this.bots_array.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.checkIsVisible(this.bots_array[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function setActive(__flag)
   {
      CLogger.trace("Zone::setActive:" + __flag + " t=" + getTimer());
      if(this.isActive == __flag)
      {
         return undefined;
      }
      this.isActive = __flag;
      this.setBittyActions("rotateTo","stop");
      this.bitty_mc.setActive(this.isActive);
      this.bitty_mc.isVisible = this.isActive;
      this.activateBots(this.isActive);
      this.setVisibleArea();
      var _loc3_ = this.activeObjs_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.activeObjs_array[_loc2_].isVisible)
         {
            this.activeObjs_array[_loc2_].isActive = this.isActive;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(this.isActive)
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
   function getAccessXML(Void)
   {
      return this._DataMng.getZoneData(this.sId)._xAccess;
   }
   function loadLayout(__doc)
   {
      if(this.layout_mc == null)
      {
         this.layout_mc = this.attachMovie("zoneBG_mc","layout_mc",this.LAYOUT_DEPTH);
      }
      var _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(__doc,"url","");
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(__doc,"path","");
      this.layoutHeight = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"h",null);
      this.layoutWidth = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"w",null);
      var _loc5_;
      var _loc7_;
      var _loc4_;
      var _loc6_;
      if(_loc3_ != "")
      {
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"th",null);
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"tw",null);
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"vh",null);
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"vw",null);
         this.layout_mc.init(this.PATH_ZONE + _loc3_,this.layoutWidth,this.layoutHeight,_loc7_,_loc5_,_loc6_,_loc4_);
      }
      else
      {
         this.layout_mc.loadSolidLayout(this.PATH_ZONE + _loc8_);
      }
   }
   function loadObjects(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      this.objHint_arr = new Array();
      var _loc12_ = this.root.User.getRemovedObjects(this.sId);
      if(_loc12_ == null)
      {
         _loc12_ = new Array();
      }
      var _loc13_ = _loc12_.length;
      this.objects_array = new Array();
      this.activeObjs_array = new Array();
      var _loc15_ = 0;
      var _loc14_ = __data.childNodes.length;
      var _loc4_ = 0;
      var _loc5_;
      var _loc9_;
      var _loc8_;
      var _loc7_;
      var _loc11_;
      var _loc3_;
      var _loc10_;
      while(_loc4_ < _loc14_)
      {
         if(__data.childNodes[_loc4_].nodeName == "object")
         {
            _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(__data.childNodes[_loc4_],"type","");
            _loc9_ = utils.xml.CXMLUtils.getAttributeAsString(__data.childNodes[_loc4_],"kind","");
            _loc8_ = __data.childNodes[_loc4_].attributes.name;
            _loc7_ = false;
            _loc11_ = true;
            _loc3_ = 0;
            while(_loc3_ < _loc13_)
            {
               if(_loc12_[_loc3_].attributes.id == _loc8_)
               {
                  _loc7_ = true;
                  break;
               }
               _loc3_ = _loc3_ + 1;
            }
            if(!_loc7_ && _loc11_)
            {
               _loc10_ = this.loadObject(__data.childNodes[_loc4_],_loc9_);
               if(_loc5_ == "game-room" || _loc5_ == "game" || _loc5_ == "mart" || _loc5_ == "distraction")
               {
                  _global.setTimeout(this,"initHint",1000,_loc10_,_loc5_,_loc9_);
               }
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      return this.objects_array;
   }
   function loadObject(__data, __kind)
   {
      var _loc2_ = this.attachMovie("object_mc","object_" + this.objLoadedNum,this.OBJECT_DEPTH + this.objLoadedNum,{xmlData:__data});
      this.objLoadedNum++;
      var _loc3_;
      if(_loc2_ != null)
      {
         if(_loc2_.type == "game-room")
         {
            _loc3_ = this._DataMng.getGameRoomData(_loc2_.kind)._xAccess;
            if(_loc3_ != null)
            {
               _loc2_.setAccess(_loc3_);
            }
         }
         _loc2_.init();
         this.objects_array.push(_loc2_);
         if(_loc2_.isActive)
         {
            this.activeObjs_array.push(_loc2_);
         }
      }
      return _loc2_;
   }
   function checkIsVisible(__clip)
   {
      if(__clip == null)
      {
         return undefined;
      }
      if(this.visibleArea_mc.hitTest(__clip))
      {
         if(__clip.isVisible != this.isVisible)
         {
            __clip.isVisible = this.isVisible;
         }
      }
      else if(__clip.isVisible)
      {
         __clip.isVisible = false;
      }
   }
   function removeObject(__obj)
   {
      CLogger.trace("Zone::removeObject: " + __obj);
      var _loc2_ = this.objects_array.length - 1;
      while(_loc2_ >= 0)
      {
         if(__obj == this.objects_array[_loc2_])
         {
            this.grid_mc.clearObjectBusy(this.objects_array[_loc2_]);
            this.objects_array[_loc2_].removeMovieClip();
            this.objects_array.splice(_loc2_,1);
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function removeObjectByName(__name)
   {
      var _loc2_ = this.objects_array.length - 1;
      while(_loc2_ >= 0)
      {
         if(__name == this.objects_array[_loc2_].name)
         {
            this.grid_mc.clearObjectBusy(this.objects_array[_loc2_]);
            this.objects_array[_loc2_].removeMovieClip();
            this.objects_array.splice(_loc2_,1);
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function dispatchPlayersNode(__funkey)
   {
      if(!this.isVisible)
      {
         return undefined;
      }
      var _loc3_ = this.bitty_mc.node;
      var _loc4_;
      var _loc2_;
      var _loc6_;
      var _loc5_;
      if(!__funkey.isBot)
      {
         this.setVisibleArea();
         if(this.isActive)
         {
            _loc4_ = this.activeNodes_array.length;
            _loc2_ = _loc4_ - 1;
            while(_loc2_ >= 0)
            {
               if(this.activeNodes_array[_loc2_].node.x == _loc3_.x && this.activeNodes_array[_loc2_].node.y == _loc3_.y)
               {
                  this.runEvent(this.activeNodes_array[_loc2_]);
                  this.activeNodes_array.splice(_loc2_,1);
               }
               _loc2_ = _loc2_ - 1;
            }
         }
         _loc6_ = this.grid_mc.getCrdForNode(_loc3_);
         this.globalToLocal(_loc6_);
         _loc5_ = {x:400,y:300};
         this.globalToLocal(_loc5_);
         this.layout_mc.setViewPoint(_loc5_.x,_loc5_.y);
      }
   }
   function openMilestone(__id, __type, __owner, __function, __param)
   {
      this.popupMng_mc.openMilestonePopup(__id,__type,__owner,__function,__param);
   }
   function isEditor()
   {
      var _loc1_ = utils.storages.CStaticStorage.getData("IS_EDITOR") != null ? Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) : false;
      return _loc1_;
   }
   function leaveRoom(Void)
   {
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function activeDistractionObjects(__obj, __rotation, __color)
   {
      CLogger.trace("Zone::activeDistractionObjects: " + __obj.kind + " | " + __obj);
      var _loc3_;
      switch(__obj.kind)
      {
         case "escalator":
            __obj.container_mc.playExit();
            break;
         case "elevator":
            __obj.container_mc.playElevator();
            break;
         case "labs":
            this.setBittyActions("rotateTo","down");
            _loc3_ = this._DataMng.getGameRoomData(String(__obj.kind)).xmlData;
            if(_loc3_ != null)
            {
               this.root.screenMng_mc.openLabs(_loc3_,__obj.getAccess());
            }
            break;
         case "questItem":
            this.awardItem(__obj.sid);
            __obj.removeMovieClip();
         default:
            return;
      }
   }
   function onCloseScreen(Void)
   {
      _global.setTimeout(this.root.QuestMng,"checkEvents",35,"enter");
   }
}
