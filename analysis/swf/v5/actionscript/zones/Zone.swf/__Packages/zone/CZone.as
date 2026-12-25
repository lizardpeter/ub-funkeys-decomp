class zone.CZone extends zone.CZoneBasic
{
   var MAX_GRID_DEPTH;
   var PATH_ZONE;
   var RACE_CONTROLLER_DEPTH;
   var SHIFT_STEPS;
   var SOUNDS_DEPTH;
   var _DataMng;
   var activeNodes_array;
   var activeObject;
   var addCoin_sfx;
   var addSFXSound;
   var attachMovie;
   var awardItem;
   var bat_distraction;
   var bitty_mc;
   var bots_array;
   var car;
   var changeBalance;
   var checkAccesToPath;
   var checkIsVisible;
   var coinInWell_sfx;
   var collect_key_sfx;
   var createEmptyMovieClip;
   var digging_sfx;
   var dirtremove_sfx;
   var dirtremoveall_sfx;
   var dispatchPlayersNode;
   var env_sfx;
   var fc_distraction;
   var fossil_cnt;
   var ft_distraction;
   var getNextHighestDepth;
   var getmoney_mc;
   var globalToLocal;
   var grid_mc;
   var henchman_mc;
   var henchmen_array;
   var hoodwink_sfx;
   var initHunting;
   var isActive;
   var isVisible;
   var jumpToNode;
   var laser_cnt;
   var layout_mc;
   var lg_distraction;
   var localToGlobal;
   var message_cl;
   var music_mc;
   var nHenchmanTime;
   var nLoseCoins;
   var natives_array;
   var onMouseRelease;
   var oyster_sfx;
   var pearl_cnt;
   var perilCar;
   var popupMng_mc;
   var pull_sfx;
   var race;
   var rccar_mc;
   var rccar_popup;
   var removeObject;
   var root;
   var runEvent;
   var sId;
   var screenHeight;
   var screenWidth;
   var setActive;
   var setBittyActions;
   var setVisibleArea;
   var shiftScreen;
   var soundsFX_array;
   var startWCDis_bln;
   var steal_sfx;
   var stopPerilCar;
   var user_cls;
   var wam_cnt;
   var wormCoinDis_mc;
   function CZone()
   {
      super();
      this.SHIFT_STEPS = 5;
      this.fossil_cnt = 0;
      this.laser_cnt = 0;
      this.wam_cnt = 0;
      this.pearl_cnt = 0;
      this.startWCDis_bln = false;
   }
   function clickBridge(__object)
   {
      if(!this.checkAccesToPath(__object) || !this.bitty_mc.isActive)
      {
         return undefined;
      }
      var _loc6_ = __object.kind.split("_")[1];
      var _loc7_ = "key_ac_click_" + _loc6_;
      this.root.toolBar_mc.showMessage(this.message_cl.getMsgById(_loc7_));
      this.henchmanStopHunting();
      var _loc5_;
      var _loc4_;
      if(!this.user_cls.getActivityBridge(this.sId,__object.kind))
      {
         _loc5_ = __object.owner != "zone" ? __object.owner : this;
         _loc4_ = __object.path_node;
         if(this.grid_mc.isNodeFree(_loc4_))
         {
            _global.setTimeout(this.bitty_mc,"walkToNodeAsGhost",500,_loc4_);
            _global.setTimeout(this.bitty_mc,"addEvent",501,{node:_loc4_,owner:_loc5_,method:__object.fun,arg:[__object.atr]});
         }
         else if(_loc4_.x == this.bitty_mc.node.x && _loc4_.y == this.bitty_mc.node.y)
         {
            _loc5_[__object.fun](__object.atr);
         }
         __object.container_mc.activeBridge(true);
         this.popupMng_mc.openBlock();
         this.user_cls.setActivityBridge(this.sId,__object.kind,true);
      }
   }
   function takeKey(__object)
   {
      this.collect_key_sfx.playSound(1);
      var _loc2_ = __object.kind.split("_")[1];
      var _loc3_ = this.message_cl.getMsgById("key_take_" + _loc2_);
      if(_loc2_ != "187a")
      {
         this.henchmanContinueHunting();
         this.popupMng_mc.closeBlock();
      }
      this.popupMng_mc.openPopup("small",_loc3_,0,this,"tmp",true);
   }
   function activeCleaningObjectAfterMilestone(__obj)
   {
      this.setActive(true);
      this.activeCleaningObjects(__obj);
   }
   function activeCleaningObjects(__obj, __rotation, __setDLevel)
   {
      if(__obj.targer_node.x != this.bitty_mc.node.x || __obj.targer_node.y != this.bitty_mc.node.y)
      {
         return undefined;
      }
      var _loc4_;
      if(this.bitty_mc.data.special != "0")
      {
         _loc4_ = this.message_cl.getMsgById("sc_access_" + this.bitty_mc.data.id);
         this.root.toolBar_mc.showMessage(_loc4_);
         return undefined;
      }
      if(this.user_cls.findMilestone("17") == null)
      {
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById(__obj.kind + "_ad"));
         return undefined;
      }
      if(__rotation != null)
      {
         this.bitty_mc.rotate(__rotation);
      }
      var _loc3_ = this.user_cls.getCleaning(__obj.kind).attributes.time;
      var _loc8_ = _loc3_ != null ? Number(_loc3_) : 0;
      var _loc5_ = Number(this._DataMng.getParams("clean_timeout"));
      var _loc6_ = this.user_cls.getTimeAsMinutes(new Date());
      if(_loc3_ != null && _loc8_ + _loc5_ > _loc6_)
      {
         this.root.toolBar_mc.showMessage(this.message_cl.getMsgById(__obj.kind + "_ad"));
         return undefined;
      }
      this.henchmanStopHunting();
      var _loc9_ = this.user_cls.getDirtLevel();
      _loc4_ = this.message_cl.getMsgById(__obj.kind + "_click");
      if(_loc4_ != "" && _loc4_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc4_);
      }
      __obj.container_mc.startCleaning(this.bitty_mc.data.url,String(utils.storages.CStaticStorage.getData("PATH_BITTY","")),_loc9_,__rotation,this.bitty_mc.data.special != "0" ? this.bitty_mc.data.url : this.bitty_mc.sDirt5_url);
      __obj.container_mc._btn._enabled = false;
      __obj.container_mc._btn._visible = false;
      this.user_cls.addDistractionStats(__obj.kind,true);
      this.user_cls.setCleaning(__obj.kind);
      this.user_cls.setDirtLevel(0);
   }
   function endCleaning(__obj)
   {
      var _loc3_;
      if(this.isActive)
      {
         this.henchmanContinueHunting();
         _loc3_ = this.message_cl.getMsgById(__obj.kind + "_after");
         this.root.toolBar_mc.showMessage(_loc3_);
         this.user_cls.getDirtLevel() != 0 ? this.dirtremove_sfx.playSound(1) : this.dirtremoveall_sfx.playSound(1);
      }
      __obj.container_mc._btn._visible = true;
      __obj.container_mc._btn._enabled = true;
   }
   function activeDistractionObjects(__obj, __rotation, __color)
   {
      CLogger.trace("Zone::activeDistractionObjects: " + __obj.kind + " | " + __obj);
      if(__obj.kind.toString().split("_")[0] == "bridge")
      {
         if(!this.checkAccesToPath(__obj))
         {
            return undefined;
         }
         this.bitty_mc.setActive(false);
         __obj.container_mc.enterCave();
         this.user_cls.setActivityBridge(this.sId,__obj.kind,true);
         return undefined;
      }
      var _loc5_;
      var _loc9_;
      var _loc7_;
      var _loc11_;
      var _loc13_;
      var _loc10_;
      var _loc4_;
      var _loc8_;
      switch(__obj.kind)
      {
         case "sewer":
            this.setBittyActions("rotateTo","right_down");
            if(this.user_cls.getBalance() >= 1)
            {
               _loc5_ = false;
               if(Math.floor(Math.random() * 10) == 0)
               {
                  _loc5_ = this.user_cls.findItem("152a") == null;
               }
               __obj.container_mc.startAnimation(_loc5_);
               this.coinInWell_sfx.playSound(1);
               this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_sg_wish"));
               this.changeBalance(-1,"coins");
            }
            else
            {
               this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_sg_wish_no"));
            }
            return;
         case "moneytree":
            this.setBittyActions("rotateTo","stop");
            _loc9_ = String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + (!(this.bitty_mc.nDirtLevel < 5 || Number(this.bitty_mc.data.special) > 0) ? this.bitty_mc.sDirt5_url : this.bitty_mc.data.url);
            __obj.container_mc.shakeTree(_loc9_);
            return;
         case "fountainart":
            this.setBittyActions("rotateTo","left");
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_lf_" + __color));
            return;
         case "footpainting":
            return;
         case "mystbutton":
            this.setBittyActions("rotateTo","right");
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_mb_press"));
            return;
         case "oyster":
            if(__obj.container_mc.mode == "lever")
            {
               this.pull_sfx.playSound(1);
               this.setBittyActions("rotateTo","right");
               if(this.pearl_cnt == 0)
               {
                  this.pearl_cnt = this.pearl_cnt + 1;
                  __obj.container_mc.startAnimation(true);
                  this.oyster_sfx.playSound(1);
                  _loc7_ = this.message_cl.getMsgById("dis_oy_ok");
                  _global.setTimeout(this.root.toolBar_mc,"showMessage",1500,_loc7_);
               }
               else
               {
                  __obj.container_mc.startAnimation(false);
                  this.oyster_sfx.playSound(1);
                  _loc7_ = this.message_cl.getMsgById("dis_oy_no");
                  _global.setTimeout(this.root.toolBar_mc,"showMessage",1000,_loc7_);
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
            return;
         case "organ":
            this.setBittyActions("rotateTo","left_up");
            return;
         case "whacamole":
            if(this.wam_cnt <= 0)
            {
               this.wam_cnt = this.wam_cnt + 1;
               this.setBittyActions("rotateTo","right_up");
               __obj.container_mc.zone_mc = this;
               __obj.container_mc.startGame();
            }
            return;
         case "fossilcollector":
            this.digging_sfx.playSound(1);
            this.setBittyActions("rotateTo",__rotation);
            _global.setTimeout(this,"openFosillCollector",500,__obj);
            return;
         case "laser_gun":
            this.setBittyActions("rotateTo",__rotation);
            _global.setTimeout(this,"openLaserGun",200,__obj);
            return;
         case "talisman":
            this.removeObject(__obj);
            this.bitty_mc.clearEvents();
            this.user_cls.setTalisman(true);
            this.hoodwink_sfx.playSound(1);
            if(this.user_cls.findMilestone("4") == null)
            {
               this.popupMng_mc.openMilestonePopup("4");
            }
            else
            {
               this.popupMng_mc.openPopup("hoodwink",this.message_cl.getMsgById("hoodwink_in"),5);
            }
            return;
         case "bat":
            this.stopFlayBat();
            return;
         case "coin":
            _loc11_ = !(__obj.kind_1 == null || __obj.kind_1 == "") ? Number(__obj.kind_1) : 1;
            __obj.removeMovieClip();
            if(this.sId == "night" && !this.startWCDis_bln)
            {
               this.startWCDis_bln = true;
               this.bitty_mc.setGuided(false);
               this.wormCoinDis_mc._btn._visible = false;
               _loc13_ = {x:141,y:92};
               this.bitty_mc.walkToNode(_loc13_);
               this.bitty_mc.addEvent({node:_loc13_,owner:this.wormCoinDis_mc,method:"startDistraction"});
            }
            this.changeBalance(_loc11_,"coins");
            return;
         case "coconuttree":
            this.setBittyActions("rotateTo",__obj.container_mc.bittyDirection);
            __obj.container_mc.shakeTree();
            return;
         case "fishing":
            this.setBittyActions("rotateTo",__obj.container_mc.bittyDirection);
            if(__obj.container_mc.fishCnt > 0)
            {
               this.henchmanStopHunting();
               this.bitty_mc.addAction({name:"setActive",arg:false});
               this.popupMng_mc.openFishingPopup(this,"henchmanContinueHunting",null,__obj.container_mc);
            }
            else
            {
               this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("fish_deny"));
            }
            return;
         case "postcard":
            this.setBittyActions("rotateTo","up");
            this.henchmanStopHunting();
            this.bitty_mc.addAction({name:"setActive",arg:false});
            this.popupMng_mc.openPostcardPopup(this.sId,this,"henchmanContinueHunting",null);
            return;
         case "rc_car":
            this.setBittyActions("rotateTo","up");
            if(this.user_cls.getBalance() < 5)
            {
               _loc10_ = this.message_cl.getMsgById("no_coins");
               this.root.toolBar_mc.showMessage(_loc10_);
            }
            else
            {
               this.rccar_mc = __obj;
               this.rccar_popup = this.popupMng_mc.openRCCarPopup(this.sId,this);
            }
            return;
         case "fteller_item":
            this.user_cls.addRemovedObject(this.sId,__obj.name,__obj.type,__obj.kind);
            _loc4_ = this.user_cls.getRemovedObjectCount(this.sId,__obj.type,"fteller_item");
            _loc10_ = _loc4_ != 4 ? this.message_cl.getMsgById("dis_fteller_item_over_" + __obj.kind_1) : this.message_cl.getMsgById("dis_fteller_item_all");
            this.root.toolBar_mc.showMessage(_loc10_);
            this.ft_distraction.addNewElectrod(_loc4_);
            this.removeObject(__obj);
            return;
         case "fteller":
            this.setBittyActions("rotateTo","up");
            __obj.container_mc.startTeller(this.user_cls.getRemovedObjectCount(this.sId,__obj.type,"fteller_item"));
            return;
         case "creepy":
            this.setBittyActions("rotateTo",__obj.container_mc.bittyDirection);
            if(__obj.container_mc.fishCnt > 0)
            {
               this.henchmanStopHunting();
               this.bitty_mc.addAction({name:"setActive",arg:false});
               this.popupMng_mc.openCreepyPopup(this,"henchmanContinueHunting",null,__obj.container_mc);
            }
            else
            {
               this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("creepy_deny"));
            }
            return;
         case "questItem":
            this.awardItem(__obj.id);
            __obj.removeMovieClip();
            return;
         default:
            if(__rotation != null)
            {
               this.setBittyActions("rotateTo",__rotation);
            }
            _loc8_ = this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("dis_" + __obj.kind + "_click"));
            if(_loc8_ != "" && _loc8_ != null)
            {
               this.root.toolBar_mc.showMessage(_loc7_);
            }
            __obj.container_mc.startDistraction(this.bitty_mc.data.url,String(utils.storages.CStaticStorage.getData("PATH_BITTY","")),this.user_cls.getDirtLevel(),this.bitty_mc.data.special != "0" ? this.bitty_mc.data.url : this.bitty_mc.sDirt5_url);
            return;
      }
   }
   function activePortalObjects(__obj, __rotation, __color)
   {
      var _loc0_;
      if((_loc0_ = __obj.kind) === "city")
      {
         __obj.container_mc.playExit();
      }
   }
   function openFosillCollector(__obj)
   {
      if(this.fc_distraction != null && this.fc_distraction != "")
      {
         return undefined;
      }
      this.fossil_cnt = this.user_cls.getRemovedObjectCount(this.sId,__obj.type,__obj.kind) + 1;
      var _loc3_;
      if(this.fossil_cnt == 5)
      {
         _loc3_ = this.message_cl.getMsgById("dis_fc_end");
         this.awardItem("153a");
      }
      else
      {
         _loc3_ = this.message_cl.getMsgById("dis_fc_all");
      }
      this.fc_distraction = this.popupMng_mc.openDistractionPopup("fossil",_loc3_,this.fossil_cnt,500,this,"closeDistractions");
      this.user_cls.addRemovedObject(this.sId,__obj.name,__obj.type,__obj.kind);
      this.removeObject(__obj);
   }
   function openLaserGun(__obj)
   {
      if(this.lg_distraction != null && this.lg_distraction != "")
      {
         return undefined;
      }
      this.laser_cnt = this.user_cls.getRemovedObjectCount(this.sId,__obj.type,__obj.kind) + 1;
      var _loc3_;
      if(this.laser_cnt == 5)
      {
         _loc3_ = this.message_cl.getMsgById("dis_lg_end");
         this.awardItem("151a");
      }
      else
      {
         _loc3_ = this.message_cl.getMsgById("dis_lg_all");
      }
      this.lg_distraction = this.popupMng_mc.openDistractionPopup("lasergun",_loc3_,this.laser_cnt,500,this,"closeDistractions");
      this.user_cls.addRemovedObject(this.sId,__obj.name,__obj.type,__obj.kind);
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
   function startRCCar(__timer, __color)
   {
      this.bitty_mc.addAction({name:"setActive",arg:false});
      this.bitty_mc._visible = false;
      this.car = this.race.addPlayer(this.PATH_ZONE + "rc_car_" + __color + ".swf",17);
      this.user_cls.addDistractionStats("rccar",true);
      _global.setTimeout(this.race,"startCar",100,this.car);
   }
   function stopRCCar(Void)
   {
      if(this.rccar_popup == null)
      {
         return undefined;
      }
      this.race.stopCar(this.car);
      this.car.MobileObjMovieClip.swapDepths(this.RACE_CONTROLLER_DEPTH + 1);
      var _loc2_ = {x:this.car.MobileObjMovieClip._x,y:this.car.MobileObjMovieClip._y};
      this.localToGlobal(_loc2_);
      var _loc3_ = this.grid_mc.getNodeAtCrd(_loc2_);
      this.race.removePlayer(this.car);
      this.jumpToNode(_loc3_);
      this.grid_mc.moveToNode(this.bitty_mc,_loc3_);
      if(this.rccar_popup != null)
      {
         this.popupMng_mc.closePopup(this.rccar_popup);
         this.rccar_popup = null;
      }
      var _loc4_ = this.message_cl.getMsgById("dis_rccar_exit");
      if(_loc4_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc4_);
      }
      this.bitty_mc._visible = true;
      this.bitty_mc.setActive(true);
      this.dispatchPlayersNode(this.bitty_mc);
   }
   function carCollision(__car)
   {
      this.perilCar = __car;
      this.stopPerilCar();
      if(this.rccar_popup != null)
      {
         this.stopRCCar();
         this.perilIsOver(false);
      }
      else
      {
         this.setBittyActions("setActive",false);
         if(this.bitty_mc.data.special == "2" || this.bitty_mc.data.special == "3")
         {
            this.popupMng_mc.openBlock();
            this.dustAniIsOver();
         }
         else
         {
            this.popupMng_mc.openSmartPopup("henchman_fight",{zone_mc:this});
         }
      }
   }
   function perilIsOver(__flag)
   {
      this.popupMng_mc.openBlock();
      var _loc3_;
      var _loc4_;
      if(__flag == true)
      {
         _loc3_ = this.user_cls.getBalance();
         this.nLoseCoins = 15;
         this.nLoseCoins = _loc3_ >= this.nLoseCoins ? this.nLoseCoins : _loc3_;
         if(this.steal_sfx == null && this.nLoseCoins > 0)
         {
            this.attachMovie("soundfx_mc","steal_sfx",this.SOUNDS_DEPTH + this.soundsFX_array.length);
            this.steal_sfx.init("coin_steal");
            this.addSFXSound(this.steal_sfx);
         }
         _global.setTimeout(this,"changeBalance",2000,-1 * this.nLoseCoins,"coins");
      }
      else
      {
         this.nLoseCoins = 0;
         _loc4_ = this.message_cl.getMsgById("peril_warning");
         if(_loc4_ != null)
         {
            this.root.toolBar_mc.showMessage(_loc4_);
         }
      }
      if(this.getmoney_mc != null)
      {
         this.getmoney_mc.unloadMovie();
         this.getmoney_mc.removeMovieClip();
      }
      this.createEmptyMovieClip("getmoney_mc",this.MAX_GRID_DEPTH);
      this.getmoney_mc._x = this.bitty_mc._x;
      this.getmoney_mc._y = this.bitty_mc._y;
      this.getmoney_mc.loadMovie(this.PATH_ZONE + "after_peril.swf");
   }
   function dustAniIsOver(Void)
   {
      var _loc3_ = this.getFreeNodeOutOfTrack(this.bitty_mc.node);
      var _loc4_;
      if(_loc3_ != null)
      {
         this.grid_mc.moveToNode(this.bitty_mc,_loc3_);
         _loc4_ = this.grid_mc.getCrdForNode(_loc3_);
         this.globalToLocal(_loc4_);
         this.shiftScreen(_loc4_);
         this.dispatchPlayersNode(this.bitty_mc);
      }
      _global.setTimeout(this.bitty_mc,"setActive",1000,true);
      _global.setTimeout(this.popupMng_mc,"closeBlock",1000);
      _global.setTimeout(this,"startPerilCar",1000);
   }
   function dispatchRCCarsNode(__crd, __car)
   {
      if(!this.isVisible)
      {
         return undefined;
      }
      var _loc5_;
      var _loc2_;
      var _loc8_;
      var _loc7_;
      var _loc6_;
      var _loc9_;
      if(__car == null)
      {
         this.shiftScreen(__crd);
         if(Math.abs(this.car.lastDepthCrd.x - __crd.x) >= 50 || Math.abs(this.car.lastDepthCrd.y - __crd.y) >= 25)
         {
            this.car.lastDepthCrd.x = __crd.x;
            this.car.lastDepthCrd.y = __crd.y;
            this.setVisibleArea(__crd);
            this.root.toolBar_mc.map_mc.setCoordinates(__crd.x,__crd.y);
            this.layout_mc.setViewPoint(__crd.x,__crd.y);
            _loc5_ = this.activeNodes_array.length;
            _loc2_ = _loc5_ - 1;
            while(_loc2_ >= 0)
            {
               if(this.activeNodes_array[_loc2_].node.x == n.x && this.activeNodes_array[_loc2_].node.y == n.y)
               {
                  this.runEvent(this.activeNodes_array[_loc2_]);
                  this.activeNodes_array.splice(_loc2_,1);
                  break;
               }
               _loc2_ = _loc2_ - 1;
            }
            this.localToGlobal(__crd);
            var n = this.grid_mc.getNodeAtCrd(__crd);
            _loc8_ = this.grid_mc.getDepthForNode(n);
            this.car.MobileObjMovieClip.swapDepths(_loc8_);
         }
      }
      else
      {
         this.checkIsVisible(__car);
         if(__car.isVisible)
         {
            _loc7_ = {x:__crd.x,y:__crd.y};
            this.localToGlobal(_loc7_);
            var n = this.grid_mc.getNodeAtCrd(_loc7_);
            _loc8_ = this.grid_mc.getDepthForNode(n);
            __car.swapDepths(_loc8_);
            if(this.bitty_mc.isOnCross == false)
            {
               if(this.rccar_popup == null)
               {
                  if(this.bitty_mc.isActive == false)
                  {
                     return undefined;
                  }
                  _loc6_ = {x:this.bitty_mc._x,y:this.bitty_mc._y};
               }
               else
               {
                  _loc6_ = {x:this.car.MobileObjMovieClip._x,y:this.car.MobileObjMovieClip._y};
               }
               this.localToGlobal(_loc6_);
               if(__car.container_mc.ha.hitTest(_loc6_.x,_loc6_.y,true))
               {
                  this.carCollision(__car);
               }
            }
         }
         _loc9_ = "shape" + __car.ord + "_" + __car.cpIndex + __car.nStep;
      }
   }
   function getFreeNodeOutOfTrack(__n)
   {
      if(__n == null)
      {
         return undefined;
      }
      var _loc8_ = new Array();
      _loc8_[__n.x + ":" + __n.y] = __n;
      var _loc9_ = new Array();
      _loc9_.push(__n);
      var _loc10_;
      var _loc2_;
      var _loc6_;
      var _loc3_;
      var _loc5_;
      var _loc4_;
      var _loc7_;
      while(_loc9_.length > 0)
      {
         _loc10_ = _loc9_.shift();
         _loc2_ = this.grid_mc.getNeighbors(_loc10_);
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = Math.floor(Math.random() * _loc2_.length);
            _loc5_ = _loc2_[_loc3_].x + ":" + _loc2_[_loc3_].y;
            if(_loc8_[_loc5_] == null)
            {
               if(_loc2_[_loc3_].path == true)
               {
                  _loc4_ = this.grid_mc.getCrdForNode(_loc2_[_loc3_]);
                  _loc7_ = this.race.track.world.Terrain.TerrainMovieClip.track.hitTest(_loc4_.x,_loc4_.y,true);
                  if(!_loc7_)
                  {
                     return _loc2_[_loc3_];
                  }
               }
               _loc9_.push(_loc2_[_loc3_]);
               _loc8_[_loc5_] = 1;
            }
            _loc2_.splice(_loc3_,1);
            _loc6_ = _loc6_ + 1;
         }
      }
   }
   function closeDistractions(Void)
   {
      this.fc_distraction.removeMovieClip();
      this.lg_distraction.removeMovieClip();
      this.fc_distraction = null;
      this.lg_distraction = null;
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
      _loc3_ = this.natives_array.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.natives_array[_loc2_].isVisible)
         {
            this.natives_array[_loc2_].setActive(__flag);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function showHenchman(Void)
   {
      if(this.henchmen_array.length == 0)
      {
         return undefined;
      }
      CLogger.trace("Zone::showHenchman: this.sId =  " + this.sId);
      CLogger.trace("Zone::showHenchman: hasGem =  " + this.user_cls.hasGem(this.sId));
      if(this.user_cls.hasGem(this.sId) || this.sId == "island" && this.user_cls.findMilestone("15") != null)
      {
         this.deleteHenchmen();
         return undefined;
      }
      if(!this.isActive || !this.bitty_mc.isActive || !this.bitty_mc.isGuided)
      {
         this.initHunting();
         return undefined;
      }
      var _loc9_ = this.henchmen_array.length;
      var _loc4_ = 0;
      while(_loc4_ < _loc9_)
      {
         if(this.henchmen_array[_loc4_].node != null && this.henchmen_array[_loc4_].isHunter)
         {
            return undefined;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      var _loc5_;
      var _loc2_;
      var _loc3_;
      var _loc6_;
      while(_loc4_ < _loc9_)
      {
         if(this.henchmen_array[_loc4_].node != null && this.henchmen_array[_loc4_].isVisible == false && _loc9_ == 1)
         {
            this.removeHenchman();
         }
         if(this.henchmen_array[_loc4_].node == null)
         {
            _loc5_ = 0;
            while(true)
            {
               _loc5_ = _loc5_ + 1;
               if(_loc5_ > 15)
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
                     _loc6_ = this.grid_mc.pathFinder.getPath(_loc2_,this.bitty_mc.node);
                     if(_loc6_.length > 0)
                     {
                        this.grid_mc.moveToNode(this.henchmen_array[_loc4_],_loc2_);
                        break;
                     }
                  }
               }
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      this.henchmanStartHunting();
   }
   function henchmanStartHunting(Void)
   {
      var _loc3_ = this.henchmen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.henchmen_array[_loc2_].clearAllActions();
         this.henchmen_array[_loc2_].setActive(true);
         this.henchmen_array[_loc2_].isHunter = true;
         this.henchmen_array[_loc2_].wasHunter = true;
         this.henchmen_array[_loc2_].show();
         this.henchmen_array[_loc2_].hunt();
         _loc2_ = _loc2_ + 1;
      }
   }
   function henchmanStopHunting(Void)
   {
      var _loc4_ = this.henchmen_array.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         this.henchmen_array[_loc3_].wasHunter = this.henchmen_array[_loc3_].isHunter;
         this.henchmen_array[_loc3_].isHunter = false;
         if(this.henchmen_array[_loc3_].node != null)
         {
            this.henchmen_array[_loc3_].stopWalking();
            this.henchmen_array[_loc3_].clearActions();
            this.henchmen_array[_loc3_].setActive(true);
            this.henchmen_array[_loc3_].walking();
         }
         _loc3_ = _loc3_ + 1;
      }
      _global.clearTimeout(this.nHenchmanTime);
   }
   function henchmanContinueHunting(Void)
   {
      this.bitty_mc.setActive(true);
      this.setBittyActions("rotateTo","stop");
      var _loc3_ = this.henchmen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.henchmen_array[_loc2_].node != null)
         {
            this.henchmen_array[_loc2_].stopWalking();
            this.henchmen_array[_loc2_].clearActions();
            this.henchmen_array[_loc2_].setActive(true);
            if(this.henchmen_array[_loc2_].wasHunter)
            {
               this.henchmen_array[_loc2_].hunt();
            }
            else
            {
               this.henchmen_array[_loc2_].walking();
            }
            this.henchmen_array[_loc2_].isHunter = this.henchmen_array[_loc2_].wasHunter;
         }
         _loc2_ = _loc2_ + 1;
      }
      this.initHunting();
   }
   function activateHenchman(__flag)
   {
      super.activateHenchman(__flag);
      var _loc5_ = this.henchmen_array.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc5_)
      {
         this.henchmen_array[_loc3_].setActive(__flag);
         if(__flag)
         {
            if(this.henchmen_array[_loc3_].isHunter)
            {
               this.henchmen_array[_loc3_].hunt();
            }
            else
            {
               this.henchmen_array[_loc3_].walking();
            }
         }
         else
         {
            this.henchmen_array[_loc3_].stopWalking();
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function removeHenchman(__h)
   {
      super.removeHenchman(__h);
      var _loc8_;
      var _loc3_;
      if(__h == null)
      {
         _loc8_ = this.henchmen_array.length;
         _loc3_ = 0;
         while(_loc3_ < _loc8_)
         {
            if(this.henchmen_array[_loc3_]._visible == true)
            {
               this.henchmen_array[_loc3_].stopWalking();
               this.henchmen_array[_loc3_].clearAllActions();
               this.henchmen_array[_loc3_].isHunter = false;
               this.henchmen_array[_loc3_].isActive = false;
               this.henchmen_array[_loc3_].hide();
               this.henchmen_array[_loc3_]._x = this.henchmen_array[_loc3_]._y = 0;
               if(this.henchmen_array[_loc3_].node != null)
               {
                  this.grid_mc.setNodeFree(this.henchmen_array[_loc3_].node);
                  this.henchmen_array[_loc3_].node = null;
                  this.henchmen_array[_loc3_].speed = {x:0,y:0};
                  this.henchmen_array[_loc3_].target = {x:0,y:0,node:null};
               }
               this.henchmen_array[_loc3_].isVisible = false;
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         if(__h._visible == false)
         {
            return undefined;
         }
         __h.stopWalking();
         __h.clearAllActions();
         __h.isHunter = false;
         __h.isActive = false;
         __h.hide();
         __h._x = __h._y = 0;
         if(__h.node != null)
         {
            this.grid_mc.setNodeFree(__h.node);
            __h.node = null;
         }
         __h.isVisible = false;
      }
   }
   function deleteHenchmen(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.henchmen_array.length)
      {
         this.henchmen_array[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this.henchmen_array = [];
   }
   function checkHenchmanCatchBitty(__n)
   {
      super.checkHenchmanCatchBitty();
      var _loc5_ = this.henchmen_array.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc5_)
      {
         if(this.henchmen_array[_loc3_].isActive == true && this.henchmen_array[_loc3_].isHunter == true)
         {
            if(Math.abs(this.henchmen_array[_loc3_].node.x - __n.x) <= 2 && Math.abs(this.henchmen_array[_loc3_].node.y - __n.y) <= 2)
            {
               this.henchmanCatchBitty(this.henchmen_array[_loc3_]);
               return undefined;
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function henchmanCatchBitty(__h)
   {
      if(__h == null)
      {
         return undefined;
      }
      this.bitty_mc.stopWalking();
      this.bitty_mc.setActive(false);
      __h.stopWalking();
      __h.setActive(false);
      var _loc5_ = this.henchmen_array.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc5_)
      {
         this.henchmen_array[_loc3_].isHunter = false;
         if(this.henchmen_array[_loc3_] != __h)
         {
            this.henchmen_array[_loc3_].stopWalking();
            this.henchmen_array[_loc3_].walking();
         }
         _loc3_ = _loc3_ + 1;
      }
      this.henchman_mc = __h;
      if(this.sId == "day")
      {
         this.henchman_mc.daliPopOut();
      }
      else if(this.sId == "realm")
      {
         if(this.user_cls.findMilestone("52") == null && this.user_cls.getTrophiesByGame("43").length >= 4)
         {
            this.popupMng_mc.openMilestonePopup("52",null,this,"gaveRealmGem",null,null,0.05);
            return undefined;
         }
      }
      if(this.bitty_mc.data.special == "2")
      {
         this.gaveDreamcatcher();
         return undefined;
      }
      if(this.bitty_mc.data.special == "3")
      {
         if(this.bitty_mc.data.id == "000000F7" && (this.sId == "city" || this.sId == "lava" || this.sId == "space" || this.sId == "underwater"))
         {
            this.changeBalance(1,"coins");
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("hench3",[__h.data.name]));
            _global.setTimeout(this,"gaveDreamcatcher",2000);
         }
         else if(this.bitty_mc.data.id == "000000F2" && this.sId == "island")
         {
            this.changeBalance(1,"coconuts");
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("native_5"));
            _global.setTimeout(this,"gaveDreamcatcher",2000);
         }
         else
         {
            this.gaveDreamcatcher();
         }
         return undefined;
      }
      if(this.sId == "night")
      {
         this.villainCatchBitty();
         return undefined;
      }
      if(this.sId == "day")
      {
         _global.setTimeout(this,"villainCatchBitty",2000);
         return undefined;
      }
      var _loc6_ = this.user_cls.getBalance();
      if(_loc6_ == 0)
      {
         this.henchmanFreesBitty(0);
      }
      else if((this.sId == "city" || this.sId == "lava" || this.sId == "space" || this.sId == "underwater") && this.user_cls.hasTalisman())
      {
         this.user_cls.setTalisman(false);
         this.popupMng_mc.openPopup("hoodwink",this.message_cl.getMsgById("hoodwink_out"),5);
         this.henchmanFreesBitty(0);
      }
      else if(this.sId == "realm" && _loc6_ < 5)
      {
         this.henchmanFreesBitty(0);
      }
      else
      {
         this.popupMng_mc.openSmartPopup("henchman_fight",{zone_mc:this});
      }
   }
   function gaveDreamcatcher(Void)
   {
      if(!(this.sId == "night" || this.sId == "day"))
      {
         this.henchmanFreesBitty(0);
         return false;
      }
      if(!this.user_cls.hasArtefact("dreamcatcher"))
      {
         this.henchmanFreesBitty(0);
         return false;
      }
      var _loc2_ = this.user_cls.getArtefact("dreamcatcher");
      var _loc5_ = 0;
      var _loc4_ = 0;
      var _loc3_ = 0;
      while(_loc3_ < _loc2_.length)
      {
         if(_loc2_[_loc3_].attributes.a == "0" && _loc2_[_loc3_].attributes.zone != null && _loc2_[_loc3_].attributes.zone == this.sId)
         {
            _loc5_ = _loc5_ + 1;
         }
         else if(_loc2_[_loc3_].attributes.a == "1")
         {
            _loc4_ = _loc4_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc5_ >= 2)
      {
         this.henchmanFreesBitty(0);
         return false;
      }
      var _loc6_ = 0;
      _loc3_ = 0;
      while(_loc3_ < _loc2_.length)
      {
         if(_loc2_[_loc3_].attributes.a == "1" && _loc4_ > 0)
         {
            _loc2_[_loc3_].attributes.a = "0";
            _loc2_[_loc3_].attributes.zone = this.sId;
            _loc4_ = _loc4_ - 1;
            _loc6_ = _loc6_ + 1;
            if(_loc5_ + _loc6_ >= 2 || _loc4_ == 0)
            {
               break;
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc6_ > 0)
      {
         this.root.toolBar_mc.showDreamcatcher(false);
         if(this.sId == "day" && this.user_cls.findMilestone("29") == null)
         {
            this.popupMng_mc.openMilestonePopup("29",null,this,"henchmanFreesBitty",null,null,0.05);
         }
         else if(this.sId == "night" && this.user_cls.findMilestone("30") == null)
         {
            this.popupMng_mc.openMilestonePopup("30",null,this,"henchmanFreesBitty",null,null,0.05);
         }
         if(_loc5_ + _loc6_ == 2)
         {
            if(this.sId == "day" && this.user_cls.findMilestone("31") == null)
            {
               this.popupMng_mc.openMilestonePopup("31",null,this,"henchmanFreesBitty",null,null,0.05);
            }
            else if(this.sId == "night" && this.user_cls.findMilestone("32") == null)
            {
               this.popupMng_mc.openMilestonePopup("32",null,this,"henchmanFreesBitty",null,null,0.05);
            }
            if(this.sId == "night" && this.user_cls.hasGem("day") || this.sId == "day" && this.user_cls.hasGem("night"))
            {
               this.user_cls.completeGame("3");
               this.popupMng_mc.openMilestonePopup("33",null,this,"henchmanFreesBitty",null,null,0.05);
            }
            this.user_cls.addShard(this.sId + "_gem",this.sId);
         }
         return true;
      }
      this.henchmanFreesBitty(0);
      return false;
   }
   function gaveRealmGem(Void)
   {
      this.popupMng_mc.openPopup(this.sId + "_gem",this.message_cl.getMsgById("get_realm_gem"));
      this.user_cls.setArtefact("gem",this.sId + "_gem");
      this.henchmanFreesBitty(0);
   }
   function villainCatchBitty(Void)
   {
      if(!this.isActive)
      {
         return undefined;
      }
      if(this.gaveDreamcatcher())
      {
         return undefined;
      }
      if(this.sId == "night" && this.user_cls.findMilestone("27") == null)
      {
         this.popupMng_mc.openMilestonePopup("27",null,this,"henchmanStartHunting");
         return undefined;
      }
      if(this.sId == "day" && this.user_cls.findMilestone("26") == null)
      {
         this.popupMng_mc.openMilestonePopup("26",null,this,"henchmanStartHunting");
         return undefined;
      }
      this.popupMng_mc.openSmartPopup("henchman_fight",{zone_mc:this});
      this.env_sfx.stopSound();
      this.music_mc.setVolume(0);
   }
   function fightIsOver(__score, __popup)
   {
      var _loc4_ = this.user_cls.getBalance();
      var _loc3_ = 0;
      var _loc5_;
      var _loc6_;
      var _loc7_;
      if(this.sId == "island")
      {
         _loc3_ = _loc4_ >= __score ? __score : _loc4_;
         if(__popup != null)
         {
            __popup.loseCoins(_loc3_);
         }
      }
      else if(this.sId == "night" || this.sId == "day")
      {
         this.henchmanFreesBitty(__score <= 0 ? Math.abs(__score) : 0);
         this.startMusic();
      }
      else if(this.sId == "realm" || this.sId == "green")
      {
         if(__score != 0)
         {
            this.changeBalance(__score,"coins");
         }
         this.henchmanFreesBitty(__score <= 0 ? Math.abs(__score) : 0);
         this.startMusic();
      }
      else
      {
         if(__score > 0)
         {
            this.changeBalance(__score,"coins");
         }
         else if(__score < 0)
         {
            _loc3_ = _loc4_ >= Math.abs(__score) ? Math.abs(__score) : _loc4_;
         }
         if(_loc3_ > 0)
         {
            _loc5_ = this.message_cl.getMsgById("hench1",[]);
            if(_loc5_ != null)
            {
               this.root.toolBar_mc.showMessage(_loc5_);
            }
            _loc6_ = String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + (!(this.bitty_mc.nDirtLevel < 5 || Number(this.bitty_mc.data.special) > 0) ? this.bitty_mc.sDirt5_url : this.bitty_mc.data.url);
            _loc7_ = this.henchman_mc.getNewDirection({x:this.henchman_mc._x,y:this.henchman_mc._y},{x:this.bitty_mc._x,y:this.bitty_mc._y});
            this.popupMng_mc.openBlock();
            this.henchman_mc.showFight({funkey:this.bitty_mc,url:_loc6_,dir:_loc7_,coins:_loc3_});
         }
         else
         {
            this.henchmanFreesBitty(0);
         }
      }
      if(this.sId == "green" && this.user_cls.findMilestone("60") == null)
      {
         this.popupMng_mc.openMilestonePopup("60",null,null,"",null,null,0.05);
         return undefined;
      }
   }
   function henchmanFreesBitty(__loseMoney)
   {
      this.popupMng_mc.closeBlock();
      this.root.QuestMng.checkEvents("catch");
      var _loc2_ = __loseMoney != null ? __loseMoney : 0;
      if(_loc2_ > 0)
      {
         if(this.sId == "city" || this.sId == "lava" || this.sId == "space" || this.sId == "underwater")
         {
            if(this.user_cls.findMilestone("3") == null)
            {
               this.popupMng_mc.openMilestonePopup("3");
               return undefined;
            }
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("hench2",[]));
         }
      }
      this.bitty_mc.setActive(true);
      this.henchmanStopHunting();
      this.initHunting();
   }
   function changeMoney(__n, __curr)
   {
      if(__n == null || __n == 0)
      {
         return undefined;
      }
      var _loc3_ = __curr != null ? __curr : "coins";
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
   function clickOnTalisman(__clip, __crd)
   {
      if(this.bitty_mc.isGuided == false || __clip == null)
      {
         return undefined;
      }
      var _loc10_ = __clip._parent;
      var _loc12_;
      if(__crd == null)
      {
         _loc12_ = {x:_loc10_._x,y:_loc10_._y};
         this.localToGlobal(_loc12_);
      }
      else
      {
         _loc12_ = __crd;
      }
      var _loc11_ = this.grid_mc.getNodeAtCrd(_loc12_);
      var _loc7_;
      var _loc8_;
      var _loc2_;
      if(Math.abs(this.bitty_mc.node.x - _loc11_.x) <= 1 && Math.abs(this.bitty_mc.node.y - _loc11_.y) <= 1)
      {
         this.activeObject(_loc10_);
      }
      else
      {
         _loc7_ = this.grid_mc.getFreeNeighborsForNode(_loc11_);
         _loc8_ = _loc7_.length;
         if(_loc8_ > 0)
         {
            this.bitty_mc.walkToNode(_loc7_[0]);
            _loc2_ = 0;
            while(_loc2_ < _loc8_)
            {
               this.bitty_mc.addEvent({node:_loc7_[_loc2_],owner:this,method:"clickOnTalisman",arg:[__clip]});
               _loc2_ = _loc2_ + 1;
            }
         }
      }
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
   function removeEventForNode(__ev)
   {
      var _loc4_ = this.activeNodes_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.activeNodes_array[_loc2_].node.x == __ev.node.x && this.activeNodes_array[_loc2_].node.y == __ev.node.y)
         {
            if(this.activeNodes_array[_loc2_].method == __ev.method)
            {
               this.activeNodes_array.splice(_loc2_,1);
               return undefined;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function clickOnMap(__crd)
   {
      this.localToGlobal(__crd);
      this.onMouseRelease(__crd.x,__crd.y);
   }
   function openMilestone(__id, __type, __owner, __function, __param)
   {
      this.popupMng_mc.openMilestonePopup(__id,__type,__owner,__function,__param);
   }
   function startMusic(Void)
   {
      if(this.user_cls.getMusicVolume() == 0)
      {
         this.env_sfx.playSound(1000);
      }
      else
      {
         this.music_mc.startMusic();
      }
   }
   function isEditor()
   {
      var _loc1_ = utils.storages.CStaticStorage.getData("IS_EDITOR") != null ? Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) : false;
      return _loc1_;
   }
}
