class CFunkey extends MovieClip
{
   var CHANGE_DEPTH_STEP;
   var MIN_NODES_TO_RUN;
   var PATH_BITTY;
   var PATH_TRUNK;
   var RUN_STEPS;
   var WALK_STEPS;
   var _aQuestPath;
   var _sAvatarURL;
   var _xQuestData;
   var action_mc;
   var actions_array;
   var addHint;
   var ani_lables_array;
   var bInFight;
   var bubble_mc;
   var busy;
   var car_hit_area;
   var chat_sfx;
   var cnt;
   var container_mc;
   var data;
   var defDirection;
   var dirt_mc;
   var dirt_switching_mc;
   var dirtup_sfx;
   var events_array;
   var familiar_mc;
   var guestName;
   var halo_mc;
   var id;
   var idle_lables_array;
   var isActive;
   var isBot;
   var isGuest;
   var isGuided;
   var isHenchman;
   var isHunter;
   var isMoving;
   var isNative;
   var isQuestBot;
   var isRunner;
   var isVisible;
   var isWalker;
   var loader_mc;
   var mcFightWithFunkey;
   var mood_mc;
   var nChangePathTimeout;
   var nCoins;
   var nDirtLevel;
   var nFP_Cnt;
   var nFP_Color;
   var nIdleTimeout;
   var nLoseCoins;
   var nNewDirtLevel;
   var nSaveFrame;
   var nStep;
   var nWalkTimeout;
   var node;
   var oFamiliar;
   var oMood;
   var offset;
   var oldAvatarURL;
   var onEnterFrame;
   var onRelease;
   var owner;
   var rnd_directions_array;
   var rotation_array;
   var sAniLable;
   var sDirt5_url;
   var speed;
   var steal_sfx;
   var superduper_mc;
   var target;
   var timeouts_array;
   var walkTarget;
   var walk_bln;
   var walk_snf;
   var HALLO_DEPTH = 5;
   var LOADER_DEPTH = 10;
   var ACTION_DEPTH = 20;
   var MOOD_DEPTH = 100;
   var AVATAR_DEPTH = 200;
   var DIRT_DEPTH = 300;
   var FAMILIAR_DEPTH = 400;
   var JAMMER_DEPTH = 500;
   var SUPERDUPER_DEPTH = 600;
   var FIGHT_DEPTH = 700;
   var SOUNDS_DEPTH = 1000;
   function CFunkey()
   {
      super();
      this.init();
   }
   function init()
   {
      this.owner = this._parent;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) && !Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR_BITTY")))
      {
         this.data = new Object({url:"UB.swf"});
      }
      this.PATH_BITTY = String(utils.storages.CStaticStorage.getData("PATH_BITTY",""));
      this.PATH_TRUNK = String(utils.storages.CStaticStorage.getData("PATH_TRUNK",""));
      this.isActive = true;
      this.isWalker = true;
      this.isMoving = false;
      this.isVisible = true;
      this.isGuided = true;
      this.isBot = false;
      this.isHenchman = false;
      this.isNative = false;
      this.isHunter = false;
      this.isGuest = false;
      this.isQuestBot = false;
      this._sAvatarURL = "";
      this.defDirection = "stop";
      this.id = "";
      this.node = null;
      this.offset = {x:-29,y:-52};
      this.busy = new Array({x:0,y:0});
      this.speed = {x:0,y:0};
      this.target = {x:0,y:0,node:null};
      this.walkTarget = null;
      this.actions_array = new Array();
      this.events_array = new Array();
      this.sAniLable = "stop";
      this.ani_lables_array = new Array();
      this.ani_lables_array.stop = 1;
      this.ani_lables_array.down = 75;
      this.ani_lables_array.left_down = 5;
      this.ani_lables_array.left = 15;
      this.ani_lables_array.left_up = 25;
      this.ani_lables_array.up = 35;
      this.ani_lables_array.right_up = 45;
      this.ani_lables_array.right = 55;
      this.ani_lables_array.right_down = 65;
      this.ani_lables_array.left_down_to_left = 85;
      this.ani_lables_array.left_to_left_down = 85;
      this.ani_lables_array.left_to_left_up = 86;
      this.ani_lables_array.left_up_to_left = 86;
      this.ani_lables_array.left_up_to_up = 87;
      this.ani_lables_array.up_to_left_up = 87;
      this.ani_lables_array.up_to_right_up = 88;
      this.ani_lables_array.right_up_to_up = 88;
      this.ani_lables_array.right_up_to_right = 89;
      this.ani_lables_array.right_to_right_up = 89;
      this.ani_lables_array.right_to_right_down = 90;
      this.ani_lables_array.right_down_to_right = 90;
      this.ani_lables_array.right_down_to_down = 91;
      this.ani_lables_array.down_to_right_down = 91;
      this.ani_lables_array.down_to_left_down = 92;
      this.ani_lables_array.left_down_to_down = 92;
      this.ani_lables_array.appear = 93;
      this.ani_lables_array.disappear = 100;
      this.rotation_array = new Array("down","left_down","left","left_up","up","right_up","right","right_down");
      this.rnd_directions_array = new Array("stop","left_down","left","right","right_down");
      this.idle_lables_array = new Array("foot_tapping","head_move","scratch_head","look_around");
      this.timeouts_array = new Array(0,10,0,0,0,0,8,0,0,0,9,0,0,7);
      this.WALK_STEPS = 10;
      this.CHANGE_DEPTH_STEP = 6;
      this.isRunner = false;
      this.RUN_STEPS = 5;
      this.MIN_NODES_TO_RUN = 7;
      this.nFP_Cnt = 0;
      this.nLoseCoins = 0;
      this.bInFight = false;
      this.nSaveFrame = 1;
      this.createEmptyMovieClip("loader_mc",this.LOADER_DEPTH);
      this.loader_mc.onEnterFrame = null;
      this.createEmptyMovieClip("action_mc",this.ACTION_DEPTH);
      this.action_mc.onEnterFrame = this.nextAction;
      if(this.data != null)
      {
         _global.setTimeout(this,"setData",50,this.data);
      }
      _global.setTimeout(this,"initSFX",100);
      if(this.halo_mc == null)
      {
         this.createEmptyMovieClip("halo_mc",this.HALLO_DEPTH);
      }
      this.halo_mc.loadMovie(this.PATH_BITTY + "halo.swf");
   }
   function initSFX(Void)
   {
      this.attachMovie("soundfx_mc","walk_snf",this.SOUNDS_DEPTH + 1);
      if(this.owner.sType == "zone")
      {
         this.walk_snf.init("bt_wal");
      }
      else
      {
         this.walk_snf.init("bt_wal_in");
      }
      this.owner.addSFXSound(this.walk_snf);
   }
   function initGuest(__name)
   {
      this.isGuest = true;
      this.isWalker = false;
      this.isRunner = true;
      if(__name != null && __name != "")
      {
         this.guestName = __name;
         this.addHint(__name);
      }
   }
   function destroy(Void)
   {
      this.setActive(false);
      this.clearActions();
      this.owner.grid_mc.clearObjectBusy(this);
      this.bubble_mc.close();
      _global.clearTimeout(this.nIdleTimeout);
      _global.clearTimeout(this.nChangePathTimeout);
      _global.clearTimeout(this.nWalkTimeout);
   }
   function hide(Void)
   {
      this._visible = false;
   }
   function show(Void)
   {
      this._visible = true;
   }
   function setActive(__flag)
   {
      if(__flag == null)
      {
         return undefined;
      }
      this.isActive = __flag;
      if(this.isActive)
      {
         _global.clearTimeout(this.nIdleTimeout);
         this.nIdleTimeout = _global.setTimeout(this,"startIdleAnimation",5000);
      }
      else
      {
         this.stopSound();
      }
   }
   function getActive(Void)
   {
      return this.isActive;
   }
   function setData(__data)
   {
      this.data = __data;
      this.isRunner = this.isHenchman || !this.isBot || this.isGuest;
      this.sDirt5_url = this.data.dirt5_url != "" ? this.data.dirt5_url : "dirt5.swf";
      if(!(this.owner.sType == "zone" && this.isBot && !this.isHenchman))
      {
         this.loadAvatar(this.data.url);
      }
      if(this.isBot)
      {
         this.onRelease = this.clickOnBot;
      }
   }
   function getData(Void)
   {
      return this.data;
   }
   function setAniLable(__lable)
   {
      this.sAniLable = __lable;
   }
   function loadAvatar(__url)
   {
   }
   function loadingAvatar(__url)
   {
      this.container_mc.removeMovieClip();
      this.container_mc = this.createEmptyMovieClip("container_mc",this.AVATAR_DEPTH);
      this.container_mc._x = this.offset.x;
      this.container_mc._y = this.offset.y;
      this.oldAvatarURL = __url;
      this.container_mc.loadMovie(this.oldAvatarURL);
      this.loader_mc.onEnterFrame = function()
      {
         if(this._parent.container_mc.getBytesTotal() == this._parent.container_mc.getBytesLoaded() && this._parent.container_mc._width > 0)
         {
            this._parent.container_mc.gotoAndStop(this._parent.ani_lables_array[this._parent.sAniLable]);
            this._parent.container_mc.updateAfterEvent();
            this._parent.onAvatarLoaded();
            delete this.onEnterFrame;
         }
      };
   }
   function onAvatarLoaded(Void)
   {
   }
   function showSuperDuperAni(Void)
   {
      CLogger.trace("CFunkey::showSuperDuperAni: ");
      this.superduper_mc.removeMovieClip();
      this.superduper_mc = this.createEmptyMovieClip("superduper_mc",this.SUPERDUPER_DEPTH);
      this.superduper_mc.loadMovie(this.PATH_BITTY + "super_duper.swf");
   }
   function onSuperDuperAniComplete(Void)
   {
      CLogger.trace("CFunkey::onSuperDuperAniComplete: ");
      this.superduper_mc.removeMovieClip();
      if(this.owner.user_cls.findMilestone("55") == null)
      {
         this.owner.root.popupMng_mc.openMilestonePopup("55");
      }
      else
      {
         this.owner.root.popupMng_mc.openSmartPopup("keystone");
      }
   }
   function setFamiliar(__fam)
   {
      CLogger.trace("CFunkey::setFamiliar: " + __fam.id + " " + __fam.url);
      this.familiar_mc.removeMovieClip();
      this.oFamiliar = __fam;
      if(this.oFamiliar != null)
      {
         this.familiar_mc = this.createEmptyMovieClip("familiar_mc",this.FAMILIAR_DEPTH);
         this.familiar_mc.loadMovie(this.PATH_TRUNK + this.oFamiliar.url);
      }
   }
   function setMood(__mood)
   {
      CLogger.trace("CFunkey::setMood: " + __mood.id);
      this.mood_mc.removeMovieClip();
      this.oMood = __mood;
      if(this.oMood != null)
      {
         this.mood_mc = this.createEmptyMovieClip("mood_mc",this.MOOD_DEPTH);
         this.mood_mc.loadMovie(this.PATH_TRUNK + this.oMood.url);
         this.halo_mc.gotoAndStop("hidden");
      }
      else
      {
         this.halo_mc.gotoAndStop(!this.isBot ? "player" : "bot");
      }
   }
   function addAction(__action)
   {
      if(__action != null)
      {
         this.actions_array.push(__action);
         _global.clearTimeout(this.nIdleTimeout);
      }
   }
   function insertAction(__action)
   {
      if(__action != null)
      {
         this.actions_array.unshift(__action);
      }
   }
   function clearActions(Void)
   {
      var _loc3_ = this.actions_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.actions_array[_loc2_].name != "doStep")
         {
            this.actions_array.splice(_loc2_);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function clearAllActions(Void)
   {
      this.actions_array = new Array();
   }
   function nextAction(Void)
   {
      if(this._parent.isActive == false)
      {
         return undefined;
      }
      var _loc2_ = this._parent.actions_array.length;
      if(_loc2_ == 0)
      {
         return undefined;
      }
      _loc2_ = _loc2_ - 1;
      this._parent.doAction();
      if(this._parent.actions_array.length > _loc2_)
      {
         this._parent.doAction();
      }
   }
   function doAction(Void)
   {
      var _loc3_ = this.actions_array.shift();
      if(_loc3_ != null && this[_loc3_.name] != null)
      {
         this[_loc3_.name](_loc3_.arg);
      }
      if(this.actions_array.length == 0)
      {
         this.stopWalking();
         if(this.isActive)
         {
            if(this.isHenchman && this.owner.sId == "day")
            {
               this.container_mc.gotoAndStop(1);
            }
            else
            {
               _global.clearTimeout(this.nIdleTimeout);
               this.nIdleTimeout = _global.setTimeout(this,"startIdleAnimation",5000);
            }
            if(this.isVisible && this.isBot && this.isWalker && !this.isHunter && !this.isGuest)
            {
               this.walking();
            }
         }
      }
   }
   function walkToNode(__n, __path)
   {
      _global.clearTimeout(this.nChangePathTimeout);
      _global.clearTimeout(this.nWalkTimeout);
      if(!this.isActive)
      {
         return false;
      }
      if(this.node.x == __n.x && this.node.y == __n.y)
      {
         CLogger.trace("ATTEMPT TO WALK TO THE SAME NODE! " + this);
         this.addAction({name:"checkEventsForNode",arg:this.node});
         return false;
      }
      if((this.speed.x != 0 || this.speed.y != 0) && this.target.node != null && this.target.node.x == __n.x && this.target.node.x == __n.x)
      {
         CLogger.trace("ALREADY WALK TO THIS NODE! " + this);
         return false;
      }
      this.clearActions();
      var _loc5_;
      var _loc11_;
      if(__path != null && __path.length > 0)
      {
         _loc5_ = __path.slice();
      }
      else
      {
         _loc11_ = !((this.speed.x != 0 || this.speed.y != 0) && this.target.node != null) ? this.node : this.target.node;
         _loc5_ = this.owner.grid_mc.pathFinder.getPath(_loc11_,__n);
      }
      if(this.isQuestBot)
      {
         CLogger.trace("*** walkToNode: path_array " + _loc5_.length);
      }
      var _loc4_;
      var _loc3_;
      if(_loc5_.length > 0)
      {
         if(this.walkTarget == null || this.walkTarget.x != _loc5_[0].x || this.walkTarget.y != _loc5_[0].y)
         {
            this.clearEvents();
         }
         this.walkTarget = {x:_loc5_[0].x,y:_loc5_[0].y};
         _loc5_.reverse();
         _loc5_.shift();
         _loc4_ = _loc5_.length;
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            this.addAction({name:"stepToNode",arg:{n:_loc5_[_loc3_],run:(!(_loc4_ < this.MIN_NODES_TO_RUN || _loc3_ == _loc4_ - 1) ? true : false)}});
            _loc3_ = _loc3_ + 1;
         }
         if(!this.walk_bln && this.walk_snf != null)
         {
            this.walk_snf.playSound(1000);
            this.walk_bln = true;
         }
         if(!this.isBot)
         {
            this.showWaypoint(__n);
         }
      }
      return _loc5_.length > 0;
   }
   function showWaypoint(__n)
   {
   }
   function hideWaypoint(Void)
   {
   }
   function stopWalking(Void)
   {
      this.clearActions();
      this.walkTarget = null;
      if(!this.isBot)
      {
         this.hideWaypoint();
      }
      else if(!this.isHenchman)
      {
         this.isRunner = false;
      }
      this.stopSound();
   }
   function stopSound(Void)
   {
      if(this.walk_snf != null)
      {
         this.walk_snf.stopSound();
      }
      this.walk_bln = false;
   }
   function stepToNode(__arg)
   {
      var _loc9_;
      if(!this.owner.grid_mc.isNodeFree(__arg.n))
      {
         this.clearActions();
         this.stopSound();
         if(this.walkTarget != null)
         {
            _loc9_ = this.owner.grid_mc.getCrdDistance(__arg.n,this.walkTarget);
            if(_loc9_.dx <= 1 && _loc9_.dy <= 1)
            {
               if(this.isHenchman && this.isHunter)
               {
                  this.hunt();
               }
               else if(this.isBot)
               {
                  this.walking();
               }
            }
            else
            {
               this.changePath(this.walkTarget,1);
            }
         }
         return undefined;
      }
      var _loc7_ = this.owner.grid_mc.getCrdForNode(__arg.n);
      this.owner.globalToLocal(_loc7_);
      this.target.x = _loc7_.x;
      this.target.y = _loc7_.y;
      this.target.node = __arg.n;
      var _loc6_ = !(this.isRunner && __arg.run) ? this.WALK_STEPS : this.RUN_STEPS;
      this.speed.x = Math.round(10 * (this.target.x - this._x) / _loc6_) / 10;
      this.speed.y = Math.round(10 * (this.target.y - this._y) / _loc6_) / 10;
      var _loc2_ = 0;
      while(_loc2_ < _loc6_)
      {
         this.insertAction({name:"doStep",arg:__arg.run});
         _loc2_ = _loc2_ + 1;
      }
      var _loc8_ = this.getNewDirection({x:this._x,y:this._y},this.target);
      if(_loc8_ != this.sAniLable)
      {
         this.rotateTo(_loc8_);
      }
      this.nStep = 0;
      this.dispatchNextNode(__arg.n);
   }
   function rotateTo(__newDir)
   {
      var _loc5_ = this.getRotations(this.sAniLable,__newDir);
      var _loc6_;
      var _loc2_;
      if(_loc5_.length > 0)
      {
         _loc5_.reverse();
         _loc6_ = _loc5_.length;
         _loc2_ = 0;
         while(_loc2_ < _loc6_)
         {
            this.insertAction({name:"rotate",arg:_loc5_[_loc2_]});
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function rotate(__newLable)
   {
      if(__newLable == null || __newLable == "")
      {
         return undefined;
      }
      if(__newLable.indexOf("_to_") == -1)
      {
         this.sAniLable = __newLable;
      }
      this.container_mc.gotoAndStop(this.ani_lables_array[__newLable]);
   }
   function getRotations(__oldDir, __newDir)
   {
      var _loc4_ = new Array();
      if(__newDir == __oldDir)
      {
         return _loc4_;
      }
      var _loc8_ = __oldDir != "stop" ? __oldDir : "down";
      var _loc9_ = __newDir != "stop" ? __newDir : "down";
      var _loc6_ = -1;
      var _loc5_ = -1;
      var _loc7_ = this.rotation_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc7_)
      {
         if(this.rotation_array[_loc2_] == _loc8_)
         {
            _loc6_ = _loc2_;
         }
         if(this.rotation_array[_loc2_] == _loc9_)
         {
            _loc5_ = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc12_ = _loc5_ - _loc6_;
      var _loc3_ = new Array();
      if(Math.abs(_loc12_) < Math.ceil(_loc7_ / 2))
      {
         if(_loc5_ > _loc6_)
         {
            _loc3_ = this.rotation_array.slice(_loc6_,_loc5_ + 1);
         }
         else
         {
            _loc3_ = this.rotation_array.slice(_loc5_,_loc6_ + 1);
            _loc3_.reverse();
         }
      }
      else if(_loc5_ > _loc6_)
      {
         _loc3_ = this.rotation_array.slice(_loc5_);
         _loc3_ = _loc3_.concat(this.rotation_array.slice(0,_loc6_ + 1));
         _loc3_.reverse();
      }
      else
      {
         _loc3_ = this.rotation_array.slice(_loc6_);
         _loc3_ = _loc3_.concat(this.rotation_array.slice(0,_loc5_ + 1));
      }
      _loc7_ = _loc3_.length;
      if(_loc7_ == 1)
      {
         _loc4_.push(_loc3_[0]);
      }
      else
      {
         _loc2_ = 1;
         while(_loc2_ < _loc7_)
         {
            _loc4_.push(_loc3_[_loc2_ - 1] + "_to_" + _loc3_[_loc2_]);
            _loc4_.push(_loc3_[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
      }
      if(__newDir == "stop")
      {
         _loc4_.push("stop");
      }
      return _loc4_;
   }
   function getNewDirection(__oldCrd, __newCrd)
   {
      var _loc1_ = "";
      if(__newCrd.y == __oldCrd.y)
      {
         if(__newCrd.x > __oldCrd.x)
         {
            _loc1_ = "right";
         }
         else
         {
            _loc1_ = "left";
         }
      }
      else if(__newCrd.x == __oldCrd.x)
      {
         if(__newCrd.y > __oldCrd.y)
         {
            _loc1_ = "down";
         }
         else
         {
            _loc1_ = "up";
         }
      }
      else if(__newCrd.x != __oldCrd.x && __newCrd.y != __oldCrd.y)
      {
         if(__newCrd.x > __oldCrd.x)
         {
            if(__newCrd.y > __oldCrd.y)
            {
               _loc1_ = "right_down";
            }
            else
            {
               _loc1_ = "right_up";
            }
         }
         else if(__newCrd.y > __oldCrd.y)
         {
            _loc1_ = "left_down";
         }
         else
         {
            _loc1_ = "left_up";
         }
      }
      if(_loc1_ == "")
      {
         _loc1_ = "stop";
      }
      return _loc1_;
   }
   function doStep(__run)
   {
      var _loc5_ = !(this.isRunner && __run) ? this.nStep : this.nStep * 2 + 1;
      var _loc4_ = !(this.isRunner && __run) ? this.WALK_STEPS : this.RUN_STEPS;
      var _loc3_ = !(this.isRunner && __run) ? this.CHANGE_DEPTH_STEP : Math.floor(this.CHANGE_DEPTH_STEP / 2);
      this.container_mc.gotoAndStop(this.ani_lables_array[this.sAniLable] + _loc5_);
      this.nStep++;
      if(this.nStep >= _loc4_)
      {
         this.target.node = null;
         this._x = this.target.x;
         this._y = this.target.y;
         this.speed.x = 0;
         this.speed.y = 0;
         this.checkEventsForNode(this.node);
         this.dispatchNewNode();
         if(this.actions_array.length > 0)
         {
            this.drawFootprints(2);
         }
      }
      else
      {
         if(this.nStep == _loc3_)
         {
            this.owner.grid_mc.setNodeFree(this.node);
            this.node = this.target.node;
            this.owner.grid_mc.changeDepth(this);
            if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
            {
               this.owner.grid_mc.setNodeBusy(this.node,this);
            }
            this.drawFootprints(1);
         }
         if(this.speed.x != 0)
         {
            this._x += this.speed.x;
         }
         if(this.speed.y != 0)
         {
            this._y += this.speed.y;
         }
      }
      if(this.isBot == false)
      {
         this.owner.shiftScreen({x:this._x,y:this._y});
      }
      if(this.car_hit_area != null)
      {
         this.car_hit_area._x = this._x * 0.1;
         this.car_hit_area._y = this._y * 0.1;
      }
   }
   function dispatchNewNode(Void)
   {
   }
   function dispatchNextNode(__n)
   {
   }
   function startIdleAnimation(Void)
   {
      if(!this.isActive || !this.isVisible)
      {
         return undefined;
      }
      if(this.container_mc._currentframe == this.ani_lables_array.stop)
      {
         if(this.container_mc.idle_mc._currentframe > 1)
         {
            _global.clearTimeout(this.nIdleTimeout);
            this.nIdleTimeout = _global.setTimeout(this,"startIdleAnimation",5000);
         }
      }
      else
      {
         this.addAction({name:"rotateTo",arg:"stop"});
      }
      this.addAction({name:"playIdleAnimation",arg:this.idle_lables_array[Math.floor(Math.random() * this.idle_lables_array.length)]});
   }
   function playIdleAnimation(__label)
   {
      this.container_mc.nRepeat = Math.floor(Math.random() * 3) + 1;
      this.container_mc.idle_mc.gotoAndPlay(__label);
   }
   function startWalkingDemo(__lable)
   {
      this.addAction({name:"rotateTo",arg:__lable});
      this.nStep = 0;
      var _loc2_ = 0;
      while(_loc2_ < this.WALK_STEPS)
      {
         this.addAction({name:"playWalkingDemo",arg:this.nStep});
         this.nStep++;
         _loc2_ = _loc2_ + 1;
      }
   }
   function playWalkingDemo(step)
   {
      this.container_mc.gotoAndStop(this.ani_lables_array[this.sAniLable] + step);
   }
   function changePath(__n, __cnt)
   {
      _global.clearTimeout(this.nChangePathTimeout);
      _global.clearTimeout(this.nWalkTimeout);
      if(__n == null || !this.isActive || !this.isHenchman && !this.isVisible)
      {
         return undefined;
      }
      if(__cnt > 10 && !this.isQuestBot)
      {
         CLogger.trace("CFunkey:: Can\'t finish walking to " + __n.x + ":" + __n.y);
         if(this.isHenchman && this.isHunter)
         {
            this.hunt();
         }
         else if(this.isBot)
         {
            this.walking();
         }
         return undefined;
      }
      var _loc4_ = this.owner.grid_mc.pathFinder.getPath(this.node,__n);
      if(_loc4_.length > 0)
      {
         this.walkToNode(__n);
      }
      else
      {
         this.nChangePathTimeout = _global.setTimeout(this,"changePath",2000,__n,__cnt + 1);
      }
   }
   function walking(Void)
   {
   }
   function hunt(__n)
   {
   }
   function checkEventsForNode(__n)
   {
      if(this.events_array.length == 0)
      {
         return undefined;
      }
      var _loc4_ = new Array();
      var _loc3_ = this.events_array.length;
      var _loc2_ = _loc3_ - 1;
      while(_loc2_ >= 0)
      {
         if(this.events_array[_loc2_].node.x == __n.x && this.events_array[_loc2_].node.y == __n.y)
         {
            _loc4_.push(this.events_array[_loc2_]);
            this.events_array.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ - 1;
      }
      _loc3_ = _loc4_.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.owner.runEvent(_loc4_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function addEvent(ev)
   {
      CLogger.trace("CFunkey::addEvent: " + ev.method + " node=" + this.node.x + "/" + this.node.y);
      if(ev == null)
      {
         return undefined;
      }
      var _loc4_ = this.events_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.events_array[_loc2_].node.method == ev.node.method && this.events_array[_loc2_].node.x == ev.node.x && this.events_array[_loc2_].node.y == ev.node.y)
         {
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      this.events_array.push(ev);
   }
   function hasEvents(Void)
   {
      return this.events_array.length > 0;
   }
   function clearEvents(Void)
   {
      this.events_array = new Array();
   }
   function updateDirtLevel(__level)
   {
      if(this.data.special != "0")
      {
         this.nDirtLevel = __level;
         this.removeDirt();
         return undefined;
      }
      this.nNewDirtLevel = __level;
      if(this.nNewDirtLevel > this.nDirtLevel)
      {
         this.dirt_switching_mc = this.createEmptyMovieClip("dirt_switching_mc",this.AVATAR_DEPTH + 2);
         this.dirt_switching_mc.loadMovie(this.PATH_BITTY + "dirt_switching.swf");
      }
      else
      {
         this.switchingDirtLevel();
      }
   }
   function switchingDirtLevel(Void)
   {
      var _loc2_ = this.nDirtLevel;
      this.nDirtLevel = this.nNewDirtLevel;
      if(this.nNewDirtLevel == 0)
      {
         this.removeDirt();
         this.setFootPrintsColor(null);
         if(_loc2_ != null && _loc2_ > 0)
         {
            this.loadAvatar(this.data.url);
         }
      }
      else
      {
         if(_loc2_ == null)
         {
            _loc2_ = 0;
         }
         else if(this.nNewDirtLevel > _loc2_)
         {
            if(this.owner._visible)
            {
               this.owner.root.toolBar_mc.showMessage(this.owner.root.MsgMng.getMsgById("dirt_up"));
               this.playDirtUpSFX("dirt_" + this.nNewDirtLevel);
            }
         }
         this.setFootPrintsColor(10053171);
         this.halo_mc.gotoAndStop("hidden");
         if(this.nNewDirtLevel == 1)
         {
            this.dirt_mc.removeMovieClip();
         }
         else
         {
            if(this.dirt_mc == null)
            {
               this.dirt_mc = this.createEmptyMovieClip("dirt_mc",this.DIRT_DEPTH);
            }
            this.dirt_mc.loadMovie(this.PATH_BITTY + "dirt" + (this.nNewDirtLevel != 5 ? this.nNewDirtLevel : 4) + ".swf");
         }
         if(this.nNewDirtLevel == 5 && _loc2_ < 5)
         {
            this.loadAvatar(this.sDirt5_url);
         }
      }
   }
   function removeDirt(Void)
   {
      this.dirt_mc.removeMovieClip();
      this.setFootPrintsColor(null);
      this.halo_mc.gotoAndStop(!this.isBot ? "player" : "bot");
   }
   function playDirtUpSFX(id)
   {
      this.attachMovie("soundfx_mc","dirtup_sfx",this.SOUNDS_DEPTH + 2);
      this.dirtup_sfx.bStartAfterLoading = true;
      this.dirtup_sfx.init(id);
      this.owner.addSFXSound(this.dirtup_sfx);
   }
   function drawFootprints(__foot)
   {
      if(this.nFP_Color == null || this.data.special != "0")
      {
         return undefined;
      }
      this.addFootprints(__foot);
   }
   function setFootPrintsColor(__color)
   {
      this.nFP_Color = __color;
   }
   function getFootPrintsColor(Void)
   {
      return this.nFP_Color;
   }
   function addFootprints(__foot)
   {
      var _loc5_;
      if(this.sAniLable == "left_down" || this.sAniLable == "left" || this.sAniLable == "left_up" || this.sAniLable == "up")
      {
         _loc5_ = __foot != 1 ? "_right" : "_left";
      }
      else
      {
         _loc5_ = __foot != 1 ? "_left" : "_right";
      }
      this.nFP_Cnt = this.nFP_Cnt < 50 ? this.nFP_Cnt + 1 : 1;
      var _loc4_ = this.owner.getInstanceAtDepth(this.getDepth() - __foot);
      if(_loc4_ != null)
      {
         _loc4_.removeMovieClip();
      }
      var _loc2_ = this.owner.attachMovie("fp_" + this.sAniLable + _loc5_ + "_mc","fp" + this.nFP_Cnt + "_mc",this.getDepth() - __foot);
      _loc2_._x = this._x;
      _loc2_._y = this._y;
      this.setAdvancedColor(_loc2_,this.nFP_Color);
      _loc2_.cnt = this.nFP_Cnt;
      _loc2_.onEnterFrame = function()
      {
         if(this._alpha <= 10)
         {
            if(this.getDepth() < 1000)
            {
               this.removeMovieClip();
            }
            else
            {
               this.swapDepths(this._parent.GRID_DEPTH + this.cnt);
            }
         }
         else
         {
            this._alpha = Math.round(this._alpha - 3);
         }
      };
   }
   function setAdvancedColor(__clip, __color)
   {
      if(__clip == null || __color == null)
      {
         return undefined;
      }
      var _loc1_ = new Color(__clip);
      _loc1_.setRGB(__color);
   }
   function clickOnBot(Void)
   {
      CLogger.trace("CFunkey::clickOnBot: " + this._xQuestData);
      var _loc3_;
      var _loc2_;
      if(this.isQuestBot)
      {
         this.owner.bitty_mc.stopWalking();
         if(this._aQuestPath == null)
         {
            if(this._xQuestData != null && Math.abs(this.owner.bitty_mc.node.x - this.node.x) <= 1 && Math.abs(this.owner.bitty_mc.node.y - this.node.y) <= 1)
            {
               this.stopWalking();
               this.playBotSound();
               this.owner.root.QuestMng.runIt(this._xQuestData);
               if(this.owner.root.popupMng_mc.getPopupByType("quest") != null)
               {
                  this.setActive(false);
                  this.owner.bitty_mc.setActive(false);
                  if(this.owner.sType == "zone")
                  {
                     this.owner.henchmanStopHunting();
                  }
               }
            }
            else
            {
               this.owner.bitty_mc.walkToNode(this.node);
               _loc3_ = this.owner.grid_mc.getNeighbors(this.node);
               _loc2_ = 0;
               while(_loc2_ < _loc3_.length)
               {
                  if(_loc3_[_loc2_].path)
                  {
                     this.owner.bitty_mc.addEvent({node:_loc3_[_loc2_],owner:this,method:"clickOnBot",arg:[]});
                  }
                  _loc2_ = _loc2_ + 1;
               }
            }
         }
         return undefined;
      }
      var _loc6_;
      var _loc5_;
      var _loc8_;
      var _loc7_;
      if(this.owner.sType == "zone")
      {
         _loc6_ = Math.abs(this.owner.bitty_mc.node.x - this.node.x);
         _loc5_ = Math.abs(this.owner.bitty_mc.node.y - this.node.y);
         _loc8_ = this.owner.bitty_mc.getData().id;
         if(_loc6_ < 3 && _loc5_ < 3 && this.owner.sId == "realm" && this.data.special == "2" && !this.isHunter)
         {
            this.owner.henchmanCatchBitty(this);
         }
         if(this.data.special == "4")
         {
            if(_loc6_ < 3 && _loc5_ < 3)
            {
               this.stopWalking();
               this.setActive(false);
               if(this.owner.user_cls.findMilestone("53") == null)
               {
                  this.owner.root.popupMng_mc.openMilestonePopup("53",null,this,"clickOnBot",null);
                  this.owner.root.toolBar_mc.showTrunk();
               }
               else
               {
                  this.owner.root.popupMng_mc.openSmartPopup("trunk_ask",{wizard:this});
               }
            }
            else
            {
               this.showBotChat();
            }
            return undefined;
         }
         if(_loc6_ < 2 && _loc5_ < 2 && this.nCoins > 0 && ((this.owner.sId == "city" || this.owner.sId == "lava" || this.owner.sId == "space" || this.owner.sId == "underwater") && _loc8_ == "000000CF" || this.owner.sId == "island" && _loc8_ == "000000F6"))
         {
            this.owner.root.popupMng_mc.openBlock();
            this.setActive(false);
            this.owner.bitty_mc.stopWalking();
            _loc7_ = this.getNewDirection({x:this.owner.bitty_mc._x,y:this.owner.bitty_mc._y},{x:this._x,y:this._y});
            this.owner.bitty_mc.addAction({name:"rotateTo",arg:_loc7_});
            this.owner.bitty_mc.addAction({name:"showFight",arg:{funkey:this,url:this.PATH_BITTY + this.data.url,dir:_loc7_,coins:1}});
            this.nCoins -= 1;
            return undefined;
         }
      }
      this.showBotChat();
   }
   function showBotChat(Void)
   {
      if(this.bubble_mc != null)
      {
         return undefined;
      }
      var _loc7_ = "";
      var _loc3_;
      var _loc8_;
      var _loc6_;
      var _loc5_;
      var _loc4_;
      var _loc2_;
      if(this.isGuest && this.guestName != null)
      {
         _loc7_ = this.owner.root.MsgMng.getMsgById("hello_guest",[this.guestName]);
      }
      else
      {
         _loc3_ = this.data.rarity != 0 ? this.owner._DataMng.getNormalFunkeyByName(this.data.name) : this.data;
         if(_loc3_ != null && _loc3_.aBotChat != null)
         {
            _loc8_ = this.owner.bitty_mc.getData();
            _loc6_ = !(_loc8_ != null && (_loc8_.mega || _loc8_.special != "0") && this.data.special != "4") ? "" : _loc8_.id;
            _loc5_ = new Array();
            _loc4_ = _loc3_.aBotChat.length;
            _loc2_ = 0;
            while(_loc2_ < _loc4_)
            {
               if(_loc3_.aBotChat[_loc2_].id == _loc6_)
               {
                  _loc5_.push(_loc3_.aBotChat[_loc2_].phrase);
               }
               _loc2_ = _loc2_ + 1;
            }
            _loc4_ = _loc5_.length;
            if(_loc4_ > 0)
            {
               _loc7_ = _loc5_[Math.floor(Math.random() * _loc4_)];
            }
         }
      }
      if(_loc7_ != "")
      {
         this.bubble_mc = new CChatBubble(_loc7_,this);
      }
      this.playBotSound();
   }
   function playBotSound(Void)
   {
      var _loc2_ = "bchat_" + this.data.name.toLowerCase();
      if(this.chat_sfx == null)
      {
         this.assignBotSound(_loc2_);
      }
      else if(this.chat_sfx.sId == _loc2_)
      {
         this.chat_sfx.playSound(1);
      }
      else
      {
         this.chat_sfx.removeMovieClip();
         this.assignBotSound(_loc2_);
      }
   }
   function assignBotSound(soundID)
   {
      if(this.chat_sfx == null)
      {
         this.attachMovie("soundfx_mc","chat_sfx",this.SOUNDS_DEPTH + 3);
         this.chat_sfx.bStartAfterLoading = true;
         this.owner.addSFXSound(this.chat_sfx);
      }
      this.chat_sfx.init(soundID);
   }
   function showFight(__arg)
   {
      CLogger.trace("CFunkey::showFight: " + this);
      this.bInFight = true;
      this.mcFightWithFunkey = __arg.funkey;
      if(this.owner.bitty_mc == this)
      {
         if(__arg.dir != null)
         {
            this.nSaveFrame = this.container_mc._currentframe;
            this.nLoseCoins = __arg.coins;
            this.container_mc.funkeyURL = __arg.url;
            this.container_mc.mcFightWithFunkey = this.mcFightWithFunkey;
            this.container_mc.gotoAndStop("steal_" + __arg.dir);
         }
      }
      else
      {
         if(__arg.dir != null)
         {
            this.nSaveFrame = this.container_mc._currentframe;
            this.container_mc.gotoAndStop("fight_" + __arg.dir);
            _global.setTimeout(this,"loadFunkey4Fight",50,__arg.url);
         }
         if(__arg.coins != null)
         {
            this.nLoseCoins = __arg.coins;
            _global.setTimeout(this,"stealCoins",200,__arg.coins);
         }
      }
   }
   function stealCoins(__coins)
   {
      CLogger.trace("CFunkey::stealCoins:: " + __coins);
      this.container_mc.counting1_mc.num = __coins;
      this.container_mc.counting1_mc.gotoAndPlay(1);
      if(__coins > 1)
      {
         this.container_mc.counting2_mc.num = __coins - 1;
         _global.setTimeout(this.container_mc.counting2_mc,"gotoAndPlay",350,1);
      }
      if(__coins > 2)
      {
         this.container_mc.counting3_mc.num = __coins - 2;
         _global.setTimeout(this.container_mc.counting3_mc,"gotoAndPlay",700,1);
      }
      if(this.steal_sfx == null)
      {
         this.attachMovie("soundfx_mc","steal_sfx",this.SOUNDS_DEPTH + 4);
         this.steal_sfx.bStartAfterLoading = true;
         this.owner.addSFXSound(this.chat_sfx);
         this.steal_sfx.init("coin_steal");
      }
      else
      {
         this.steal_sfx.playSound(1);
      }
   }
   function stopFight(Void)
   {
      CLogger.trace("CFunkey::stopFight: " + this.bInFight + " " + this.nSaveFrame);
      if(!this.bInFight)
      {
         return undefined;
      }
      this.steal_sfx.stopSound();
      this.bInFight = false;
      this.container_mc.gotoAndStop(this.nSaveFrame);
      this.mcFightWithFunkey._visible = true;
      if(this.owner.bitty_mc == this)
      {
         this.owner.changeBalance(this.nLoseCoins,"coins");
         this.mcFightWithFunkey.setActive(true);
         this.owner.root.popupMng_mc.closeBlock();
      }
      else
      {
         this.owner.changeBalance(-1 * this.nLoseCoins,"coins");
         this.owner.henchmanFreesBitty(this.nLoseCoins);
      }
   }
   function loadFunkey4Fight(__funkeyUrl)
   {
      CLogger.trace("CFunkey::loadFunkey4Fight:: " + __funkeyUrl);
      this.container_mc.funkey_mc._visible = false;
      this.container_mc.createEmptyMovieClip("loader_mc",this.FIGHT_DEPTH);
      this.container_mc.loader_mc.onEnterFrame = function()
      {
         if(this._parent.funkey_mc.getBytesTotal() == this._parent.funkey_mc.getBytesLoaded() && this._parent.funkey_mc._width > 0)
         {
            this._parent._parent.mcFightWithFunkey._visible = false;
            this._parent.funkey_mc.gotoAndStop("shake");
            this._parent.funkey_mc._visible = true;
            this.onEnterFrame = null;
         }
      };
      this.container_mc.funkey_mc.loadMovie(__funkeyUrl);
   }
}
