class CBitty extends CFunkey
{
   var AVATAR_DEPTH;
   var CHANGE_DEPTH_STEP;
   var JAMMER_DEPTH;
   var MIN_NODES_TO_RUN;
   var PATH_BITTY;
   var RUN_STEPS;
   var SOUNDS_DEPTH;
   var WALK_STEPS;
   var _sAvatarURL;
   var _x;
   var _y;
   var addAction;
   var ani_lables_array;
   var appear_sfx;
   var attachMovie;
   var checkEventsForNode;
   var clearActions;
   var container_mc;
   var createEmptyMovieClip;
   var data;
   var getNewDirection;
   var insertAction;
   var isBot;
   var isGuided;
   var isOnCross;
   var isRunner;
   var isVisible;
   var jammer_mc;
   var loadingAvatar;
   var nDirtLevel;
   var nIdleTimeout;
   var nStep;
   var newAvatarURL;
   var node;
   var oJammer;
   var offset;
   var oldAvatarURL;
   var owner;
   var rotateTo;
   var sAniLable;
   var sDirt5_url;
   var speed;
   var switching_mc;
   var target;
   var updateDirtLevel;
   var walkTarget;
   function CBitty()
   {
      super();
   }
   function init()
   {
      super.init();
      this.isBot = false;
      this.isOnCross = false;
      this.oldAvatarURL = "";
      this.newAvatarURL = "";
      this.owner.createEmptyMovieClip("waypoint_mc",this.owner.grid_mc.getDepth() - 1);
      this.owner.waypoint_mc.loadMovie(this.PATH_BITTY + "waypoint.swf");
      this.hideWaypoint();
      var _loc4_ = this.owner.root.User.getDirtLevel();
      this.updateDirtLevel(_loc4_ != null ? _loc4_ : 0);
      _global.clearTimeout(this.nIdleTimeout);
      this.nIdleTimeout = _global.setTimeout(this,"startIdleAnimation",5000);
   }
   function loadAvatar(__url)
   {
      super.loadAvatar(__url);
      this._sAvatarURL = this.PATH_BITTY + (!(this.nDirtLevel == 5 && this.data.special == "0") ? __url : this.sDirt5_url);
      if(this.oldAvatarURL == "" || !this.isVisible || !this.owner._visible || this.oldAvatarURL == this._sAvatarURL)
      {
         this.loadingAvatar(this._sAvatarURL);
         this.updateDirtLevel(this.nDirtLevel);
      }
      else
      {
         this.showSwitching(this._sAvatarURL);
      }
   }
   function onAvatarLoaded(Void)
   {
      super.onAvatarLoaded();
      if(this.nDirtLevel == null)
      {
         this.nDirtLevel = 0;
      }
      this.updateDirtLevel(this.nDirtLevel);
   }
   function showSwitching(__url)
   {
      this.newAvatarURL = __url;
      this.switching_mc.removeMovieClip();
      this.switching_mc = this.createEmptyMovieClip("switching_mc",this.AVATAR_DEPTH + 1);
      this.switching_mc.loadMovie(this.PATH_BITTY + "switching.swf");
      if(this.appear_sfx == null)
      {
         this.attachMovie("soundfx_mc","appear_sfx",this.SOUNDS_DEPTH + 5);
         this.appear_sfx.bStartAfterLoading = true;
         this.appear_sfx.init("lightning");
      }
      else
      {
         this.appear_sfx.playSound(1);
      }
   }
   function endSwitching(Void)
   {
      this.container_mc._x = this.offset.x;
      this.container_mc._y = this.offset.y;
      this.container_mc._visible = true;
      this.switching_mc.removeMovieClip();
   }
   function showWaypoint(__n)
   {
      var _loc2_ = this.owner.grid_mc.getCrdForNode(__n);
      this.owner.globalToLocal(_loc2_);
      this.owner.waypoint_mc._x = _loc2_.x;
      this.owner.waypoint_mc._y = _loc2_.y;
      var _loc3_ = this.owner.grid_mc.getDepthForNode(__n) - 5;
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
   function dispatchNewNode(Void)
   {
      this.owner.dispatchPlayersNode(this);
   }
   function dispatchNextNode(__n)
   {
      this.owner.dispatchPlayersNextNode(__n);
   }
   function getCurrentNode(Void)
   {
      return this.node;
   }
   function setGuided(__flag)
   {
      this.isGuided = __flag;
   }
   function addJammer(url, jammer)
   {
      this.removeJammer();
      this.oJammer = jammer;
      this.jammer_mc = this.createEmptyMovieClip("jammer_mc",this.JAMMER_DEPTH);
      this.jammer_mc.loadMovie(url);
   }
   function removeJammer(Void)
   {
      this.jammer_mc.removeMovieClip();
      this.container_mc._visible = true;
   }
   function walkToNodeAsGhost(__n)
   {
      if(this.node.x == __n.x && this.node.y == __n.y)
      {
         this.addAction({name:"checkEventsForNode",arg:this.node});
         return undefined;
      }
      this.setGuided(false);
      this.clearActions();
      var _loc9_ = !((this.speed.x != 0 || this.speed.y != 0) && this.target.node != null) ? this.node : this.target.node;
      var _loc4_ = this.owner.grid_mc.pathFinder.getPath(_loc9_,__n,false);
      var _loc3_;
      var _loc2_;
      if(_loc4_.length > 0)
      {
         this.walkTarget = {x:_loc4_[0].x,y:_loc4_[0].y};
         _loc4_.reverse();
         _loc4_.shift();
         _loc3_ = _loc4_.length;
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.addAction({name:"stepToNodeAsGhost",arg:{n:_loc4_[_loc2_],run:(!(_loc3_ < this.MIN_NODES_TO_RUN || _loc2_ == _loc3_ - 1) ? true : false)}});
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function stepToNodeAsGhost(__arg)
   {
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
         this.insertAction({name:"doStepAsGhost",arg:__arg.run});
         _loc2_ = _loc2_ + 1;
      }
      var _loc8_ = this.getNewDirection({x:this._x,y:this._y},this.target);
      if(_loc8_ != this.sAniLable)
      {
         this.rotateTo(_loc8_);
      }
      this.nStep = 0;
   }
   function doStepAsGhost(__run)
   {
      var _loc5_ = !(this.isRunner && __run) ? this.nStep : this.nStep * 2 + 1;
      var _loc4_ = !(this.isRunner && __run) ? this.WALK_STEPS : this.RUN_STEPS;
      var _loc3_ = !(this.isRunner && __run) ? this.CHANGE_DEPTH_STEP : Math.floor(this.CHANGE_DEPTH_STEP / 2);
      this.container_mc.gotoAndStop(this.ani_lables_array[this.sAniLable] + _loc5_);
      this.nStep = this.nStep + 1;
      if(this.nStep >= _loc4_)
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
         if(this.nStep == _loc3_)
         {
            this.node = this.target.node;
            this.owner.grid_mc.changeDepth(this);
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
      this.owner.shiftScreen({x:this._x,y:this._y});
   }
}
