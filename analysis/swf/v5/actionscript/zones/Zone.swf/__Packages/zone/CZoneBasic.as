class zone.CZoneBasic extends CWalkScreen
{
   var BITTY_DEPTH;
   var CAMERA_DEPTH;
   var HENCHMAN_TIMEOUT;
   var LAYOUT_DEPTH;
   var MAX_GRID_DEPTH;
   var OBJECT_DEPTH;
   var PATH_ZONE;
   var SOUNDS_DEPTH;
   var VERSION_XML;
   var _DataMng;
   var _parent;
   var access_array;
   var activateBots;
   var activeNodes_array;
   var activeObjs_array;
   var addSFXSound;
   var attachMovie;
   var bat_distraction;
   var bittyStartNode;
   var bitty_mc;
   var blnBeachSound;
   var blnHighTide;
   var blnJungleSound;
   var blnPineappleAsg;
   var bots_array;
   var btmObjectsCnt;
   var cars_array;
   var coconutTrees_arr;
   var coinInWell_sfx;
   var collect_key_sfx;
   var createEmptyMovieClip;
   var createGrid;
   var cross_array;
   var digging_sfx;
   var dirtremove_sfx;
   var dirtremoveall_sfx;
   var env_sfx;
   var ft_distraction;
   var gate_mc;
   var getDepth;
   var getStartNode;
   var globalToLocal;
   var grid_mc;
   var halfHeight;
   var halfWidth;
   var henchmen_array;
   var hoodwink_sfx;
   var initActiveObjects;
   var initWizard;
   var isActive;
   var isPerilPaused;
   var isVisible;
   var jumpToNode;
   var layoutHeight;
   var layoutWidth;
   var layout_mc;
   var loadBittyByte;
   var loading_array;
   var message_cl;
   var music_mc;
   var nHenchmanTime;
   var natives_array;
   var oParams;
   var objHint_arr;
   var objLoadedNum;
   var objects_array;
   var onEnterFrame;
   var onEnterScreen;
   var onMouseRelease;
   var oyster_sfx;
   var perilController_mc;
   var popupMng_mc;
   var portals_array;
   var pull_sfx;
   var race;
   var raceController_mc;
   var reject_184a_sfx;
   var reject_185a_sfx;
   var reject_186a_sfx;
   var reject_187a_sfx;
   var root;
   var runEvent;
   var sFromZone;
   var sId;
   var sPartZone;
   var sType;
   var sZone;
   var screenHeight;
   var screenWidth;
   var setBittyActions;
   var setSoundFXVolume;
   var setWalkArea;
   var soundsFX_array;
   var talisman_mc;
   var topObjectsCnt;
   var user_cls;
   var visibleArea_mc;
   var wormCoinDis_mc;
   var xmlData;
   var VERSION = "5.0.01";
   var RACE_CONTROLLER_DEPTH = 320;
   var RACE_HITAREA_DEPTH = 340;
   var HENCHMAN_DEPTH = 480;
   var TOP_OBJECTS_DEPTH = 0;
   var SHOW_ZONE_TIMEOUT = 1000;
   var visibleAreaWidth = 900;
   var visibleAreaHeight = 650;
   function CZoneBasic()
   {
      super();
      this.sType = "zone";
      this.HENCHMAN_TIMEOUT = 120;
      this.nHenchmanTime = 0;
      this.loading_array = new Array();
      this.portals_array = new Array();
      this.natives_array = new Array();
      this.cars_array = new Array();
      this.henchmen_array = new Array();
      this.coconutTrees_arr = new Array();
      this.blnPineappleAsg = false;
      this.blnBeachSound = false;
      this.blnJungleSound = false;
      this.blnHighTide = false;
      this.objLoadedNum = 0;
   }
   function init(Void)
   {
      this._parent.transition_sfx.stopSound();
      this.createVisibleArea();
      if(this.sId == "city" || this.sId == "lava" || this.sId == "space" || this.sId == "underwater")
      {
         this.initTalisman();
      }
      this.initBots();
      if(this.sId == "island")
      {
         this.initNatives(utils.xml.CXMLUtils.findChildByName(this.xmlData,"natives",true));
         this.root.toolBar_mc.showCoconut(true);
      }
      else
      {
         this.root.toolBar_mc.showCoconut(false);
      }
      this.initHenchman(utils.xml.CXMLUtils.findChildByName(this.xmlData,"henchman",true));
      this.initWizard(utils.xml.CXMLUtils.findChildByName(this.xmlData,"wizard",true));
      this.initActiveObjects();
      var _loc4_;
      var _loc3_;
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         this.loadBittyByte(this.user_cls.getBittyByte());
         if(this.sId == "racer")
         {
            this.initRacingEngine();
         }
         if(this.sFromZone != null)
         {
            _loc4_ = this.getPortalByName(this.sFromZone,this.sPartZone);
            _global.setTimeout(_loc4_.container_mc,"enterZone",700);
         }
         else
         {
            this.jumpToNode(this.bittyStartNode);
            this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
            _global.setTimeout(this,"enterZone",1100);
         }
         _global.setTimeout(this,"dispatchPlayersNode",800,this.bitty_mc);
         _loc3_ = this._DataMng.getMusicData(this.sId);
         if(_loc3_ != null)
         {
            this.music_mc.init(_loc3_.url);
         }
         this.initSounds();
         this.initMap();
         this.onEnterScreen();
      }
      _global.setTimeout(this._parent,"initialized",1000);
   }
   function initSounds(Void)
   {
      super.initSounds();
      switch(this.sId)
      {
         case "city":
            break;
         case "space":
            this.attachMovie("soundfx_mc","digging_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.digging_sfx.init("digging");
            this.addSFXSound(this.digging_sfx);
            break;
         case "lava":
            this.attachMovie("soundfx_mc","digging_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.digging_sfx.init("digging");
            this.addSFXSound(this.digging_sfx);
            break;
         case "underwater":
            this.attachMovie("soundfx_mc","pull_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.pull_sfx.init("pull");
            this.addSFXSound(this.pull_sfx);
            this.attachMovie("soundfx_mc","oyster_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.oyster_sfx.init("oyster");
            this.addSFXSound(this.oyster_sfx);
            break;
         case "island":
            this.attachMovie("soundfx_mc","reject_184a_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.reject_184a_sfx.init("184a_reject");
            this.addSFXSound(this.reject_184a_sfx);
            this.attachMovie("soundfx_mc","reject_185a_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.reject_185a_sfx.init("185a_reject");
            this.addSFXSound(this.reject_185a_sfx);
            this.attachMovie("soundfx_mc","reject_186a_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.reject_186a_sfx.init("186a_reject");
            this.addSFXSound(this.reject_186a_sfx);
            this.attachMovie("soundfx_mc","reject_187a_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.reject_187a_sfx.init("187a_reject");
            this.addSFXSound(this.reject_187a_sfx);
            this.attachMovie("soundfx_mc","collect_key_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.collect_key_sfx.init("collect_key");
            this.addSFXSound(this.collect_key_sfx);
            break;
         case "racer":
      }
      this.attachMovie("soundfx_mc","env_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.env_sfx.init("env_" + this.sId);
      this.addSFXSound(this.env_sfx);
      if(this.user_cls.getMusicVolume() == 0)
      {
         this.env_sfx.playSound(10000);
      }
      this.attachMovie("soundfx_mc","hoodwink_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.hoodwink_sfx.init("hoodwink");
      this.addSFXSound(this.hoodwink_sfx);
      this.attachMovie("soundfx_mc","coinInWell_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.coinInWell_sfx.init("coin_well");
      this.addSFXSound(this.coinInWell_sfx);
      this.attachMovie("soundfx_mc","dirtremove_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.dirtremove_sfx.init("dirt_remove");
      this.addSFXSound(this.dirtremoveall_sfx);
      this.attachMovie("soundfx_mc","dirtremoveall_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
      this.dirtremoveall_sfx.init("dirt_removeall");
      this.addSFXSound(this.dirtremove_sfx);
   }
   function initTalisman(Void)
   {
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"talisman",true);
      if(_loc9_ == null || this.talisman_mc == null)
      {
         return undefined;
      }
      var _loc3_ = String(_loc9_.attributes.location).split(",");
      var _loc5_;
      var _loc4_;
      var _loc2_ = 0;
      var _loc6_;
      while(_loc2_ < _loc3_.length)
      {
         _loc6_ = Math.floor(Math.random() * _loc3_.length);
         _loc5_ = _loc3_[_loc6_].split(":");
         _loc4_ = this.grid_mc.getNodeAt({x:parseInt(_loc5_[0]),y:parseInt(_loc5_[1])});
         if(_loc4_ != null && _loc4_.busy == false)
         {
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      this.grid_mc.moveToNode(this.talisman_mc,_loc4_);
   }
   function initHint(__obj, __type, __kind)
   {
      var _loc4_;
      switch(__type)
      {
         case "distraction":
            this.initDistractionHint(__obj,__kind);
            return undefined;
         case "cleaning":
            __obj.container_mc._btn.addHint(this.message_cl.getMsgById(__kind));
            break;
         case "game-room":
            _loc4_ = this.message_cl.getMsgById("gr_" + __kind);
            break;
         case "hall":
            _loc4_ = this.message_cl.getMsgById("hall_" + __kind);
            break;
         case "game":
            _loc4_ = __kind != 9 ? this.message_cl.getMsgById("game_" + __kind) : this.message_cl.getMsgById("gr_mah_jongg");
            break;
         case "station":
            _loc4_ = this.message_cl.getMsgById("station");
            break;
         case "mart":
            if(__kind == "36" && !this.user_cls.hasGem(this.sId))
            {
               _loc4_ = this.message_cl.getMsgById("mart_lock");
            }
            else
            {
               _loc4_ = this.message_cl.getMsgById("mart_" + __kind);
            }
      }
      if(_loc4_ == null)
      {
         return undefined;
      }
      __obj.sObjectName = _loc4_;
      var _loc7_ = __obj.container_mc.door_btn;
      _loc7_.addHint(_loc4_);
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
      var _loc7_;
      var _loc5_;
      var _loc6_;
      switch(__kind)
      {
         case "fossilcollector":
            __obj.container_mc._btn.addHint(this.message_cl.getMsgById("dis_fc_over"));
            return;
         case "laser_gun":
            __obj.container_mc._btn.addHint(this.message_cl.getMsgById("dis_lg_over"));
            return;
         case "sewer":
            _loc4_ = this.message_cl.getMsgById("dis_sg_over");
            __obj.container_mc.sewer_mc.hintMes = _loc4_;
            __obj.container_mc.sewer_mc._btn.addHint(_loc4_);
            return;
         case "oyster":
            _loc4_ = this.message_cl.getMsgById("dis_oy_over");
            __obj.container_mc.clam_mc.hintMes = _loc4_;
            __obj.container_mc.clam_mc._btn.addHint(_loc4_);
            return;
         case "organ":
            __obj.container_mc._btn.addHint(this.message_cl.getMsgById("dis_or_over"));
            return;
         case "whacamole":
            __obj.container_mc.whakamole_mc._btn.addHint(this.message_cl.getMsgById("dis_wm_over"));
            __obj.container_mc.hintMes = this.message_cl.getMsgById("dis_wm_hit");
            return;
         case "mystbutton":
            _loc4_ = this.message_cl.getMsgById("dis_mb_" + this.sId);
            __obj.container_mc._btn.addHint(_loc4_);
            __obj.container_mc.hintMes = _loc4_;
            return;
         case "fountainart":
            _loc4_ = this.message_cl.getMsgById("dis_lf_over");
            __obj.container_mc.greenBtn_mc._btn.addHint(_loc4_);
            __obj.container_mc.redBtn_mc._btn.addHint(_loc4_);
            __obj.container_mc.blueBtn_mc._btn.addHint(_loc4_);
            __obj.container_mc.purpleBtn_mc._btn.addHint(_loc4_);
            __obj.container_mc.brownBtn_mc._btn.addHint(_loc4_);
            return;
         case "bat":
            this.bat_distraction = __obj;
            _loc7_ = 150000;
            _global.setTimeout(this,"startFlayBat",_loc7_);
            return;
         case "fishing":
            _loc4_ = this.message_cl.getMsgById("dis_fishing");
            __obj.container_mc._btn.addHint(_loc4_);
            __obj.container_mc.hintMes = _loc4_;
            return;
         case "rc_car":
            _loc4_ = this.message_cl.getMsgById("dis_rccar_over");
            __obj.container_mc._btn.addHint(_loc4_);
            __obj.container_mc.hintMes = _loc4_;
            return;
         case "sphinx":
            _loc4_ = this.message_cl.getMsgById("dis_sphinx_over");
            __obj.container_mc.hintMes = _loc4_;
            __obj.container_mc.eyes_mc._btn.addHint(_loc4_);
            return;
         case "fteller":
            this.ft_distraction = __obj.container_mc;
            _loc5_ = this.user_cls.getRemovedObjectCount(this.sId,__obj.type,"fteller_item");
            _loc4_ = _loc5_ != 4 ? this.message_cl.getMsgById("dis_fteller_ad_over") : this.message_cl.getMsgById("dis_fteller_over");
            __obj.container_mc.hintMes = _loc4_;
            __obj.container_mc._btn.addHint(_loc4_);
            return;
         case "fteller_item":
            _loc4_ = this.message_cl.getMsgById("dis_fteller_item_pick_up");
            __obj.container_mc._btn.addHint(_loc4_);
            return;
         case "creepy":
            _loc4_ = this.message_cl.getMsgById("dis_creepy");
            __obj.container_mc._btn.addHint(_loc4_);
            __obj.container_mc.hintMes = _loc4_;
            return;
         case "dis_worm_coin":
            this.wormCoinDis_mc = __obj.container_mc;
            _loc4_ = this.message_cl.getMsgById("dis_worm_coin_ower");
            __obj.container_mc._btn.addHint(_loc4_);
            return;
         case "coin":
            if(this.sId == "night")
            {
               _loc4_ = this.message_cl.getMsgById("dis_worm_coin_ower");
               __obj.container_mc.addHint(_loc4_);
               __obj.container_mc.useHandCursor = false;
               __obj.container_mc.onRelease = utils.delegate.DelegateX.create(this,this.onCoinRelease);
            }
            return;
         case "flower":
            _loc4_ = this.message_cl.getMsgById("dis_flower_over");
            _loc6_ = this.message_cl.getMsgById("dis_flower_pick");
            __obj.container_mc._btn.addHint(_loc4_);
            __obj.container_mc.hintMes = _loc4_;
            __obj.container_mc.hintMesPick = _loc6_;
            return;
         default:
            _loc4_ = this.message_cl.getMsgById("dis_" + __kind + "_over");
            __obj.container_mc._btn.addHint(_loc4_);
            __obj.container_mc.hintMes = _loc4_;
            return;
      }
   }
   function onCoinRelease(Void)
   {
      this.onMouseRelease(this._parent._xmouse,this._parent._ymouse);
   }
   function initBots(Void)
   {
      var _loc22_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bots",true);
      var _loc18_ = utils.xml.CXMLUtils.findChildrenByName(_loc22_,"bot",true);
      var _loc21_ = _loc18_.length;
      if(_loc21_ == 0)
      {
         return undefined;
      }
      var _loc2_;
      if(this.sId == "city")
      {
         _loc2_ = new Array({r:"0",s:"*",p:80},{r:"1",s:"*",p:16},{r:"2",s:"*",p:4});
      }
      else if(this.sId == "island")
      {
         _loc2_ = new Array({r:"0",s:"2",p:80},{r:"1",s:"2",p:16},{r:"2",s:"2",p:4});
      }
      else if(this.sId == "night" || this.sId == "day")
      {
         _loc2_ = new Array({r:"0",s:"3",p:80},{r:"1",s:"3",p:16},{r:"2",s:"3",p:4});
      }
      else if(this.sId == "realm")
      {
         _loc2_ = new Array({r:"0",s:"4",p:80},{r:"1",s:"4",p:16},{r:"2",s:"4",p:4});
      }
      else if(this.sId == "green")
      {
         _loc2_ = new Array({r:"0",s:"5",p:80},{r:"1",s:"5",p:16},{r:"2",s:"5",p:4});
      }
      else
      {
         _loc2_ = new Array({r:"0",s:"1",p:80},{r:"1",s:"1",p:16},{r:"2",s:"1",p:4});
      }
      var _loc19_ = _loc2_.length;
      var _loc20_ = this.access_array.length;
      var _loc3_ = 0;
      var _loc12_;
      var _loc6_;
      var _loc5_;
      while(_loc3_ < _loc19_)
      {
         _loc2_[_loc3_].cnt = 0;
         _loc2_[_loc3_].num = Math.round(_loc21_ * _loc2_[_loc3_].p / 100);
         _loc12_ = this.access_array.slice();
         _loc2_[_loc3_]._arr = new Array();
         _loc2_[_loc3_].t_arr = new Array();
         _loc6_ = 0;
         while(_loc6_ < _loc20_)
         {
            _loc5_ = this._DataMng.getFunkeyData(_loc12_[_loc6_]);
            if(!_loc5_.mega && _loc5_.special == "0" && _loc2_[_loc3_].r == _loc5_.rarity)
            {
               if(_loc2_[_loc3_].s == "*" && _loc5_.series != "2.5" || _loc2_[_loc3_].s != "*" && _loc2_[_loc3_].s == _loc5_.series)
               {
                  _loc2_[_loc3_]._arr.push({id:_loc12_[_loc6_],cnt:0});
               }
            }
            _loc6_ = _loc6_ + 1;
         }
         _loc2_[_loc3_].max = Math.ceil(_loc2_[_loc3_].num / _loc2_[_loc3_]._arr.length);
         _loc3_ = _loc3_ + 1;
      }
      _loc6_ = 0;
      var _loc10_;
      var _loc17_;
      var _loc14_;
      var _loc13_;
      var _loc7_;
      var _loc11_;
      var _loc9_;
      var _loc8_;
      var _loc4_;
      while(_loc6_ < _loc21_)
      {
         _loc10_ = utils.xml.CXMLUtils.getAttributeAsString(_loc18_[_loc6_],"id","");
         _loc17_ = utils.xml.CXMLUtils.getAttributeAsBoolean(_loc18_[_loc6_],"walk",true);
         _loc14_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc18_[_loc6_],"nx",null);
         _loc13_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc18_[_loc6_],"ny",null);
         _loc7_ = false;
         if(_loc10_ != null && _loc10_ != "")
         {
            _loc3_ = 0;
            while(_loc3_ < _loc19_)
            {
               _loc11_ = _loc2_[_loc3_]._arr.length;
               _loc9_ = 0;
               while(_loc9_ < _loc11_)
               {
                  if(_loc2_[_loc3_]._arr[_loc9_].id == _loc10_)
                  {
                     _loc2_[_loc3_].cnt++;
                     _loc2_[_loc3_]._arr[_loc9_].cnt++;
                     _loc7_ = true;
                     break;
                  }
                  _loc9_ = _loc9_ + 1;
               }
               if(_loc7_)
               {
                  break;
               }
               _loc3_ = _loc3_ + 1;
            }
            this.initBot(_loc6_,this._DataMng.getFunkeyData(_loc10_),_loc17_,{x:_loc14_,y:_loc13_},_loc18_[_loc6_]);
            if(!_loc7_)
            {
               _loc2_[0].cnt++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < _loc19_)
            {
               if(_loc2_[_loc3_].num > _loc2_[_loc3_].cnt && _loc2_[_loc3_]._arr.length > 0)
               {
                  if(_loc2_[_loc3_].t_arr.length == 0)
                  {
                     _loc2_[_loc3_].t_arr = _loc2_[_loc3_]._arr.slice();
                  }
                  _loc11_ = _loc2_[_loc3_]._arr.length;
                  _loc9_ = 0;
                  while(_loc9_ < _loc11_)
                  {
                     _loc8_ = Math.floor(Math.random() * _loc2_[_loc3_].t_arr.length);
                     _loc4_ = _loc2_[_loc3_].t_arr[_loc8_];
                     _loc2_[_loc3_].t_arr.splice(_loc8_,1);
                     if(_loc4_.cnt < _loc2_[_loc3_].max)
                     {
                        _loc2_[_loc3_].cnt++;
                        _loc4_.cnt++;
                        _loc7_ = true;
                        this.initBot(_loc6_,this._DataMng.getFunkeyData(_loc4_.id),_loc17_,{x:_loc14_,y:_loc13_});
                        break;
                     }
                     _loc9_ = _loc9_ + 1;
                  }
                  if(_loc7_)
                  {
                     break;
                  }
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         _loc6_ = _loc6_ + 1;
      }
   }
   function initBot(__i, __data, __wk, __node, __xml)
   {
      if(__data == null)
      {
         return undefined;
      }
      var _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(__xml,"type","");
      var _loc2_;
      var _loc4_;
      var _loc6_;
      if(_loc8_ == "trivia")
      {
         _loc2_ = this.attachMovie(_loc8_ + "Bot_mc","bot" + __i + "_mc",this.BITTY_DEPTH + __i + 1,{data:__data,type_str:_loc8_,role_str:utils.xml.CXMLUtils.getAttributeAsString(__xml,"role",""),function_str:utils.xml.CXMLUtils.getAttributeAsString(__xml,"function","")});
         _loc4_ = __xml.attributes.start;
         _loc6_ = !(_loc4_ != null && _loc4_ != "") ? this.grid_mc.getRandomNode({x:this.grid_mc._x,y:this.grid_mc._y},{x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height}) : this.getStartNode(__xml);
         this.grid_mc.moveToNode(_loc2_,_loc6_);
         _loc2_.dispatchNewNode();
         this.bots_array.push(_loc2_);
         this.setWalkArea(_loc2_,__xml);
         return undefined;
      }
      _loc2_ = this.attachMovie(_loc8_ + "bot_mc","bot" + __i + "_mc",this.BITTY_DEPTH + __i + 1,{data:__data});
      if(_loc2_ != null)
      {
         _loc2_.isWalker = __wk;
         _loc2_.isVisible = false;
         if(this.sId == "island")
         {
            _loc2_.nCoins = 1;
         }
         else if(this.sId == "city" || this.sId == "lava" || this.sId == "space" || this.sId == "underwater")
         {
            _loc2_.nCoins = 1;
         }
         this.grid_mc.moveToNode(_loc2_,__node);
         this.bots_array.push(_loc2_);
      }
   }
   function initMap(Void)
   {
      this.root.toolBar_mc.map_mc.initMap(this.sId,this.layoutWidth,this.layoutHeight);
   }
   function initNatives(xData)
   {
      if(xData == null)
      {
         return undefined;
      }
      this.natives_array = new Array();
      var _loc10_ = xData.childNodes.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc5_;
      var _loc6_;
      var _loc4_;
      while(_loc2_ < _loc10_)
      {
         _loc3_ = xData.childNodes[_loc2_];
         _loc5_ = this._DataMng.getFunkeyData(_loc3_.attributes.id);
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsBoolean(_loc3_,"walk",true);
         _loc4_ = this.attachMovie("native_mc","native" + _loc2_ + "_mc",this.HENCHMAN_DEPTH + 10 + _loc2_,{data:_loc5_});
         _loc4_.isVisible = false;
         this.grid_mc.moveToNode(_loc4_,{x:parseInt(_loc3_.attributes.nx),y:parseInt(_loc3_.attributes.ny)});
         _loc4_.isWalker = _loc6_;
         this.natives_array.push(_loc4_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function initHenchman(xNode)
   {
      var _loc10_ = xNode.attributes.id;
      if(xNode == null || _loc10_ == "")
      {
         return undefined;
      }
      var _loc5_ = this._DataMng.getFunkeyData(_loc10_);
      var _loc7_ = this.sId != "island" ? "henchman_mc" : "native_mc";
      this.henchmen_array = new Array();
      var _loc6_ = this.sId != "island" ? 1 : 2;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = this.attachMovie(_loc7_,"henchman" + _loc2_ + "_mc",this.HENCHMAN_DEPTH + _loc2_,{data:_loc5_});
         _loc3_.isHenchman = true;
         this.henchmen_array.push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      if(xNode.attributes.timeout != null)
      {
         this.HENCHMAN_TIMEOUT = parseInt(xNode.attributes.timeout);
      }
      var _loc11_;
      var _loc9_;
      if(xNode.attributes.start != null)
      {
         _loc11_ = String(xNode.attributes.start).split(":");
         _loc9_ = this.grid_mc.getNodeAt({x:_loc11_[0],y:_loc11_[1]});
         if(_loc9_ != null && !_loc9_.busy && _loc9_.path)
         {
            this.grid_mc.moveToNode(this.henchmen_array[0],_loc9_);
            this.henchmen_array[0].isHunter = false;
            this.henchmen_array[0].setActive(true);
            this.henchmen_array[0].walking();
         }
      }
      else
      {
         this.removeHenchman();
      }
      this.initHunting();
   }
   function initHunting(nT)
   {
      var _loc3_ = nT != null ? nT : this.HENCHMAN_TIMEOUT;
      _global.clearTimeout(this.nHenchmanTime);
      this.nHenchmanTime = _global.setTimeout(this,"showHenchman",_loc3_ * 1000);
   }
   function initRacingEngine(Void)
   {
      this.cars_array = new Array();
      this.race = new Race.Game.Game();
      var _loc12_ = new XML("<track Name=\"SpeedRacer Zone\" MiniMapPath=\"\" WorldPath=\"zones/srz_track.swf\" ><startGrid><startPos x=\"2373\" y=\"1599.5\" angle=\"225\"/></startGrid><tileMatrix defaultTileId=\"\" defaultGroupId = \"\" rows=\"100\" columns=\"100\"></tileMatrix><checkPoints/><infoPoints/><staticObjects><back/><front><object id=\"1\" x=\"100\" y=\"100\" depth=\"0\" scale=\"1\" type=\"Race.World.Objects.StaticObjects.Semaphore\"/></front></staticObjects><finishLine/></track>");
      _loc12_.ignoreWhite = true;
      this.race.Initialize(this,_loc12_,0,this.RACE_CONTROLLER_DEPTH);
      this.race.StartRace();
      this.perilController_mc = this.createEmptyMovieClip("perilController_mc",this.RACE_HITAREA_DEPTH + 1);
      this.raceController_mc = this.createEmptyMovieClip("raceController_mc",this.RACE_CONTROLLER_DEPTH);
      this.raceController_mc.race = this.race;
      this.raceController_mc.onEnterFrame = function()
      {
         this.race.ProcessFrame();
      };
      _global.setTimeout(this,"initRacerHitAreas",15000);
      var _loc11_ = this.attachMovie("car_mc","car0_mc",this.RACE_CONTROLLER_DEPTH + 2,{ord:0});
      _loc11_.loadAvatar(this.PATH_ZONE + "rc_car_1a.swf");
      _loc11_.setCheckPoints(new XML("<checkPoints><point angle=\"147\" speed=\"11\" order=\"0\" x=\"4705\" y=\"779\" /><point angle=\"147\" speed=\"10\" order=\"1\" x=\"3896\" y=\"383\" /><point speed=\"1\" order=\"2\" x=\"3827\" y=\"361\" /><point speed=\"1\" order=\"3\" x=\"3760\" y=\"343\" /><point speed=\"1\" order=\"4\" x=\"3688\" y=\"335\" /><point speed=\"5\" order=\"5\" x=\"3286\" y=\"311\" /><point angle=\"183\" speed=\"6\" order=\"6\" x=\"2797\" y=\"308\" /><point speed=\"1\" order=\"7\" x=\"2724\" y=\"313\" /><point speed=\"1\" order=\"8\" x=\"2653\" y=\"327\" /><point speed=\"1\" order=\"9\" x=\"2583\" y=\"342\" /><point speed=\"1\" order=\"10\" x=\"2514\" y=\"367\" /><point angle=\"225\" speed=\"27\" order=\"11\" x=\"610\" y=\"1291\" /><point speed=\"1\" order=\"12\" x=\"549\" y=\"1329\" /><point speed=\"1\" order=\"13\" x=\"494\" y=\"1376\" /><point speed=\"1\" order=\"14\" x=\"453\" y=\"1438\" /><point speed=\"1\" order=\"15\" x=\"433\" y=\"1509\" /><point angle=\"270\" speed=\"33\" order=\"16\" x=\"443\" y=\"4179\" /><point speed=\"1\" order=\"17\" x=\"463\" y=\"4250\" /><point speed=\"1\" order=\"18\" x=\"505\" y=\"4311\" /><point speed=\"1\" order=\"19\" x=\"560\" y=\"4360\" /><point speed=\"1\" order=\"20\" x=\"624\" y=\"4400\" /><point speed=\"1\" order=\"21\" x=\"687\" y=\"4437\" /><point speed=\"1\" order=\"22\" x=\"757\" y=\"4462\" /><point speed=\"1\" order=\"23\" x=\"828\" y=\"4486\" /><point speed=\"1\" order=\"24\" x=\"900\" y=\"4498\" /><point angle=\"0\" speed=\"17\" order=\"25\" x=\"2571\" y=\"4534\" /><point speed=\"1\" order=\"26\" x=\"2642\" y=\"4529\" /><point speed=\"1\" order=\"27\" x=\"2712\" y=\"4511\" /><point speed=\"1\" order=\"28\" x=\"2777\" y=\"4478\" /><point angle=\"45\" speed=\"14\" order=\"29\" x=\"3875\" y=\"3940\" /><point speed=\"1\" order=\"30\" x=\"3943\" y=\"3917\" /><point speed=\"1\" order=\"31\" x=\"4012\" y=\"3903\" /><point speed=\"1\" order=\"32\" x=\"4088\" y=\"3900\" /><point speed=\"1\" order=\"33\" x=\"4161\" y=\"3902\" /><point speed=\"1\" order=\"34\" x=\"4232\" y=\"3920\" /><point angle=\"327\" speed=\"7\" order=\"35\" x=\"4814\" y=\"4186\" /><point speed=\"1\" order=\"36\" x=\"4887\" y=\"4206\" /><point speed=\"1\" order=\"37\" x=\"4962\" y=\"4215\" /><point speed=\"1\" order=\"38\" x=\"5037\" y=\"4220\" /><point speed=\"1\" order=\"39\" x=\"5112\" y=\"4221\" /><point speed=\"1\" order=\"40\" x=\"5189\" y=\"4217\" /><point speed=\"1\" order=\"41\" x=\"5264\" y=\"4209\" /><point speed=\"1\" order=\"42\" x=\"5340\" y=\"4197\" /><point speed=\"1\" order=\"43\" x=\"5412\" y=\"4182\" /><point speed=\"1\" order=\"44\" x=\"5485\" y=\"4154\" /><point speed=\"1\" order=\"45\" x=\"5555\" y=\"4124\" /><point speed=\"1\" order=\"46\" x=\"5618\" y=\"4088\" /><point speed=\"1\" order=\"47\" x=\"5679\" y=\"4043\" /><point speed=\"1\" order=\"48\" x=\"5728\" y=\"3988\" /><point speed=\"1\" order=\"49\" x=\"5757\" y=\"3920\" /><point speed=\"1\" order=\"50\" x=\"5765\" y=\"3847\" /><point angle=\"90\" speed=\"33\" order=\"51\" x=\"5763\" y=\"1446\" /><point speed=\"1\" order=\"52\" x=\"5752\" y=\"1374\" /><point speed=\"1\" order=\"53\" x=\"5719\" y=\"1309\" /><point speed=\"1\" order=\"54\" x=\"5672\" y=\"1259\" /><point speed=\"1\" order=\"55\" x=\"5617\" y=\"1215\" /></checkPoints>")
      .firstChild);
      _loc11_.setStartPoint(0);
      this.cars_array.push(_loc11_);
      var _loc10_ = this.attachMovie("car_mc","car1_mc",this.RACE_CONTROLLER_DEPTH + 3,{ord:1});
      _loc10_.loadAvatar(this.PATH_ZONE + "rc_car_2a.swf");
      _loc10_.setCheckPoints(new XML("<checkPoints><point angle=\"147\" speed=\"11\" order=\"0\" x=\"4705\" y=\"779\" /><point angle=\"147\" speed=\"10\" order=\"1\" x=\"3896\" y=\"383\" /><point speed=\"1\" order=\"2\" x=\"3827\" y=\"361\" /><point speed=\"1\" order=\"3\" x=\"3760\" y=\"343\" /><point speed=\"1\" order=\"4\" x=\"3688\" y=\"335\" /><point speed=\"5\" order=\"5\" x=\"3286\" y=\"311\" /><point angle=\"183\" speed=\"6\" order=\"6\" x=\"2797\" y=\"308\" /><point speed=\"1\" order=\"7\" x=\"2724\" y=\"313\" /><point speed=\"1\" order=\"8\" x=\"2653\" y=\"327\" /><point speed=\"1\" order=\"9\" x=\"2583\" y=\"342\" /><point speed=\"1\" order=\"10\" x=\"2514\" y=\"367\" /><point angle=\"225\" speed=\"27\" order=\"11\" x=\"610\" y=\"1291\" /><point speed=\"1\" order=\"12\" x=\"549\" y=\"1329\" /><point speed=\"1\" order=\"13\" x=\"494\" y=\"1376\" /><point speed=\"1\" order=\"14\" x=\"453\" y=\"1438\" /><point speed=\"1\" order=\"15\" x=\"433\" y=\"1509\" /><point angle=\"270\" speed=\"33\" order=\"16\" x=\"443\" y=\"4179\" /><point speed=\"1\" order=\"17\" x=\"463\" y=\"4250\" /><point speed=\"1\" order=\"18\" x=\"505\" y=\"4311\" /><point speed=\"1\" order=\"19\" x=\"560\" y=\"4360\" /><point speed=\"1\" order=\"20\" x=\"624\" y=\"4400\" /><point speed=\"1\" order=\"21\" x=\"687\" y=\"4437\" /><point speed=\"1\" order=\"22\" x=\"757\" y=\"4462\" /><point speed=\"1\" order=\"23\" x=\"828\" y=\"4486\" /><point speed=\"1\" order=\"24\" x=\"900\" y=\"4498\" /><point angle=\"0\" speed=\"17\" order=\"25\" x=\"2571\" y=\"4534\" /><point speed=\"1\" order=\"26\" x=\"2642\" y=\"4529\" /><point speed=\"1\" order=\"27\" x=\"2712\" y=\"4511\" /><point speed=\"1\" order=\"28\" x=\"2777\" y=\"4478\" /><point angle=\"45\" speed=\"14\" order=\"29\" x=\"3875\" y=\"3940\" /><point speed=\"1\" order=\"30\" x=\"3943\" y=\"3917\" /><point speed=\"1\" order=\"31\" x=\"4012\" y=\"3903\" /><point speed=\"1\" order=\"32\" x=\"4088\" y=\"3900\" /><point speed=\"1\" order=\"33\" x=\"4161\" y=\"3902\" /><point speed=\"1\" order=\"34\" x=\"4232\" y=\"3920\" /><point angle=\"327\" speed=\"7\" order=\"35\" x=\"4814\" y=\"4186\" /><point speed=\"1\" order=\"36\" x=\"4887\" y=\"4206\" /><point speed=\"1\" order=\"37\" x=\"4962\" y=\"4215\" /><point speed=\"1\" order=\"38\" x=\"5037\" y=\"4220\" /><point speed=\"1\" order=\"39\" x=\"5112\" y=\"4221\" /><point speed=\"1\" order=\"40\" x=\"5189\" y=\"4217\" /><point speed=\"1\" order=\"41\" x=\"5264\" y=\"4209\" /><point speed=\"1\" order=\"42\" x=\"5340\" y=\"4197\" /><point speed=\"1\" order=\"43\" x=\"5412\" y=\"4182\" /><point speed=\"1\" order=\"44\" x=\"5485\" y=\"4154\" /><point speed=\"1\" order=\"45\" x=\"5555\" y=\"4124\" /><point speed=\"1\" order=\"46\" x=\"5618\" y=\"4088\" /><point speed=\"1\" order=\"47\" x=\"5679\" y=\"4043\" /><point speed=\"1\" order=\"48\" x=\"5728\" y=\"3988\" /><point speed=\"1\" order=\"49\" x=\"5757\" y=\"3920\" /><point speed=\"1\" order=\"50\" x=\"5765\" y=\"3847\" /><point angle=\"90\" speed=\"33\" order=\"51\" x=\"5763\" y=\"1446\" /><point speed=\"1\" order=\"52\" x=\"5752\" y=\"1374\" /><point speed=\"1\" order=\"53\" x=\"5719\" y=\"1309\" /><point speed=\"1\" order=\"54\" x=\"5672\" y=\"1259\" /><point speed=\"1\" order=\"55\" x=\"5617\" y=\"1215\" /></checkPoints>")
      .firstChild);
      _loc10_.setStartPoint(26);
      this.cars_array.push(_loc10_);
      var _loc9_ = this.attachMovie("car_mc","car2_mc",this.RACE_CONTROLLER_DEPTH + 4,{ord:2});
      _loc9_.loadAvatar(this.PATH_ZONE + "rc_car_1b.swf");
      _loc9_.setCheckPoints(new XML("<checkPoints><point angle=\"147\" speed=\"11\" order=\"0\" x=\"4652\" y=\"797\" /><point angle=\"147\" speed=\"10\" order=\"1\" x=\"3868\" y=\"412\" /><point speed=\"1\" order=\"2\" x=\"3800\" y=\"390\" /><point speed=\"1\" order=\"3\" x=\"3733\" y=\"372\" /><point speed=\"1\" order=\"4\" x=\"3661\" y=\"364\" /><point speed=\"6\" order=\"5\" x=\"3286\" y=\"336\" /><point angle=\"183\" speed=\"6\" order=\"6\" x=\"2811\" y=\"338\" /><point speed=\"1\" order=\"7\" x=\"2737\" y=\"343\" /><point speed=\"1\" order=\"8\" x=\"2666\" y=\"357\" /><point speed=\"1\" order=\"9\" x=\"2596\" y=\"373\" /><point speed=\"1\" order=\"10\" x=\"2527\" y=\"397\" /><point angle=\"225\" speed=\"23\" order=\"11\" x=\"696\" y=\"1298\" /><point speed=\"1\" order=\"12\" x=\"635\" y=\"1337\" /><point speed=\"1\" order=\"13\" x=\"580\" y=\"1384\" /><point speed=\"1\" order=\"14\" x=\"539\" y=\"1446\" /><point speed=\"1\" order=\"15\" x=\"519\" y=\"1517\" /><point angle=\"270\" speed=\"17\" order=\"16\" x=\"521\" y=\"2821\" /><point speed=\"1\" order=\"17\" x=\"530\" y=\"2893\" /><point speed=\"1\" order=\"18\" x=\"550\" y=\"2966\" /><point speed=\"1\" order=\"19\" x=\"586\" y=\"3036\" /><point speed=\"1\" order=\"20\" x=\"629\" y=\"3097\" /><point speed=\"1\" order=\"21\" x=\"682\" y=\"3155\" /><point speed=\"1\" order=\"22\" x=\"747\" y=\"3190\" /><point speed=\"1\" order=\"23\" x=\"813\" y=\"3226\" /><point speed=\"1\" order=\"24\" x=\"882\" y=\"3261\" /><point angle=\"327\" speed=\"11\" order=\"25\" x=\"1752\" y=\"3631\" /><point speed=\"1\" order=\"26\" x=\"1828\" y=\"3607\" /><point speed=\"1\" order=\"27\" x=\"1902\" y=\"3572\" /><point speed=\"1\" order=\"28\" x=\"1973\" y=\"3543\" /><point speed=\"1\" order=\"29\" x=\"2048\" y=\"3522\" /><point angle=\"0\" speed=\"14\" order=\"30\" x=\"3455\" y=\"3521\" /><point speed=\"1\" order=\"31\" x=\"3537\" y=\"3527\" /><point speed=\"1\" order=\"32\" x=\"3606\" y=\"3550\" /><point speed=\"1\" order=\"33\" x=\"3671\" y=\"3587\" /><point speed=\"1\" order=\"34\" x=\"3732\" y=\"3628\" /><point angle=\"327\" speed=\"11\" order=\"35\" x=\"4818\" y=\"4145\" /><point speed=\"1\" order=\"36\" x=\"4887\" y=\"4174\" /><point speed=\"1\" order=\"37\" x=\"4962\" y=\"4189\" /><point speed=\"1\" order=\"38\" x=\"5037\" y=\"4197\" /><point speed=\"1\" order=\"39\" x=\"5112\" y=\"4197\" /><point speed=\"1\" order=\"40\" x=\"5189\" y=\"4192\" /><point speed=\"1\" order=\"41\" x=\"5264\" y=\"4183\" /><point speed=\"1\" order=\"42\" x=\"5340\" y=\"4165\" /><point speed=\"1\" order=\"43\" x=\"5409\" y=\"4145\" /><point speed=\"1\" order=\"44\" x=\"5474\" y=\"4117\" /><point speed=\"1\" order=\"45\" x=\"5534\" y=\"4086\" /><point speed=\"1\" order=\"46\" x=\"5588\" y=\"4041\" /><point speed=\"1\" order=\"47\" x=\"5636\" y=\"3988\" /><point speed=\"1\" order=\"48\" x=\"5671\" y=\"3926\" /><point speed=\"1\" order=\"49\" x=\"5686\" y=\"3856\" /><point speed=\"1\" order=\"50\" x=\"5690\" y=\"3785\" /><point angle=\"90\" speed=\"33\" order=\"51\" x=\"5682\" y=\"1452\" /><point speed=\"1\" order=\"52\" x=\"5671\" y=\"1380\" /><point speed=\"1\" order=\"53\" x=\"5644\" y=\"1315\" /><point speed=\"1\" order=\"54\" x=\"5601\" y=\"1265\" /><point speed=\"1\" order=\"55\" x=\"5536\" y=\"1221\" /></checkPoints>")
      .firstChild);
      _loc9_.setStartPoint(5);
      this.cars_array.push(_loc9_);
      var _loc8_ = this.attachMovie("car_mc","car3_mc",this.RACE_CONTROLLER_DEPTH + 5,{ord:3});
      _loc8_.loadAvatar(this.PATH_ZONE + "rc_car_2b.swf");
      _loc8_.setCheckPoints(new XML("<checkPoints><point angle=\"147\" speed=\"13\" order=\"0\" x=\"4652\" y=\"797\" /><point angle=\"147\" speed=\"11\" order=\"1\" x=\"3868\" y=\"412\" /><point speed=\"1\" order=\"2\" x=\"3800\" y=\"390\" /><point speed=\"1\" order=\"3\" x=\"3733\" y=\"372\" /><point speed=\"1\" order=\"4\" x=\"3661\" y=\"364\" /><point speed=\"6\" order=\"5\" x=\"3286\" y=\"336\" /><point angle=\"183\" speed=\"6\" order=\"6\" x=\"2811\" y=\"338\" /><point speed=\"1\" order=\"7\" x=\"2737\" y=\"343\" /><point speed=\"1\" order=\"8\" x=\"2666\" y=\"357\" /><point speed=\"1\" order=\"9\" x=\"2596\" y=\"373\" /><point speed=\"1\" order=\"10\" x=\"2527\" y=\"397\" /><point angle=\"225\" speed=\"13\" order=\"11\" x=\"1813\" y=\"767\" /><point speed=\"1\" order=\"12\" x=\"1755\" y=\"821\" /><point speed=\"1\" order=\"13\" x=\"1703\" y=\"882\" /><point speed=\"1\" order=\"14\" x=\"1651\" y=\"946\" /><point speed=\"1\" order=\"15\" x=\"1604\" y=\"1010\" /><point speed=\"1\" order=\"16\" x=\"1556\" y=\"1082\" /><point speed=\"1\" order=\"17\" x=\"1525\" y=\"1158\" /><point speed=\"1\" order=\"18\" x=\"1505\" y=\"1240\" /><point speed=\"1\" order=\"19\" x=\"1492\" y=\"1324\" /><point speed=\"1\" order=\"20\" x=\"1505\" y=\"1411\" /><point speed=\"1\" order=\"21\" x=\"1528\" y=\"1485\" /><point speed=\"1\" order=\"22\" x=\"1579\" y=\"1542\" /><point speed=\"1\" order=\"23\" x=\"1637\" y=\"1584\" /><point speed=\"1\" order=\"24\" x=\"1692\" y=\"1626\" /><point angle=\"327\" speed=\"33\" order=\"25\" x=\"3480\" y=\"2499\" /><point speed=\"1\" order=\"26\" x=\"3539\" y=\"2543\" /><point speed=\"1\" order=\"27\" x=\"3588\" y=\"2600\" /><point speed=\"1\" order=\"28\" x=\"3609\" y=\"2673\" /><point speed=\"1\" order=\"29\" x=\"3612\" y=\"2744\" /><point angle=\"270\" speed=\"10\" order=\"30\" x=\"3605\" y=\"3402\" /><point speed=\"1\" order=\"31\" x=\"3609\" y=\"3473\" /><point speed=\"1\" order=\"32\" x=\"3621\" y=\"3541\" /><point speed=\"1\" order=\"33\" x=\"3672\" y=\"3589\" /><point speed=\"1\" order=\"34\" x=\"3729\" y=\"3631\" /><point angle=\"327\" speed=\"14\" order=\"35\" x=\"4818\" y=\"4145\" /><point speed=\"1\" order=\"36\" x=\"4887\" y=\"4174\" /><point speed=\"1\" order=\"37\" x=\"4962\" y=\"4189\" /><point speed=\"1\" order=\"38\" x=\"5037\" y=\"4197\" /><point speed=\"1\" order=\"39\" x=\"5112\" y=\"4197\" /><point speed=\"1\" order=\"40\" x=\"5189\" y=\"4192\" /><point speed=\"1\" order=\"41\" x=\"5264\" y=\"4183\" /><point speed=\"1\" order=\"42\" x=\"5340\" y=\"4165\" /><point speed=\"1\" order=\"43\" x=\"5409\" y=\"4145\" /><point speed=\"1\" order=\"44\" x=\"5474\" y=\"4117\" /><point speed=\"1\" order=\"45\" x=\"5534\" y=\"4086\" /><point speed=\"1\" order=\"46\" x=\"5588\" y=\"4041\" /><point speed=\"1\" order=\"47\" x=\"5636\" y=\"3988\" /><point speed=\"1\" order=\"48\" x=\"5671\" y=\"3926\" /><point speed=\"1\" order=\"49\" x=\"5686\" y=\"3856\" /><point speed=\"1\" order=\"50\" x=\"5690\" y=\"3785\" /><point angle=\"90\" speed=\"36\" order=\"51\" x=\"5682\" y=\"1452\" /><point speed=\"1\" order=\"52\" x=\"5671\" y=\"1380\" /><point speed=\"1\" order=\"53\" x=\"5644\" y=\"1315\" /><point speed=\"1\" order=\"54\" x=\"5601\" y=\"1265\" /><point speed=\"1\" order=\"55\" x=\"5536\" y=\"1221\" /></checkPoints>")
      .firstChild);
      _loc8_.setStartPoint(41);
      this.cars_array.push(_loc8_);
      this.isPerilPaused = false;
      _global.setTimeout(this,"startPerilCar",5000);
      var _loc6_ = new Array({x1:135,y1:39,x2:138,y2:44},{x1:81,y1:40,x2:84,y2:45},{x1:81,y1:134,x2:83,y2:138},{x1:203,y1:173,x2:205,y2:178},{x1:138,y1:215,x2:142,y2:220});
      this.cross_array = new Array();
      var _loc7_ = _loc6_.length;
      var _loc4_ = 0;
      var _loc5_;
      var _loc3_;
      while(_loc4_ < _loc7_)
      {
         _loc5_ = _loc6_[_loc4_].x1;
         while(_loc5_ <= _loc6_[_loc4_].x2)
         {
            _loc3_ = _loc6_[_loc4_].y1;
            while(_loc3_ <= _loc6_[_loc4_].y2)
            {
               this.cross_array[_loc5_ + ":" + _loc3_] = 1;
               _loc3_ = _loc3_ + 1;
            }
            _loc5_ = _loc5_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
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
      this.visibleArea_mc._x = (this.screenWidth - this.visibleAreaWidth) / 2;
      this.visibleArea_mc._y = (this.screenHeight - this.visibleAreaHeight) / 2;
   }
   function onShowScreen(Void)
   {
      super.onShowScreen();
      utils.storages.CStaticStorage.setData("ZONE_ID",this.sId);
   }
   function enterZone(Void)
   {
      this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("zn_" + this.sId)]));
      this.user_cls.updateDirtTimer();
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"ms",true);
      var _loc3_;
      if(_loc2_ != null && _loc2_.attributes.id != null)
      {
         _loc3_ = _loc2_.attributes.id;
         if(this.user_cls.findMilestone(_loc3_) == null)
         {
            this.popupMng_mc.openMilestonePopup(_loc3_);
         }
      }
   }
   function setData(xData)
   {
      this.sId = this.oParams.to;
      this.sFromZone = this.oParams.from;
      this.sPartZone = this.oParams.path;
      this.sZone = this.sId;
      this.xmlData = this.oParams.oZoneData._xFullData;
      delete this.onEnterFrame;
      this.VERSION_XML = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"version","");
      this.access_array = this.oParams.oZoneData.getAccess();
      this.loading_array = new Array();
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      this.loadLayout(_loc7_);
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(_loc7_,"grid",true);
      this.createGrid(_loc8_);
      this.MAX_GRID_DEPTH = this.grid_mc.getHighestDepth();
      this.TOP_OBJECTS_DEPTH = this.MAX_GRID_DEPTH + 1;
      this.loadObjects(utils.xml.CXMLUtils.findChildByName(this.xmlData,"objects",true));
      var _loc3_;
      var _loc6_;
      var _loc2_;
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         this.attachMovie("bitty_mc","bitty_mc",this.BITTY_DEPTH);
         _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
         this.bittyStartNode = {x:parseInt(_loc3_.attributes.x),y:parseInt(_loc3_.attributes.y)};
         _loc6_ = new Array();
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
      else
      {
         this.init();
      }
   }
   function setVisibleArea(__crd)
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
      if(this.sId == "island")
      {
         _loc3_ = this.natives_array.length;
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.checkIsVisible(this.natives_array[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
      }
      else
      {
         _loc3_ = this.henchmen_array.length;
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            if(this.henchmen_array[_loc2_].isActive == true)
            {
               this.checkIsVisible(this.henchmen_array[_loc2_]);
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function setActive(__flag)
   {
      if(this.isActive == __flag)
      {
         return undefined;
      }
      this.isActive = __flag;
      this.setBittyActions("rotateTo","stop");
      this.bitty_mc.setActive(this.isActive);
      this.bitty_mc.isVisible = this.isActive;
      this.activateHenchman(this.isActive);
      this.activateBots(this.isActive);
      if(this.sId == "racer")
      {
         if(this.isActive)
         {
            if(!this.bitty_mc.isOnCross)
            {
               this.startPerilCar();
            }
         }
         else
         {
            this.stopPerilCar();
         }
      }
      this.setVisibleArea({x:this.bitty_mc._x,y:this.bitty_mc._y});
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
         if(this.user_cls.getMusicVolume() == 0)
         {
            this.env_sfx.playSound(1000);
         }
         else
         {
            this.music_mc.startMusic();
         }
         this.initHunting();
      }
      else
      {
         this.env_sfx.stopSound();
         this.music_mc.setVolume(0);
      }
   }
   function setAnimationActiv(__bln)
   {
      this.activateBots(__bln);
      var _loc2_;
      if(__bln)
      {
         this.music_mc.startMusic();
         _loc2_ = this.root.User.getMusicVolume();
         if(_loc2_ > 0)
         {
            this.setSoundFXVolume(_loc2_);
         }
      }
      else
      {
         this.music_mc.setVolume(0);
         this.setSoundFXVolume(0);
      }
   }
   function getPortalByName(__name, __part)
   {
      if(__name == null || __name == "")
      {
         return undefined;
      }
      var _loc7_ = this.portals_array.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc7_)
      {
         _loc4_ = this.portals_array[_loc2_].kind;
         _loc3_ = this.portals_array[_loc2_].kind_1 != null ? this.portals_array[_loc2_].kind_1 : "";
         if(_loc4_ == __name)
         {
            if(__part == null || __part == _loc3_)
            {
               return this.portals_array[_loc2_];
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getAccessXML(Void)
   {
      return this.oParams.oZoneData._xAccess;
   }
   function loadLayout(__doc)
   {
      if(this.layout_mc == null)
      {
         this.layout_mc = this.attachMovie("zoneBG_mc","layout_mc",this.LAYOUT_DEPTH);
      }
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(__doc,"url","");
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(__doc,"path","");
      this.layoutHeight = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"h",null);
      this.layoutWidth = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"w",null);
      var _loc6_;
      var _loc8_;
      var _loc5_;
      var _loc7_;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false && _loc3_ != "")
      {
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"th",null);
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"tw",null);
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"vh",null);
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(__doc,"vw",null);
         this.layout_mc.init(this.PATH_ZONE + _loc3_,this.layoutWidth,this.layoutHeight,_loc8_,_loc6_,_loc7_,_loc5_);
      }
      else if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == true)
      {
         this.layout_mc.loadSolidLayout(_loc4_);
      }
      else
      {
         this.layout_mc.loadSolidLayout(this.PATH_ZONE + _loc4_);
      }
   }
   function loadObjects(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      this.objHint_arr = new Array();
      var _loc12_ = this.user_cls.getRemovedObjects(this.sId);
      if(_loc12_ == null)
      {
         _loc12_ = new Array();
      }
      var _loc13_ = _loc12_.length;
      this.portals_array = new Array();
      this.objects_array = new Array();
      this.activeObjs_array = new Array();
      this.blnHighTide = Math.random() * 5 <= 3;
      var _loc15_ = 0;
      var _loc14_ = __data.childNodes.length;
      var _loc3_ = 0;
      var _loc4_;
      var _loc7_;
      var _loc9_;
      var _loc8_;
      var _loc10_;
      var _loc5_;
      var _loc11_;
      while(_loc3_ < _loc14_)
      {
         if(__data.childNodes[_loc3_].nodeName == "object")
         {
            _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(__data.childNodes[_loc3_],"type","");
            _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(__data.childNodes[_loc3_],"kind","");
            if(!(this.sId == "racer" && _loc7_ == "enter_car"))
            {
               _loc9_ = __data.childNodes[_loc3_].attributes.name;
               _loc8_ = false;
               _loc10_ = true;
               _loc5_ = 0;
               while(_loc5_ < _loc13_)
               {
                  if(_loc12_[_loc5_].attributes.id == _loc9_)
                  {
                     _loc8_ = true;
                     break;
                  }
                  _loc5_ = _loc5_ + 1;
               }
               if(this.sId == "island" && !this.blnHighTide)
               {
                  if(__data.childNodes[_loc3_].attributes.type == "distraction" && __data.childNodes[_loc3_].attributes.kind == "hightide" || __data.childNodes[_loc3_].attributes.type == "decor" && __data.childNodes[_loc3_].attributes.name == "Coin Overlap")
                  {
                     _loc10_ = false;
                  }
               }
               if(!_loc8_ && _loc10_)
               {
                  _loc11_ = this.loadObject(__data.childNodes[_loc3_],_loc7_);
                  if(_loc4_ == "hall" || _loc4_ == "game-room" || _loc4_ == "game" || _loc4_ == "station" || _loc4_ == "mart" || _loc4_ == "portal" || _loc4_ == "distraction" || _loc4_ == "cleaning")
                  {
                     _global.setTimeout(this,"initHint",1000,_loc11_,_loc4_,_loc7_);
                  }
               }
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      return this.objects_array;
   }
   function loadObject(__data, __kind)
   {
      var _loc3_;
      if(__kind == "bat")
      {
         _loc3_ = this._parent.attachMovie("object_mc","object_" + this.objLoadedNum,this.getDepth() + 10,{xmlData:__data});
      }
      else
      {
         _loc3_ = this.attachMovie("object_mc","object_" + this.objLoadedNum,this.OBJECT_DEPTH + this.objLoadedNum,{xmlData:__data});
      }
      this.objLoadedNum++;
      var _loc5_;
      if(_loc3_ != null)
      {
         _loc3_.init();
         this.objects_array.push(_loc3_);
         if(_loc3_.isActive)
         {
            this.activeObjs_array.push(_loc3_);
         }
         if(_loc3_.type == "portal")
         {
            this.portals_array.push(_loc3_);
            if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
            {
               this.loading_array.push(_loc3_);
            }
            _loc3_.isVisible = true;
         }
         else if(_loc3_.type == "game-room")
         {
            _loc5_ = this._DataMng.getGameRoomData(_loc3_.kind)._xAccess;
            if(_loc5_ != null)
            {
               _loc3_.setAccess(_loc5_);
            }
         }
         else if(_loc3_.type == "distraction")
         {
            if(_loc3_.kind == "rc_car")
            {
               if(_loc3_.kind_1 != null)
               {
                  _global.setTimeout(_loc3_.container_mc,"gotoAndStop",5000,Math.floor(Number(_loc3_.kind_1) / 3));
               }
            }
            else if(_loc3_.kind == "coin" || _loc3_.kind_1 == "bottom")
            {
               this.btmObjectsCnt++;
               _loc3_.swapDepths(this.grid_mc.START_DEPTH + this.btmObjectsCnt);
            }
            else if(_loc3_.kind == "talisman")
            {
               if(this.user_cls.hasTalisman())
               {
                  _loc3_.removeMovieClip();
                  this.talisman_mc = null;
               }
               else
               {
                  this.talisman_mc = _loc3_;
               }
            }
         }
         else if(_loc3_.type == "decor" && _loc3_.kind.toLowerCase() == "top" || _loc3_.kind_1.toLowerCase() == "top")
         {
            this.topObjectsCnt++;
            _loc3_.swapDepths(this.TOP_OBJECTS_DEPTH + this.topObjectsCnt);
         }
      }
      if(this.sId == "island")
      {
         if(__data.attributes.type == "distraction" && __data.attributes.kind == "gate")
         {
            this.gate_mc = _loc3_;
         }
         if(__data.attributes.type == "distraction" && __data.attributes.kind == "coconuttree")
         {
            _loc3_.treeName = __data.attributes.name;
            this.coconutTrees_arr.push(_loc3_);
         }
      }
      return _loc3_;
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
         _global.setTimeout(this,"init",this.SHOW_ZONE_TIMEOUT);
         delete this.onEnterFrame;
      }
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
   function checkAccess(__id)
   {
      if(__id == null || __id == "")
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
   function checkAccesToPath(__object)
   {
      var _loc2_ = __object.kind.split("_")[1];
      var _loc3_ = this.user_cls.findItem(_loc2_);
      var _loc5_;
      var _loc4_;
      if(_loc3_ == null)
      {
         _loc5_ = "key_click_" + _loc2_;
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById(_loc5_));
         _loc4_ = this["reject_" + _loc2_ + "_sfx"];
         _loc4_.playSound(1);
         return false;
      }
      return true;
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
   function dispatchPlayersNode(__funkey)
   {
      if(!this.isVisible)
      {
         return undefined;
      }
      var _loc3_ = this.bitty_mc.node;
      if(this.isActive && this.henchmen_array.length > 0)
      {
         this.checkHenchmanCatchBitty(_loc3_);
      }
      var _loc5_;
      var _loc2_;
      var _loc4_;
      var _loc6_;
      var _loc7_;
      if(!__funkey.isBot)
      {
         this.setVisibleArea({x:this.bitty_mc._x,y:this.bitty_mc._y});
         if(this.isActive)
         {
            if(this.henchmen_array.length > 0)
            {
               _loc5_ = this.henchmen_array.length;
               _loc2_ = 0;
               while(_loc2_ < _loc5_)
               {
                  if(this.henchmen_array[_loc2_].isActive == true && this.henchmen_array[_loc2_].isHunter == true)
                  {
                     this.henchmen_array[_loc2_].hunt(_loc3_);
                  }
                  _loc2_ = _loc2_ + 1;
               }
            }
            _loc5_ = this.activeNodes_array.length;
            _loc2_ = _loc5_ - 1;
            while(_loc2_ >= 0)
            {
               if(this.activeNodes_array[_loc2_] == null)
               {
                  this.activeNodes_array.splice(_loc2_,1);
               }
               else if(this.activeNodes_array[_loc2_].node.x == _loc3_.x && this.activeNodes_array[_loc2_].node.y == _loc3_.y)
               {
                  _loc4_ = this.activeNodes_array[_loc2_];
                  this.activeNodes_array.splice(_loc2_,1);
                  this.runEvent(_loc4_);
               }
               _loc2_ = _loc2_ - 1;
            }
         }
         _loc6_ = this.grid_mc.getCrdForNode(_loc3_);
         this.globalToLocal(_loc6_);
         this.root.toolBar_mc.map_mc.setCoordinates(_loc6_.x,_loc6_.y);
         _loc7_ = {x:400,y:300};
         this.globalToLocal(_loc7_);
         this.layout_mc.setViewPoint(_loc7_.x,_loc7_.y);
         if(this.sId == "racer" && this.isPerilPaused)
         {
            if(this.cross_array[_loc3_.x + ":" + _loc3_.y] == null)
            {
               this.bitty_mc.isOnCross = false;
               if(this.popupMng_mc.getPopupByType("fight") == null)
               {
                  this.startPerilCar();
               }
            }
         }
      }
   }
   function dispatchPlayersNextNode(__n)
   {
      if(this.sId == "racer" && !this.isPerilPaused)
      {
         if(this.cross_array[__n.x + ":" + __n.y] != null)
         {
            this.bitty_mc.isOnCross = true;
            this.perilController_mc.onEnterFrame = function()
            {
               var _loc2_ = 0;
               while(_loc2_ < this._parent.cars_array.length)
               {
                  if(this._parent.cars_array[_loc2_].isVisible)
                  {
                     return undefined;
                  }
                  _loc2_ = _loc2_ + 1;
               }
               this._parent.stopPerilCar();
               this.onEnterFrame = null;
            };
         }
      }
   }
   function initRacerHitAreas(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.bots_array.length)
      {
         this.race.addBot(this.bots_array[_loc2_],_loc2_ + 1);
         _loc2_ = _loc2_ + 1;
      }
   }
   function stopPerilCar(Void)
   {
      this.isPerilPaused = true;
      var _loc2_ = 0;
      while(_loc2_ < this.cars_array.length)
      {
         this.cars_array[_loc2_].stopCar();
         _loc2_ = _loc2_ + 1;
      }
   }
   function startPerilCar(Void)
   {
      if(!this.isActive)
      {
         return undefined;
      }
      this.isPerilPaused = false;
      var _loc2_ = 0;
      while(_loc2_ < this.cars_array.length)
      {
         this.cars_array[_loc2_]._visible = true;
         this.cars_array[_loc2_].startCar();
         _loc2_ = _loc2_ + 1;
      }
   }
   function setFlag(__flag, __newValue)
   {
      __flag = __newValue;
      return __flag;
   }
   function activateHenchman(__flag)
   {
   }
   function checkHenchmanCatchBitty(__n)
   {
   }
   function removeHenchman(__h)
   {
   }
}
