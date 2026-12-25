class zone.CZone extends MovieClip
{
   var PATH_ZONE;
   var access_xml;
   var addCoin_sfx;
   var addItem_sfx;
   var bat_distraction;
   var bittyStartNode;
   var bitty_mc;
   var botsXML_arr;
   var coinInWell_sfx;
   var container_mc;
   var denPortal_sfx;
   var digging_sfx;
   var enPortal_sfx;
   var env_sfx;
   var exPortal_sfx;
   var fc_distraction;
   var fp_distraction;
   var grid_mc;
   var henchman_mc;
   var hoodwink_sfx;
   var layout_mc;
   var lg_distraction;
   var message_cl;
   var music_mc;
   var nHenchmanTime;
   var objDataSet;
   var objHint_arr;
   var onEnterFrame;
   var oyster_sfx;
   var popupMng_mc;
   var pull_sfx;
   var root;
   var sFromZone;
   var sId;
   var sZoneName;
   var screen;
   var talisman_mc;
   var visibleArea_mc;
   var xmlData;
   var sType = "zone";
   var screenWidth = 800;
   var screenHeight = 600;
   var soundsFX_array = new Array();
   var MUSIC_DEPTH = 100;
   var LAYOUT_DEPTH = 150;
   var CAMERA_DEPTH = 160;
   var GRID_DEPTH = 200;
   var HENCHMAN_DEPTH = 495;
   var BITTY_DEPTH = 500;
   var OBJECT_DEPTH = 650;
   var SHOW_ZONE_TIMEOUT = 8000;
   var loading_array = new Array();
   var portals_array = new Array();
   var activeObjs_array = new Array();
   var objects_array = new Array();
   var activeNodes_array = new Array();
   var access_array = new Array();
   var bots_array = new Array();
   var sHenchmanId = "";
   var HENCHMAN_TIMEOUT = 120;
   var SHIFT_STEPS = 5;
   var target = {x:0,y:0};
   var speed = {x:0,y:0};
   var nStep = 0;
   var sMap = "0000000000000000000000000";
   var isActive = true;
   var fossil_cnt = 0;
   var laser_cnt = 0;
   var wam_cnt = 0;
   var pearl_cnt = 0;
   function CZone()
   {
      super();
      this.screen = this._parent._parent;
      this.root = this.screen._parent._parent;
      this.message_cl = this.root.MsgMng;
      this.PATH_ZONE = utils.storages.CStaticStorage != undefined ? String(utils.storages.CStaticStorage.getData("PATH_ZONE","")) : "";
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
   }
   function initSounds(Void)
   {
      if(this.sId == "city")
      {
      }
      if(this.sId == "space")
      {
         this.attachMovie("soundfx_mc","digging_sfx",this.getNextHighestDepth());
         this.digging_sfx.init("digging");
      }
      else if(this.sId == "lava")
      {
         this.attachMovie("soundfx_mc","digging_sfx",this.getNextHighestDepth());
         this.digging_sfx.init("digging");
      }
      else if(this.sId == "underwater")
      {
         this.attachMovie("soundfx_mc","pull_sfx",this.getNextHighestDepth());
         this.attachMovie("soundfx_mc","oyster_sfx",this.getNextHighestDepth());
         this.pull_sfx.init("pull");
         this.oyster_sfx.init("oyster");
      }
      this.attachMovie("soundfx_mc","env_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","addItem_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","hoodwink_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","addCoin_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","enPortal_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","exPortal_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","denPortal_sfx",this.getNextHighestDepth());
      this.attachMovie("soundfx_mc","coinInWell_sfx",this.getNextHighestDepth());
      this.env_sfx.init("env_" + this.sId);
      this.addSFXSound(this.env_sfx);
      this.addItem_sfx.init("rec_item");
      this.addCoin_sfx.init("coin_ding");
      this.hoodwink_sfx.init("hoodwink");
      this.enPortal_sfx.init("portal_en");
      this.addSFXSound(this.enPortal_sfx);
      this.exPortal_sfx.init("portal_ex");
      this.addSFXSound(this.exPortal_sfx);
      this.denPortal_sfx.init("portal_den");
      this.addSFXSound(this.denPortal_sfx);
      this.coinInWell_sfx.init("coin_well");
   }
   function init(Void)
   {
      CLogger.trace("Zone::init: " + getTimer());
      this._parent.transition_sfx.stopSound();
      var _loc3_;
      var _loc6_;
      var _loc4_;
      var _loc5_;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false)
      {
         if(this.sFromZone != null)
         {
            _loc3_ = this.getPortalByName(this.sFromZone);
            if(_loc3_ != null)
            {
               _loc6_ = _loc3_.container_mc.getPortalCrd();
               _loc4_ = this.grid_mc.getNodeAtCrd(_loc6_);
               if(_loc4_ != null)
               {
                  this.bittyStartNode = _loc4_;
                  this.bitty_mc.setActive(false);
                  this.bitty_mc.hide();
                  _global.setTimeout(this,"workingPortal",200,_loc3_,"ex");
                  _global.setTimeout(this.bitty_mc,"show",200);
                  _global.setTimeout(this.bitty_mc.container_mc,"gotoAndStop",200,"appear");
                  _global.setTimeout(this.bitty_mc,"setActive",2700,true);
               }
            }
         }
         this.createVisibleArea();
         _loc5_ = this.objDataSet.getMusicData(this.sId);
         if(_loc5_ != undefined)
         {
            this.music_mc.init(_loc5_.url);
         }
         this.initSounds();
         if(this.root.User.getMusicVolume() == 0)
         {
            this.env_sfx.playSound(1000);
         }
         this.initMap();
         this.jumpToNode(this.bittyStartNode);
         this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
         this.initHenchman(this.sHenchmanId);
         this.dispatchPlayersNode(this.bitty_mc);
      }
      this._parent.initialized();
      this.popupMng_mc = this.root.popupMng_mc;
      CLogger.trace("Zone::init: finished " + getTimer());
   }
   function workingPortal(__portal, __type)
   {
      __portal.container_mc.gotoAndPlay("working");
      this[__type + "Portal_sfx"].playSound(1);
   }
   function onShowZone(Void)
   {
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("zn_" + this.sId)]);
      if(_loc2_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc2_);
      }
   }
   function initTalisman(__doc)
   {
      if(__doc == null || this.talisman_mc == null)
      {
         return undefined;
      }
      var _loc7_ = __doc.attributes.location;
      var _loc3_ = _loc7_.split(",");
      var _loc5_ = Math.floor(Math.random() * _loc3_.length);
      var _loc4_ = _loc3_[_loc5_].split(":");
      var _loc6_ = {x:parseInt(_loc4_[0]),y:parseInt(_loc4_[1])};
      _global.setTimeout(this.grid_mc,"moveToNode",this.SHOW_ZONE_TIMEOUT,this.talisman_mc,_loc6_);
   }
   function initHint(__obj, __type, __kind)
   {
      if(__type == "distraction")
      {
         this.initDistractionHint(__obj,__kind);
         return undefined;
      }
      var _loc8_ = __obj.container_mc.door_btn;
      var _loc4_;
      if(__type == "game-room")
      {
         _loc4_ = this.message_cl.getMsgById("gr_" + __kind);
      }
      else if(__type == "game")
      {
         if(__kind == 9)
         {
            _loc4_ = this.message_cl.getMsgById("gr_mah_jongg");
         }
         else
         {
            _loc4_ = this.message_cl.getMsgById("game_" + __kind);
         }
      }
      else if(__type == "station")
      {
         _loc4_ = this.message_cl.getMsgById("station");
      }
      else if(__type == "mart")
      {
         _loc4_ = this.message_cl.getMsgById("mart_" + __kind);
      }
      else if(__type == "portal")
      {
         if(__kind != "")
         {
            _loc4_ = this.message_cl.getMsgById("portal",[this.message_cl.getMsgById("zn_" + __kind)]);
         }
         else
         {
            _loc4_ = this.message_cl.getMsgById("portal",[this.message_cl.getMsgById("portal_br")]);
         }
         __obj.container_mc.hintMsg = _loc4_;
      }
      if(_loc4_ == null)
      {
         return undefined;
      }
      _loc8_.addHint(_loc4_);
      var _loc2_ = 1;
      var _loc3_;
      while(_loc2_ < 5)
      {
         _loc3_ = __obj.container_mc["door" + _loc2_.toString() + "_btn"];
         if(_loc3_ != null)
         {
            _loc3_.addHint(_loc4_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function initDistractionHint(__obj, __kind)
   {
      var _loc4_;
      var _loc5_;
      switch(__kind)
      {
         case "fossilcollector":
            __obj.container_mc._btn.addHint(this.message_cl.getMsgById("dis_fc_over"));
            break;
         case "laser_gun":
            __obj.container_mc._btn.addHint(this.message_cl.getMsgById("dis_lg_over"));
            break;
         case "sewer":
            _loc4_ = this.message_cl.getMsgById("dis_sg_over");
            __obj.container_mc.sewer_mc.hintMes = _loc4_;
            __obj.container_mc.sewer_mc._btn.addHint(_loc4_);
            break;
         case "oyster":
            _loc4_ = this.message_cl.getMsgById("dis_oy_over");
            __obj.container_mc.clam_mc.hintMes = _loc4_;
            __obj.container_mc.clam_mc._btn.addHint(_loc4_);
            break;
         case "organ":
            __obj.container_mc._btn.addHint(this.message_cl.getMsgById("dis_or_over"));
            break;
         case "whacamole":
            __obj.container_mc.whakamole_mc._btn.addHint(this.message_cl.getMsgById("dis_wm_over"));
            __obj.container_mc.hintMes = this.message_cl.getMsgById("dis_wm_hit");
            break;
         case "mystbutton":
            _loc4_ = this.message_cl.getMsgById("dis_mb_over");
            __obj.container_mc._btn.addHint(_loc4_);
            __obj.container_mc.hintMes = _loc4_;
            break;
         case "fountainart":
            _loc4_ = this.message_cl.getMsgById("dis_lf_over");
            __obj.container_mc.greenBtn_mc._btn.addHint(_loc4_);
            __obj.container_mc.redBtn_mc._btn.addHint(_loc4_);
            __obj.container_mc.blueBtn_mc._btn.addHint(_loc4_);
            __obj.container_mc.purpleBtn_mc._btn.addHint(_loc4_);
            __obj.container_mc.brownBtn_mc._btn.addHint(_loc4_);
            break;
         case "bat":
            this.bat_distraction = __obj;
            _loc5_ = 150000;
            _global.setTimeout(this,"startFlayBat",_loc5_);
         default:
            return;
      }
   }
   function setActive(__flag)
   {
      CLogger.trace("Zone::setActive:" + __flag + " t=" + getTimer());
      this.isActive = __flag;
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.bitty_mc.setActive(this.isActive);
      this.bitty_mc.isVisible = this.isActive;
      this.activateHenchman(this.isActive);
      this.activateBots(this.isActive);
      this.setVisibleArea();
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
   function setData(__data)
   {
      CLogger.trace("Zone::setData:" + getTimer());
      delete this.onEnterFrame;
      this.xmlData = __data;
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.sZoneName = this.xmlData.attributes.name;
      this.access_array = this.objDataSet.getAccess2ZoneData(this.sId);
      this.access_xml = this.objDataSet.getAccess2ZoneXML(this.sId);
      this.loading_array = new Array();
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_,"url","");
      CLogger.trace("layout start loading >> " + getTimer());
      this.loadLayout(this.PATH_ZONE + _loc7_);
      this.loading_array.push(this.layout_mc);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"grid",true);
      this.createGrid(_loc5_);
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"objects",true);
      this.loadObjects(_loc9_);
      var _loc4_;
      var _loc2_;
      var _loc8_;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
         this.bittyStartNode = {x:parseInt(_loc4_.attributes.x),y:parseInt(_loc4_.attributes.y)};
         this.loadBittyByte(this.root.User.getBittyByte());
         this.loading_array.push(this.bitty_mc);
         this.grid_mc.startTracePaths(this.bittyStartNode);
         _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"henchman",true);
         this.sHenchmanId = _loc2_.attributes.id;
         if(_loc2_.attributes.timeout != null)
         {
            this.HENCHMAN_TIMEOUT = parseInt(_loc2_.attributes.timeout);
         }
         CLogger.trace("Zone:: HENCHMAN_TIMEOUT=" + this.HENCHMAN_TIMEOUT);
         _loc8_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"talisman",true);
         this.initTalisman(_loc8_);
      }
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bots",true);
      this.botsXML_arr = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"bot",true);
      this.initBots();
      this.onEnterFrame = this.checkLoading;
      CLogger.trace("Zone::setData: finished " + getTimer());
   }
   function getData(Void)
   {
      return this.xmlData;
   }
   function getGrid(Void)
   {
      return this.grid_mc;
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
            if(_loc4_ == this.layout_mc)
            {
            }
            this.loading_array.splice(_loc3_,1);
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this.loading_array.length == 0)
      {
         _global.setTimeout(this,"init",this.SHOW_ZONE_TIMEOUT);
         delete this.onEnterFrame;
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
      this.layout_mc.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            this._parent._parent.onMapLoad();
            delete this.onEnterFrame;
         }
      };
   }
   function loadBittyByte(__bb)
   {
      if(this.bitty_mc == undefined)
      {
         this.attachMovie("bitty_mc","bitty_mc",this.BITTY_DEPTH,{data:__bb});
      }
   }
   function loadObjects(__data)
   {
      CLogger.trace("Zone::loadObjects: start " + getTimer());
      if(__data == null)
      {
         return undefined;
      }
      this.objHint_arr = new Array();
      var _loc11_ = this.root.User.getRemovedObjects(this.sId);
      if(_loc11_ == null)
      {
         _loc11_ = new Array();
      }
      var _loc12_ = _loc11_.length;
      this.portals_array = new Array();
      this.objects_array = new Array();
      this.activeObjs_array = new Array();
      var _loc13_ = __data.childNodes.length;
      var _loc14_ = 0;
      var _loc4_ = 0;
      var _loc5_;
      var _loc9_;
      var _loc8_;
      var _loc7_;
      var _loc3_;
      var _loc10_;
      while(_loc4_ < _loc13_)
      {
         if(__data.childNodes[_loc4_].nodeName == "object")
         {
            _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(__data.childNodes[_loc4_],"type","");
            _loc9_ = utils.xml.CXMLUtils.getAttributeAsString(__data.childNodes[_loc4_],"kind","");
            _loc8_ = __data.childNodes[_loc4_].attributes.name;
            _loc7_ = false;
            _loc3_ = 0;
            while(_loc3_ < _loc12_)
            {
               if(_loc11_[_loc3_].attributes.id == _loc8_)
               {
                  _loc7_ = true;
                  break;
               }
               _loc3_ = _loc3_ + 1;
            }
            if(_loc7_ == false)
            {
               _loc10_ = this.loadObject(__data.childNodes[_loc4_],_loc4_,0,_loc9_);
               if(_loc5_ == "game-room" || _loc5_ == "game" || _loc5_ == "station" || _loc5_ == "mart" || _loc5_ == "portal" || _loc5_ == "distraction")
               {
                  _global.setTimeout(this,"initHint",500,_loc10_,_loc5_,_loc9_);
               }
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      CLogger.trace("Zone::loadObjects: end " + getTimer());
      return this.objects_array;
   }
   function loadObject(__data, __i, __delay, __kind)
   {
      var _loc2_;
      if(__kind == "bat")
      {
         _loc2_ = this._parent.attachMovie("object_mc","object_" + __i,this.getDepth() + 10,{xmlData:__data});
      }
      else
      {
         _loc2_ = this.attachMovie("object_mc","object_" + __i,this.OBJECT_DEPTH + __i,{xmlData:__data});
      }
      var _loc3_;
      if(_loc2_ != undefined)
      {
         _loc2_.init(__delay);
         this.objects_array.push(_loc2_);
         if(_loc2_.ext != null && _loc2_.ext == "swf")
         {
            this.activeObjs_array.push(_loc2_);
         }
         if(_loc2_.type == "portal")
         {
            _loc3_ = this.objDataSet.getAccess2ZoneXML(_loc2_.kind);
            if(_loc3_ != null)
            {
               _loc2_.setAccess(_loc3_);
            }
            this.portals_array.push(_loc2_);
            if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false)
            {
               this.loading_array.push(_loc2_);
            }
         }
         else if(_loc2_.type == "distraction" && _loc2_.kind == "talisman")
         {
            if(this.root.User.hasTalisman() == true)
            {
               _loc2_._visible = Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR"));
               this.talisman_mc = null;
            }
            else
            {
               this.talisman_mc = _loc2_;
            }
         }
         return _loc2_;
      }
      return null;
   }
   function getPortalByName(__name)
   {
      if(__name == undefined || __name == "")
      {
         return undefined;
      }
      var _loc4_ = this.portals_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.portals_array[_loc2_].kind != undefined && this.portals_array[_loc2_].kind == __name)
         {
            return this.portals_array[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function createGrid(__data)
   {
      CLogger.trace("Zone::createGrid: " + getTimer());
      if(__data == null)
      {
         return undefined;
      }
      if(this.grid_mc != null)
      {
         this.grid_mc.removeMovieClip();
      }
      this.grid_mc = this.attachMovie("grid_mc","grid_mc",this.GRID_DEPTH,{xmlData:__data});
      CLogger.trace("Zone::createGrid: finished " + getTimer());
      return this.grid_mc;
   }
   function getAccess(Void)
   {
      return this.access_array;
   }
   function getAccessXML(Void)
   {
      return this.access_xml;
   }
   function checkAccess(__id)
   {
      if(__id == undefined || __id == "")
      {
         return false;
      }
      var _loc3_ = this.access_array.length;
      if(_loc3_ == 0)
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
   function jumpToNode(__n)
   {
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         return undefined;
      }
      if(__n == undefined)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getCrdForNode(__n);
      this.globalToLocal(_loc2_);
      var _loc4_ = this.screenWidth / 2;
      var _loc5_ = this.screenHeight / 2;
      this.target = {x:0,y:0};
      if(_loc2_.x > _loc4_)
      {
         this.target.x = _loc4_ - _loc2_.x;
      }
      if(_loc2_.y > _loc5_)
      {
         this.target.y = _loc5_ - _loc2_.y;
      }
      this._x = this.target.x;
      this._y = this.target.y;
   }
   function shiftScreen(__n)
   {
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         return undefined;
      }
      if(__n == null)
      {
         return undefined;
      }
      var _loc2_ = {x:Math.floor(__n.x),y:Math.floor(__n.y)};
      var _loc3_ = this.screenWidth / 2;
      var _loc4_ = this.screenHeight / 2;
      this.target = {x:0,y:0};
      if(_loc2_.x > _loc3_)
      {
         this.target.x = _loc3_ - _loc2_.x;
      }
      if(_loc2_.y > _loc4_)
      {
         this.target.y = _loc4_ - _loc2_.y;
      }
      this._x = this.target.x;
      this._y = this.target.y;
      if(this.fp_distraction != null)
      {
         this.fp_distraction.drawPath();
      }
   }
   function clickOnObject(__object, __crd, __rotation, __color)
   {
      if(__object == undefined)
      {
         return undefined;
      }
      if(this.bitty_mc.isActive == false)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"activeObject",arg:[__object,__rotation,__color]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.activeObject(__object,__rotation,__color);
      }
   }
   function activeObject(__obj, __rotation, __color)
   {
      CLogger.trace("Zone::activeObject: type=" + __obj.type + " t=" + getTimer());
      if(__obj == null)
      {
         return undefined;
      }
      var _loc4_;
      var _loc11_;
      var _loc12_;
      var _loc5_;
      var _loc7_;
      var _loc10_;
      var _loc9_;
      var _loc6_;
      var _loc8_;
      if(__obj.checkAccess(this.bitty_mc.data.id) == true)
      {
         switch(__obj.type)
         {
            case "game-room":
               this.bitty_mc.stopWalking();
               this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
               _loc4_ = this.objDataSet.getGameRoomData(String(__obj.kind));
               if(_loc4_ != undefined)
               {
                  if(__obj.kind == "library")
                  {
                     this.root.screenMng_mc.openLibrary(_loc4_,__obj.getAccess(),this.sId);
                  }
                  else
                  {
                     this.root.screenMng_mc.openGameRoom(__obj.kind,_loc4_,__obj.getAccess(),this.sId);
                  }
                  this.removeHenchman();
               }
               break;
            case "game":
               this.bitty_mc.stopWalking();
               this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
               _loc11_ = this.objDataSet.getGameData(__obj.kind);
               this.root.screenMng_mc.openGame(__obj.kind,_loc11_,__obj.getAccess(),this.sId);
               this.removeHenchman();
               break;
            case "station":
               this.bitty_mc.stopWalking();
               this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
               this.root.screenMng_mc.openStation(__obj.getAccess(),this.sId);
               this.removeHenchman();
               break;
            case "mart":
               this.bitty_mc.stopWalking();
               this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
               _loc12_ = this.objDataSet.getStoreData(__obj.kind);
               this.root.screenMng_mc.openStore(__obj.kind,_loc12_,__obj.getAccess(),this.sId,true);
               this.removeHenchman();
               break;
            case "distraction":
               switch(__obj.kind)
               {
                  case "sewer":
                     this.bitty_mc.stopWalking();
                     this.bitty_mc.addAction({name:"rotateTo",arg:"right_down"});
                     if(this.root.User.getBalance() >= 1)
                     {
                        _loc5_ = Math.floor(Math.random() * 10);
                        _loc7_ = false;
                        if(_loc5_ == 0)
                        {
                           _loc10_ = this.root.User.findItem("154a");
                           _loc7_ = _loc10_ == undefined;
                        }
                        __obj.container_mc.startAnimation(_loc7_);
                        this.coinInWell_sfx.playSound(1);
                        this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_sg_wish"));
                        this.changeMoney(-1);
                     }
                     else
                     {
                        this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_sg_wish_no"));
                     }
                     break;
                  case "moneytree":
                     this.bitty_mc.stopWalking();
                     this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
                     __obj.container_mc.shakeTree(String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + this.bitty_mc.data.url);
                     break;
                  case "fountainart":
                     this.bitty_mc.stopWalking();
                     this.bitty_mc.addAction({name:"rotateTo",arg:"left"});
                     this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_lf_" + __color));
                     break;
                  case "footpainting":
                     break;
                  case "mystbutton":
                     this.bitty_mc.stopWalking();
                     this.bitty_mc.addAction({name:"rotateTo",arg:"right"});
                     this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_mb_press"));
                     break;
                  case "oyster":
                     if(__obj.container_mc.mode == "lever")
                     {
                        this.pull_sfx.playSound(1);
                        this.bitty_mc.stopWalking();
                        this.bitty_mc.addAction({name:"rotateTo",arg:"right"});
                        if(this.pearl_cnt == 0)
                        {
                           this.pearl_cnt++;
                           __obj.container_mc.startAnimation(true);
                           this.oyster_sfx.playSound(1);
                           _loc9_ = this.message_cl.getMsgById("dis_oy_ok");
                           _global.setTimeout(this.root.toolBar_mc,"showMessage",1500,_loc9_);
                        }
                        else
                        {
                           __obj.container_mc.startAnimation(false);
                           this.oyster_sfx.playSound(1);
                           _loc9_ = this.message_cl.getMsgById("dis_oy_no");
                           _global.setTimeout(this.root.toolBar_mc,"showMessage",1000,_loc9_);
                        }
                        return undefined;
                     }
                     if(__obj.container_mc.mode == "pearl")
                     {
                        if(__obj.container_mc.pearl_node != null)
                        {
                           this.grid_mc.setNodeFree(__obj.container_mc.pearl_node);
                        }
                        __obj.container_mc.pearl_mc.pearlShow_mc._visible = false;
                        this.bitty_mc.clearEvents();
                        this.awardItem("154a");
                     }
                     break;
                  case "organ":
                     this.bitty_mc.stopWalking();
                     this.bitty_mc.addAction({name:"rotateTo",arg:"left_up"});
                     break;
                  case "whacamole":
                     if(this.wam_cnt <= 0)
                     {
                        this.wam_cnt++;
                        this.bitty_mc.stopWalking();
                        this.bitty_mc.addAction({name:"rotateTo",arg:"right_up"});
                        __obj.container_mc.zone_mc = this;
                        __obj.container_mc.startGame();
                     }
                     break;
                  case "fossilcollector":
                     this.digging_sfx.playSound(1);
                     this.bitty_mc.stopWalking();
                     this.bitty_mc.addAction({name:"rotateTo",arg:__rotation});
                     _global.setTimeout(this,"openFosillCollecror",500,__obj);
                     break;
                  case "laser_gun":
                     this.bitty_mc.stopWalking();
                     this.bitty_mc.addAction({name:"rotateTo",arg:__rotation});
                     _global.setTimeout(this,"openLaserGun",200,__obj);
                     break;
                  case "library":
                     this.bitty_mc.stopWalking();
                     this.bitty_mc.addAction({name:"rotateTo",arg:"down"});
                     _loc4_ = this.objDataSet.getGameRoomData(String(__obj.kind));
                     if(_loc4_ != undefined)
                     {
                        this.root.screenMng_mc.openLibrary(_loc4_,__obj.getAccess());
                     }
                     this.removeHenchman();
                     break;
                  case "talisman":
                     this.grid_mc.setNodeFree(__obj.node);
                     __obj.removeMovieClip();
                     this.bitty_mc.clearEvents();
                     this.root.User.setTalisman(true);
                     this.hoodwink_sfx.playSound();
                     if(this.root.User.findMilestone("4") == null)
                     {
                        this.popupMng_mc.openMilestonePopup("4",null,this,"setActive",true);
                        this.root.User.addMilestone("4");
                        this.showHoodwink();
                     }
                     else
                     {
                        this.popupMng_mc.openPopup("hoodwink",this.message_cl.getMsgById("hoodwink_in"),0,this,"showHoodwink",null,"showHoodwink");
                     }
                     break;
                  case "bat":
                     this.stopFlayBat();
               }
         }
      }
      else if(this.root.User.findMilestone("2") == null)
      {
         this.popupMng_mc.openMilestonePopup("2",null,this,"setActive",true);
         this.root.User.addMilestone("2");
      }
      else
      {
         if(__obj.type == "game-room")
         {
            _loc6_ = this.message_cl.getMsgById("gr_" + __obj.kind);
         }
         else if(__obj.type == "portal")
         {
            if(__obj.kind != "")
            {
               _loc6_ = this.message_cl.getMsgById("portal",[this.message_cl.getMsgById("zn_" + __obj.kind)]);
            }
            else
            {
               _loc6_ = this.message_cl.getMsgById("portal",[this.message_cl.getMsgById("portal_br")]);
            }
         }
         _loc8_ = this.bitty_mc.data.name;
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("zn_access",[_loc6_,_loc8_]));
      }
   }
   function showHoodwink(Void)
   {
      this.root.toolBar_mc.showHoodwink();
   }
   function openFosillCollecror(__obj)
   {
      if(this.fc_distraction != null)
      {
         return undefined;
      }
      this.fossil_cnt = this.root.User.getRemovedObjectCount(this.sId,__obj.type,__obj.kind) + 1;
      var _loc3_ = this.message_cl.getMsgById("dis_fc_all");
      if(this.fossil_cnt == 5)
      {
         _loc3_ = this.message_cl.getMsgById("dis_fc_end");
         this.awardItem("153a");
      }
      this.fc_distraction = this.popupMng_mc.openDistractionPopup("fosill",_loc3_,this.fossil_cnt,500,this,"closeDistractions");
      this.root.User.addRemovedObject(this.sId,__obj.name,__obj.type,__obj.kind);
      this.removeObject(__obj);
   }
   function openLaserGun(__obj)
   {
      if(this.lg_distraction != null && this.lg_distraction != "")
      {
         return undefined;
      }
      this.laser_cnt = this.root.User.getRemovedObjectCount(this.sId,__obj.type,__obj.kind) + 1;
      var _loc3_ = this.message_cl.getMsgById("dis_lg_all");
      if(this.laser_cnt == 5)
      {
         _loc3_ = this.message_cl.getMsgById("dis_lg_end");
         this.awardItem("151a");
      }
      this.lg_distraction = this.popupMng_mc.openDistractionPopup("laser",_loc3_,this.laser_cnt,500,this,"closeDistractions");
      this.root.User.addRemovedObject(this.sId,__obj.name,__obj.type,__obj.kind);
      this.removeObject(__obj);
   }
   function addGator(Void)
   {
      this.awardItem("152a");
      this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_sg_wish_ok"));
   }
   function startFlayBat(Void)
   {
      this.bat_distraction._x = -200 + random(400);
      this.bat_distraction.swapDepths(this.getNextHighestDepth());
      this.bat_distraction.container_mc.play();
   }
   function stopFlayBat(Void)
   {
      var _loc3_ = 150000;
      _global.setTimeout(this,"startFlayBat",_loc3_);
   }
   function closeDistractions(Void)
   {
      this.fc_distraction.removeMovieClip();
      this.lg_distraction.removeMovieClip();
      this.fc_distraction = null;
      this.lg_distraction = null;
   }
   function removeObject(__obj)
   {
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
   function clickOnPortal(__portal, __crd)
   {
      if(__portal == undefined)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openPortal",arg:[__portal]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openPortal(__portal);
      }
   }
   function openPortal(__portal)
   {
      if(__portal == undefined)
      {
         return undefined;
      }
      if(this.henchman_mc != null && this.henchman_mc.isHunter == true)
      {
         this.henchman_mc.stopWalking();
         this.henchman_mc.isActive = false;
      }
      var _loc4_;
      if(__portal.checkAccess(this.bitty_mc.data.id) == true)
      {
         if(this.henchman_mc != null && this.henchman_mc.isHunter == true)
         {
            this.henchman_mc.isHunter = false;
            this.henchman_mc.isActive = true;
            this.henchman_mc.walking();
         }
         this.bitty_mc.stopWalking();
         this.bitty_mc.addAction({name:"rotateTo",arg:"left_down"});
         this.bitty_mc.addAction({name:"setActive",arg:false});
         this.root.popupMng_mc.closePopupByName("menu");
         this.root.toolBar_mc.hideMap();
         this.root.toolBar_mc.hideBtomHUD();
         this.workingPortal(__portal,"en");
         _global.setTimeout(this.bitty_mc.container_mc,"gotoAndStop",1500,"disappear");
         _global.setTimeout(this.root.screenMng_mc,"openZone",2500,__portal.kind,this.sId);
         _global.setTimeout(this.root.screenMng_mc,"closeScreen",2500,this.screen);
      }
      else
      {
         __portal.container_mc.gotoAndPlay("denied");
         this.denPortal_sfx.playSound(1);
         if(this.root.User.findMilestone("2") == null)
         {
            this.root.User.addMilestone("2");
            _global.setTimeout(this.popupMng_mc,"openMilestonePopup",1500,"2",null,this,"setActive",true);
         }
         else
         {
            if(__portal.kind != "")
            {
               _loc4_ = this.message_cl.getMsgById("portal",[this.message_cl.getMsgById("zn_" + __portal.kind)]);
            }
            else
            {
               _loc4_ = this.message_cl.getMsgById("portal",[this.message_cl.getMsgById("portal_br")]);
            }
            _global.setTimeout(this.root.toolBar_mc,"showMessage",1500,this.message_cl.getMsgById("zn_access",[_loc4_,this.bitty_mc.data.name]));
            if(this.henchman_mc != null && this.henchman_mc.isHunter == true)
            {
               this.henchman_mc.isActive = true;
               this.henchman_mc.hunt();
            }
         }
      }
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
   function dispatchPlayersNode(__funkey)
   {
      if(this.isActive == false)
      {
         return undefined;
      }
      var _loc3_ = this.bitty_mc.node;
      if(this.henchman_mc != null && this.henchman_mc.isActive == true && this.henchman_mc.isHunter == true)
      {
         if(Math.abs(this.henchman_mc.node.x - _loc3_.x) <= 2 && Math.abs(this.henchman_mc.node.y - _loc3_.y) <= 2)
         {
            this.henchmanCatchBitty();
         }
      }
      var _loc5_;
      var _loc2_;
      var _loc4_;
      var _loc7_;
      var _loc6_;
      if(__funkey.isBot == false)
      {
         this.setVisibleArea();
         if(this.henchman_mc != null && this.henchman_mc.isActive == true && this.henchman_mc.isHunter == true)
         {
            this.henchman_mc.hunt(_loc3_);
         }
         _loc5_ = this.activeNodes_array.length;
         _loc2_ = _loc5_ - 1;
         while(_loc2_ >= 0)
         {
            if(this.activeNodes_array[_loc2_].node.x == _loc3_.x && this.activeNodes_array[_loc2_].node.y == _loc3_.y)
            {
               this.runEvent(this.activeNodes_array[_loc2_]);
               this.activeNodes_array.splice(_loc2_,1);
            }
            _loc2_ = _loc2_ - 1;
         }
         _loc4_ = this.grid_mc.getCrdForNode(_loc3_);
         this.globalToLocal(_loc4_);
         if(this.sId == "city")
         {
            _loc4_.x -= 500;
            _loc4_.y -= 335;
         }
         _loc7_ = Math.floor(_loc4_.x / this.screenWidth);
         _loc6_ = Math.floor(_loc4_.y / this.screenHeight);
         this.openPieceOfMap(_loc7_,_loc6_);
         this.root.toolBar_mc.map_mc.setMarker(_loc4_);
      }
   }
   function initBots(Void)
   {
      CLogger.trace("Zone::initBots:" + getTimer());
      var _loc23_ = this.botsXML_arr.length;
      if(_loc23_ == 0)
      {
         return undefined;
      }
      var _loc3_;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == true)
      {
         this.access_array = ["FFFFFFF0"];
         _loc3_ = new Array({r:"0",s:"0",p:100});
      }
      else if(this.sId == "city")
      {
         _loc3_ = new Array({r:"0",s:"1",p:70},{r:"0",s:"2",p:14},{r:"1",s:"1",p:8},{r:"1",s:"2",p:4},{r:"2",s:"1",p:2},{r:"2",s:"2",p:2});
      }
      else
      {
         _loc3_ = new Array({r:"0",s:"1",p:80},{r:"1",s:"1",p:16},{r:"2",s:"1",p:4});
      }
      var _loc15_ = _loc3_.length;
      var _loc16_ = this.access_array.slice();
      var _loc17_ = _loc16_.length;
      var _loc4_ = 0;
      var _loc10_;
      var _loc22_;
      var _loc13_;
      var _loc7_;
      var _loc14_;
      var _loc11_;
      while(_loc4_ < _loc15_)
      {
         _loc3_[_loc4_].cnt = 0;
         _loc3_[_loc4_].num = Math.round(_loc23_ * _loc3_[_loc4_].p / 100);
         CLogger.trace("num=" + _loc3_[_loc4_].num);
         _loc3_[_loc4_]._arr = new Array();
         _loc10_ = 0;
         while(_loc10_ < _loc17_)
         {
            _loc22_ = this.objDataSet.getBittyData(_loc16_[_loc10_]);
            if(_loc3_[_loc4_].r == _loc22_.rarity && _loc3_[_loc4_].s == _loc22_.series)
            {
               _loc3_[_loc4_]._arr.push({id:_loc16_[_loc10_],cnt:0});
            }
            _loc10_ = _loc10_ + 1;
         }
         _loc13_ = _loc3_[_loc4_]._arr.length;
         _loc7_ = 0;
         while(_loc7_ < _loc13_)
         {
            _loc14_ = _loc3_[_loc4_]._arr[_loc7_].id;
            _loc11_ = Math.floor(Math.random() * _loc13_);
            _loc3_[_loc4_]._arr[_loc7_] = {id:_loc3_[_loc4_]._arr[_loc11_].id,cnt:0};
            _loc3_[_loc4_]._arr[_loc11_] = {id:_loc14_,cnt:0};
            _loc7_ = _loc7_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc10_ = 0;
      var _loc6_;
      var _loc18_;
      var _loc21_;
      var _loc20_;
      var _loc8_;
      var _loc9_;
      var _loc5_;
      var _loc12_;
      var _loc19_;
      while(_loc10_ < _loc23_)
      {
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(this.botsXML_arr[_loc10_],"id","");
         _loc18_ = utils.xml.CXMLUtils.getAttributeAsBoolean(this.botsXML_arr[_loc10_],"walk",true);
         _loc21_ = utils.xml.CXMLUtils.getAttributeAsNumber(this.botsXML_arr[_loc10_],"nx",null);
         _loc20_ = utils.xml.CXMLUtils.getAttributeAsNumber(this.botsXML_arr[_loc10_],"ny",null);
         _loc8_ = false;
         if(_loc6_ != null && _loc6_ != "")
         {
            _loc4_ = 0;
            while(_loc4_ < _loc15_)
            {
               _loc9_ = _loc3_[_loc4_]._arr.length;
               _loc5_ = 0;
               while(_loc5_ < _loc9_)
               {
                  if(_loc3_[_loc4_]._arr[_loc5_].id == _loc6_)
                  {
                     _loc3_[_loc4_].cnt++;
                     _loc3_[_loc4_]._arr[_loc5_].cnt++;
                     _loc8_ = true;
                     break;
                  }
                  _loc5_ = _loc5_ + 1;
               }
               if(_loc8_)
               {
                  break;
               }
               _loc4_ = _loc4_ + 1;
            }
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < _loc15_)
            {
               if(_loc3_[_loc4_].cnt < _loc3_[_loc4_].num)
               {
                  _loc9_ = _loc3_[_loc4_]._arr.length;
                  if(_loc9_ != 0)
                  {
                     _loc12_ = Math.ceil(_loc3_[_loc4_].num / _loc9_);
                     _loc5_ = 0;
                     while(_loc5_ < _loc9_)
                     {
                        if(_loc3_[_loc4_]._arr[_loc5_].cnt < _loc12_)
                        {
                           _loc3_[_loc4_].cnt++;
                           _loc3_[_loc4_]._arr[_loc5_].cnt++;
                           _loc6_ = _loc3_[_loc4_]._arr[_loc5_].id;
                           _loc8_ = true;
                           break;
                        }
                        _loc5_ = _loc5_ + 1;
                     }
                     if(_loc8_)
                     {
                        break;
                     }
                  }
               }
               _loc4_ = _loc4_ + 1;
            }
         }
         if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == true)
         {
            _loc18_ = false;
         }
         if(_loc6_ != null && _loc6_ != "")
         {
            _loc22_ = this.objDataSet.getBittyData(_loc6_);
            _loc19_ = {x:_loc21_,y:_loc20_};
            _global.setTimeout(this,"initBot",1000 + 35 * _loc10_,_loc10_,_loc22_,_loc18_,_loc19_);
         }
         _loc10_ = _loc10_ + 1;
      }
      false;
      false;
      CLogger.trace("Zone::initBots: finished " + getTimer());
   }
   function initBot(__i, __data, __wk, __node)
   {
      if(__data == null)
      {
         return undefined;
      }
      var _loc2_ = this.attachMovie("bot_mc","bot" + __i + "_mc",this.BITTY_DEPTH + __i + 1,{data:__data});
      if(_loc2_ != null)
      {
         _loc2_.isWalker = __wk;
         _loc2_.isVisible = false;
         this.grid_mc.moveToNode(_loc2_,__node);
         this.bots_array.push(_loc2_);
      }
   }
   function activateBots(__flag)
   {
      var _loc3_ = this.bots_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.bots_array[_loc2_].setActive(__flag);
         _loc2_ = _loc2_ + 1;
      }
   }
   function initHenchman(__id)
   {
      CLogger.trace("Zone::initHenchman: ");
      var _loc2_ = this.objDataSet.getHenchmanData(__id);
      this.henchman_mc = this.attachMovie("henchman_mc","henchman_mc",this.HENCHMAN_DEPTH,{data:_loc2_});
      this.removeHenchman();
      this.initHunting();
   }
   function initHunting(Void)
   {
      CLogger.trace("Zone::initHunting: ");
      _global.clearTimeout(this.nHenchmanTime);
      this.nHenchmanTime = _global.setTimeout(this,"showHenchman",this.HENCHMAN_TIMEOUT * 1000);
   }
   function showHenchman(Void)
   {
      CLogger.trace("Zone::showHenchman: " + this.isActive);
      if(this.henchman_mc == null)
      {
         return undefined;
      }
      if(this.root.User.hasGem(this.sId) == true)
      {
         this.henchman_mc.removeMovieClip();
         return undefined;
      }
      if(this.henchman_mc.isVisible == true && this.henchman_mc.isHunter == true)
      {
         CLogger.trace("Henchman is already active and hunts");
         return undefined;
      }
      if(this.isActive == false)
      {
         this.initHunting();
         return undefined;
      }
      var _loc5_;
      var _loc2_;
      var _loc3_;
      var _loc4_;
      if(this.henchman_mc.node == null)
      {
         _loc5_ = 0;
         while(true)
         {
            _loc5_ = _loc5_ + 1;
            if(_loc5_ > 30)
            {
               this.initHunting();
               return undefined;
            }
            _loc2_ = this.grid_mc.getRandomNode({x:-100,y:-50},{x:this.screenWidth + 100,y:this.screenHeight + 50});
            _loc3_ = this.grid_mc.getCrdForNode(_loc2_);
            if(!(_loc2_ == null || _loc2_.path == false))
            {
               if(!(_loc3_.x >= 0 && _loc3_.x <= this.screenWidth && _loc3_.y >= 0 && _loc3_.y <= this.screenHeight))
               {
                  _loc4_ = this.grid_mc.pathFinder.getPath(_loc2_,this.bitty_mc.node);
                  if(_loc4_.length > 0)
                  {
                     this.grid_mc.moveToNode(this.henchman_mc,_loc2_);
                     break;
                  }
               }
            }
         }
      }
      this.henchmanStartHunting();
   }
   function henchmanStartHunting(Void)
   {
      CLogger.trace("Zone::henchmanStartHunting: ");
      this.henchman_mc.clearAllActions();
      this.henchman_mc.setActive(true);
      this.henchman_mc.isHunter = true;
      this.henchman_mc.show();
      this.henchman_mc.hunt();
   }
   function henchmanStopHunting(Void)
   {
      CLogger.trace("Zone::henchmanStopHunting: ");
      this.henchman_mc.stopWalking();
      this.henchman_mc.clearActions();
      this.henchman_mc.isHunter = false;
      this.henchman_mc.setActive(true);
      this.henchman_mc.walking();
   }
   function activateHenchman(__flag)
   {
      CLogger.trace("Zone::activateHenchman: " + __flag);
      if(this.henchman_mc == null)
      {
         return undefined;
      }
      if(__flag == true && this.henchman_mc._visible == false)
      {
         this.initHunting();
         return undefined;
      }
      this.henchman_mc.setActive(__flag);
      if(__flag == true)
      {
         if(this.henchman_mc.isHunter == true)
         {
            this.henchman_mc.hunt();
         }
         else
         {
            this.henchman_mc.walking();
         }
      }
      else
      {
         this.henchman_mc.stopWalking();
      }
   }
   function removeHenchman(__flag)
   {
      CLogger.trace("Zone::removeHenchman: " + this.henchman_mc.node.x + " " + this.henchman_mc.node.y);
      if(this.henchman_mc._visible == false)
      {
         return undefined;
      }
      this.henchman_mc.stopWalking();
      this.henchman_mc.clearAllActions();
      this.henchman_mc.isHunter = false;
      this.henchman_mc.isActive = false;
      this.henchman_mc.hide();
      this.henchman_mc._x = this.henchman_mc._y = 0;
      if(this.henchman_mc.node != null)
      {
         this.grid_mc.setNodeFree(this.henchman_mc.node);
         this.henchman_mc.node = null;
      }
      if(__flag == null)
      {
         this.henchman_mc.isVisible = false;
      }
   }
   function henchmanCatchBitty(Void)
   {
      CLogger.trace("Zone::henchmanCatchBitty:");
      this.bitty_mc.stopWalking();
      this.bitty_mc.setActive(false);
      this.henchman_mc.stopWalking();
      this.henchman_mc.setActive(false);
      this.henchman_mc.isHunter = false;
      var _loc2_ = this.root.User.getBalance();
      if(_loc2_ == 0)
      {
         this.henchmanFreesBitty(0);
      }
      else if(this.root.User.hasTalisman() == true)
      {
         this.popupMng_mc.openPopup("hoodwink",this.message_cl.getMsgById("hoodwink_out"),0,this,"showHoodwink",null,"showHoodwink");
         this.root.User.setTalisman(false);
         this.henchmanFreesBitty(0);
      }
      else
      {
         this.popupMng_mc.openFightPopUp(this);
      }
   }
   function fightIsOver(__clicks)
   {
      CLogger.trace("Zone::fightIsOver: " + __clicks);
      var _loc3_ = this.root.User.getBalance();
      var _loc2_ = 25 - Math.floor(__clicks / 5);
      _loc2_ = _loc2_ >= 10 ? _loc2_ : 10;
      _loc2_ = _loc3_ >= _loc2_ ? _loc2_ : _loc3_;
      var _loc4_ = this.message_cl.getMsgById("hench1",[]);
      if(_loc4_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc4_);
      }
      var _loc5_ = String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + this.bitty_mc.data.url;
      var _loc6_ = this.henchman_mc.getNewDirection({x:this.henchman_mc._x,y:this.henchman_mc._y},{x:this.bitty_mc._x,y:this.bitty_mc._y});
      this.popupMng_mc.openBlock();
      this.henchman_mc.showFight(_loc5_,_loc6_,_loc2_);
   }
   function henchmanFreesBitty(__loseMoney)
   {
      CLogger.trace("Zone::henchmanFreesBitty: " + __loseMoney);
      this.popupMng_mc.closeBlock();
      var _loc2_;
      if(__loseMoney > 0)
      {
         _loc2_ = this.message_cl.getMsgById("hench2",[]);
         if(_loc2_ != null)
         {
            this.root.toolBar_mc.showMessage(_loc2_);
         }
         if(this.root.User.findMilestone("3") == null)
         {
            this.popupMng_mc.openMilestonePopup("3",null,this,"setActive",true);
            this.root.User.addMilestone("3");
            return undefined;
         }
      }
      this.bitty_mc.setActive(true);
      this.henchmanStopHunting();
      this.initHunting();
   }
   function changeMoney(__n)
   {
      if(__n == undefined || __n == 0)
      {
         return undefined;
      }
      this.root.User.changeBalance(__n);
      if(__n > 0)
      {
         this.addCoin_sfx.playSound(1);
      }
   }
   function awardItem(__sid)
   {
      var _loc2_ = this.objDataSet.getStaffData(__sid);
      if(_loc2_ != undefined)
      {
         this.root.toolBar_mc.showMessage("Congratulations! You\'ve got the " + _loc2_.name);
         this.root.User.addItem(__sid,1);
         this.addItem_sfx.playSound(1);
      }
   }
   function initMap(Void)
   {
      CLogger.trace("Zone::initMap: ");
      this.sMap = this.root.User.getMap(this.sId);
      if(this.sMap != undefined)
      {
         this.root.toolBar_mc.map_mc.initMap(this.sId,this.sMap);
      }
   }
   function openPieceOfMap(__x, __y)
   {
      var _loc2_ = __y * 5 + __x;
      var _loc3_ = this.sMap.charAt(_loc2_);
      if(_loc3_ != undefined && _loc3_ == "0")
      {
         this.sMap = this.sMap.substr(0,_loc2_) + "1" + this.sMap.substr(_loc2_ + 1);
         this.root.User.setMap(this.sId,this.sMap);
         this.root.toolBar_mc.map_mc.refreshMap(this.sMap);
      }
   }
   function clickOnTalisman(__clip)
   {
      CLogger.trace("Zone::clickOnTalisman: " + __clip);
      var _loc7_ = __clip._parent;
      var _loc11_ = {x:_loc7_._x,y:_loc7_._y};
      this.localToGlobal(_loc11_);
      var _loc10_ = this.grid_mc.getNodeAtCrd(_loc11_);
      var _loc9_;
      var _loc8_;
      var _loc2_;
      if(Math.abs(this.bitty_mc.node.x - _loc10_.x) <= 1 && Math.abs(this.bitty_mc.node.y - _loc10_.y) <= 1)
      {
         this.activeObject(_loc7_);
      }
      else
      {
         _loc9_ = this.grid_mc.getFreeNeighborsForNode(_loc10_);
         _loc8_ = _loc9_.length;
         if(_loc8_ > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc8_)
            {
               this.bitty_mc.addEvent({node:_loc9_[_loc2_],owner:this,method:"activeObject",arg:[_loc7_]});
               _loc2_ = _loc2_ + 1;
            }
            this.bitty_mc.walkToNode(_loc10_);
         }
      }
   }
   function setVisibleArea(Void)
   {
      this.visibleArea_mc._x = this.bitty_mc._x - this.screenWidth / 2;
      this.visibleArea_mc._y = this.bitty_mc._y - this.screenHeight / 2;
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
      if(this.henchman_mc != null && this.henchman_mc.isActive == true)
      {
         this.checkIsVisible(this.henchman_mc);
      }
   }
   function checkIsVisible(__clip)
   {
      if(__clip == null)
      {
         return undefined;
      }
      if(this.visibleArea_mc.hitTest(__clip) == true)
      {
         if(__clip.isVisible != this.isActive)
         {
            __clip.isVisible = this.isActive;
         }
      }
      else if(__clip.isVisible != false)
      {
         __clip.isVisible = false;
      }
   }
   function createVisibleArea(Void)
   {
      this.createEmptyMovieClip("visibleArea_mc",this.CAMERA_DEPTH);
      this.visibleArea_mc._visible = false;
      this.visibleArea_mc.beginFill(0,100);
      this.visibleArea_mc.lineTo(this.screenWidth,0);
      this.visibleArea_mc.lineTo(this.screenWidth,this.screenHeight);
      this.visibleArea_mc.lineTo(0,this.screenHeight);
      this.visibleArea_mc.lineTo(0,0);
      this.visibleArea_mc.endFill();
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
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc4_ == false)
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
}
