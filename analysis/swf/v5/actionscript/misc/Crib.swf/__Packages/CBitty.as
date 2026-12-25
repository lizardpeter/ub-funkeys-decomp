class CBitty extends MovieClip
{
   var action_mc;
   var actions_array;
   var ani_lables_array;
   var avatar1_mc;
   var avatar2_mc;
   var busy;
   var container_mc;
   var data;
   var events_array;
   var halo_mc;
   var id;
   var idle_lables_array;
   var isActive;
   var isMoving;
   var isVisible;
   var isWalker;
   var loader_mc;
   var mask1_mc;
   var mask2_mc;
   var nChangePathTimeout;
   var nIdleTimeout;
   var nStep;
   var newAvatar_mc;
   var node;
   var offset;
   var oldAvatar_mc;
   var onEnterFrame;
   var owner;
   var rnd_directions_array;
   var rotation_array;
   var sAniLable;
   var speed;
   var target;
   var timeouts_array;
   var walkTarget;
   var walk_bln;
   var walk_snf;
   var isBot = false;
   var isHenchman = false;
   var isHunter = false;
   var defDirection = "stop";
   var WALK_STEPS = 10;
   var CHANGE_DEPTH_STEP = 6;
   var isRunner = false;
   var RUN_STEPS = 5;
   var MIN_NODES_TO_RUN = 5;
   var T = 0;
   var nLoseCoins = 0;
   var bInFight = false;
   var nSaveFrame = 1;
   function CBitty()
   {
      super();
      this.init();
   }
   function init()
   {
      this.owner = this._parent;
      if(utils.storages.CStaticStorage.getData("IS_EDITOR") == true && Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR_BITTY")) == false)
      {
         this.data = new Object({url:"UB.swf"});
      }
      this.isActive = true;
      this.isWalker = true;
      this.isMoving = false;
      this.isVisible = true;
      this.id = "";
      this.node = null;
      this.offset = {x:-29,y:-52};
      this.node = null;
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
      this.createEmptyMovieClip("loader_mc",10);
      this.loader_mc.onEnterFrame = null;
      this.createEmptyMovieClip("action_mc",15);
      this.action_mc.onEnterFrame = this.nextAction;
      if(this.data != null)
      {
         _global.setTimeout(this,"setData",100,this.data);
      }
      _global.setTimeout(this,"initHalo",100);
      _global.setTimeout(this,"initSFX",100);
   }
   function initSFX(Void)
   {
      this.attachMovie("soundfx_mc","walk_snf",20);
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
   function initHalo(Void)
   {
      if(this.halo_mc == null)
      {
         this.createEmptyMovieClip("halo_mc",5);
      }
      this.halo_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + "halo.swf");
      if(this.isBot == false)
      {
         this.owner.createEmptyMovieClip("waypoint_mc",this.owner.grid_mc.getDepth() - 1);
         this.owner.waypoint_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + "waypoint.swf");
         this.hideWaypoint();
      }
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
      if(__flag != null)
      {
         this.isActive = __flag;
      }
   }
   function getActive(Void)
   {
      return this.isActive;
   }
   function setData(__data)
   {
      this.data = __data;
      if(this.isHenchman == true || this.isBot == false)
      {
         this.isRunner = true;
      }
      this.loadAvatar();
   }
   function getData(Void)
   {
      return this.data;
   }
   function setAniLable(__lable)
   {
      this.sAniLable = __lable;
   }
   function loadAvatar(Void)
   {
      CLogger.trace("BittyBite::loadAvatar: " + String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + this.data.url);
      if(this.isBot == false)
      {
         if(this.newAvatar_mc == null || this.newAvatar_mc == this.avatar2_mc)
         {
            this.newAvatar_mc = this.avatar1_mc;
            this.oldAvatar_mc = this.avatar2_mc;
         }
         else
         {
            this.newAvatar_mc = this.avatar2_mc;
            this.oldAvatar_mc = this.avatar1_mc;
         }
         this.mask1_mc._visible = false;
         this.mask2_mc._visible = false;
         this.gotoAndStop(1);
         this.newAvatar_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + this.data.url);
      }
      else
      {
         if(this.container_mc == null)
         {
            this.container_mc = this.createEmptyMovieClip("container_mc",100);
         }
         this.container_mc._x = this.offset.x;
         this.container_mc._y = this.offset.y;
         this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + this.data.url);
         this.container_mc._visible = false;
         this.newAvatar_mc = this.container_mc;
      }
      this.loader_mc.onEnterFrame = function()
      {
         if(this._parent.newAvatar_mc.getBytesTotal() == this._parent.newAvatar_mc.getBytesLoaded() && this._parent.newAvatar_mc._width > 0)
         {
            if(this._parent.isBot == false)
            {
               this._parent.startSwitchingAni();
            }
            else
            {
               this._parent.newAvatar_mc.gotoAndStop(this._parent.ani_lables_array[this._parent.sAniLable]);
               this._parent.newAvatar_mc._visible = true;
            }
            delete this.onEnterFrame;
         }
         else
         {
            this.newAvatar_mc._visible = false;
         }
      };
   }
   function startSwitchingAni(Void)
   {
      this.newAvatar_mc._visible = true;
      this.gotoAndPlay("switch");
      this.newAvatar_mc.gotoAndStop(this.ani_lables_array[this.sAniLable]);
   }
   function endSwitchingAni(Void)
   {
      this.avatar1_mc.swapDepths(this.avatar2_mc);
      this.container_mc = this.newAvatar_mc;
      if(this.oldAvatar_mc._width > 0)
      {
         this.oldAvatar_mc._visible = false;
         this.oldAvatar_mc.unloadMovie();
      }
   }
   function addAction(__action)
   {
      if(__action != undefined)
      {
         this.actions_array.push(__action);
         _global.clearTimeout(this.nIdleTimeout);
      }
   }
   function insertAction(__action)
   {
      if(__action != undefined)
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
      if(_loc3_ != undefined && this[_loc3_.name] != undefined)
      {
         this[_loc3_.name](_loc3_.arg);
      }
      if(this.actions_array.length == 0)
      {
         this.stopWalking();
         if(this.isActive == true)
         {
            if(this.isHenchman == false && this.isWalker == true)
            {
               _global.clearTimeout(this.nIdleTimeout);
               this.nIdleTimeout = _global.setTimeout(this,"startIdleAnimation",5000);
            }
            if(this.isVisible == true && this.isBot == true && this.isWalker == true && this.isHunter == false)
            {
               this.walking();
            }
         }
      }
   }
   function walkToNode(__n, __path)
   {
      if(this.isActive == false || this.isHenchman == false && this.isVisible == false)
      {
         return undefined;
      }
      if(this.node.x == __n.x && this.node.y == __n.y)
      {
         this.addAction({name:"checkEventsForNode",arg:this.node});
         return undefined;
      }
      this.clearActions();
      if(!this.walk_bln && this.walk_snf != null)
      {
         this.walk_snf.playSound(1000);
         this.walk_bln = true;
      }
      var _loc4_;
      var _loc12_;
      var _loc10_;
      if(__path != null && __path.length > 0)
      {
         _loc4_ = __path.slice();
      }
      else
      {
         _loc12_ = getTimer();
         _loc10_ = !((this.speed.x != 0 || this.speed.y != 0) && this.target.node != null) ? this.node : this.target.node;
         _loc4_ = this.owner.grid_mc.pathFinder.getPath(_loc10_,__n);
      }
      var _loc3_;
      var _loc2_;
      if(_loc4_.length > 0)
      {
         if(this.walkTarget == null || this.walkTarget.x != _loc4_[0].x || this.walkTarget.y != _loc4_[0].y)
         {
            this.clearEvents();
         }
         this.walkTarget = {x:_loc4_[0].x,y:_loc4_[0].y};
         _loc4_.reverse();
         _loc4_.shift();
         _loc3_ = _loc4_.length;
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.addAction({name:"stepToNode",arg:{n:_loc4_[_loc2_],run:(!(_loc3_ < this.MIN_NODES_TO_RUN || _loc2_ == _loc3_ - 1) ? true : false)}});
            _loc2_ = _loc2_ + 1;
         }
         if(this.isBot == false)
         {
            this.showWaypoint(__n);
         }
      }
   }
   function showWaypoint(__n)
   {
      var _loc2_ = this.owner.grid_mc.getCrdForNode(__n);
      this.owner.globalToLocal(_loc2_);
      this.owner.waypoint_mc._x = _loc2_.x;
      this.owner.waypoint_mc._y = _loc2_.y;
      var _loc3_ = this.owner.grid_mc.getDepthForNode(__n);
      if(_loc3_ > 0)
      {
         this.owner.waypoint_mc.swapDepths(_loc3_);
      }
   }
   function hideWaypoint(Void)
   {
      this.owner.waypoint_mc._x = -100;
      this.owner.waypoint_mc._y = -100;
   }
   function stopWalking(Void)
   {
      this.clearActions();
      this.walkTarget = null;
      if(this.isBot == false)
      {
         this.hideWaypoint();
      }
      else if(this.isHenchman == false)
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
      if(this.owner.grid_mc.isNodeFree(__arg.n) == false)
      {
         this.clearActions();
         if(this.walkTarget != null)
         {
            this.changePath(this.walkTarget,1);
         }
         return undefined;
      }
      var _loc7_ = this.owner.grid_mc.getCrdForNode(__arg.n);
      this.owner.globalToLocal(_loc7_);
      this.target.x = _loc7_.x;
      this.target.y = _loc7_.y;
      this.target.node = __arg.n;
      var _loc5_ = !(this.isRunner && __arg.run) ? this.WALK_STEPS : this.RUN_STEPS;
      this.speed.x = Math.round(10 * (this.target.x - this._x) / _loc5_) / 10;
      this.speed.y = Math.round(10 * (this.target.y - this._y) / _loc5_) / 10;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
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
      if(__newLable == undefined || __newLable == "")
      {
         return undefined;
      }
      if(__newLable.indexOf("_to_") == -1)
      {
         this.sAniLable = __newLable;
      }
      this.container_mc.gotoAndStop(this.ani_lables_array[__newLable]);
      if(this.newAvatar_mc != null && this.newAvatar_mc != this.container_mc)
      {
         this.newAvatar_mc.gotoAndStop(this.ani_lables_array[__newLable]);
      }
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
      var _loc2_ = !(this.isRunner && __run) ? this.nStep : this.nStep * 2 + 1;
      var _loc5_ = !(this.isRunner && __run) ? this.WALK_STEPS : this.RUN_STEPS;
      var _loc4_ = !(this.isRunner && __run) ? this.CHANGE_DEPTH_STEP : Math.floor(this.CHANGE_DEPTH_STEP / 2);
      this.container_mc.gotoAndStop(this.ani_lables_array[this.sAniLable] + _loc2_);
      if(this.newAvatar_mc != null && this.newAvatar_mc != this.container_mc)
      {
         this.newAvatar_mc.gotoAndStop(this.ani_lables_array[this.sAniLable] + _loc2_);
      }
      this.nStep++;
      if(this.nStep >= _loc5_)
      {
         this.target.node = null;
         this._x = this.target.x;
         this._y = this.target.y;
         this.speed.x = 0;
         this.speed.y = 0;
         this.checkEventsForNode(this.node);
         this.dispatchNewNode();
      }
      else
      {
         if(this.nStep == _loc4_)
         {
            this.owner.grid_mc.setNodeFree(this.node);
            this.node = this.target.node;
            this.owner.grid_mc.changeDepth(this);
            this.owner.grid_mc.setNodeBusy(this.node,this);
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
   }
   function dispatchNewNode(Void)
   {
      if(this.isBot == true)
      {
         this.owner.checkIsVisible(this);
         if(this.isHenchman)
         {
            this.owner.dispatchPlayersNode(this);
         }
      }
      else
      {
         this.owner.dispatchPlayersNode(this);
      }
   }
   function startIdleAnimation(Void)
   {
      if(this.isActive == false || this.isVisible == false)
      {
         return undefined;
      }
      var _loc3_ = Math.floor(Math.random() * this.idle_lables_array.length);
      var _loc2_ = this.idle_lables_array[_loc3_];
      this.container_mc.nRepeat = Math.floor(Math.random() * 3) + 1;
      this.addAction({name:"rotateTo",arg:"stop"});
      this.addAction({name:"playIdleAnimation",arg:_loc2_});
   }
   function playIdleAnimation(__lable)
   {
      this.container_mc.idle_mc.gotoAndPlay(__lable);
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
      if(__n == null)
      {
         return undefined;
      }
      if(this.isActive == false || this.isHenchman == false && this.isVisible == false)
      {
         return undefined;
      }
      if(__cnt > 10)
      {
         if(this.isHenchman == true && this.isHunter == true)
         {
            this.hunt();
         }
         else if(this.isBot == true)
         {
            this.walking();
         }
         return undefined;
      }
      var _loc4_;
      if(this.owner.grid_mc.isNodeFree(__n) == true)
      {
         _loc4_ = this.owner.grid_mc.pathFinder.getPath(this.node,__n);
         if(_loc4_.length > 0)
         {
            this.walkToNode(__n);
            return undefined;
         }
      }
      _global.clearTimeout(this.nChangePathTimeout);
      this.nChangePathTimeout = _global.setTimeout(this,"changePath",2000,__n,__cnt + 1);
   }
   function walking(Void)
   {
   }
   function hunt(__n)
   {
   }
   function checkEventsForNode(__n)
   {
      if(this.isBot == true)
      {
         return undefined;
      }
      var _loc4_ = this.events_array.length;
      var _loc2_ = _loc4_ - 1;
      while(_loc2_ >= 0)
      {
         if(this.events_array[_loc2_].node.x == __n.x && this.events_array[_loc2_].node.y == __n.y)
         {
            this.owner.runEvent(this.events_array[_loc2_]);
            this.events_array.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function addEvent(ev)
   {
      if(ev != null)
      {
         this.events_array.unshift(ev);
      }
   }
   function hasEvents(Void)
   {
      return this.events_array.length > 0;
   }
   function clearEvents(Void)
   {
      this.events_array = new Array();
   }
   function initImmobileBot(Void)
   {
      if(this.isActive == false || this.isVisible == false)
      {
         return undefined;
      }
      this.addAction({name:"rotateTo",arg:this.getRandomRotate()});
      var _loc3_ = (10 + Math.floor(Math.random() * 10)) * 1000;
      _global.setTimeout(this,"addAction",_loc3_,{name:"startIdleAnimation",arg:null});
      _global.setTimeout(this,"initImmobileBot",_loc3_ + 5000);
   }
   function getRandomRotate(Void)
   {
      var _loc2_ = Math.floor(Math.random() * this.rnd_directions_array.length);
      this.defDirection = this.rnd_directions_array[_loc2_];
      return this.defDirection;
   }
}
