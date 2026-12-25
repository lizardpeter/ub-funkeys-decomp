class CNative extends CBot
{
   var _x;
   var _y;
   var addAction;
   var attachMovie;
   var getNextHighestDepth;
   var isActive;
   var isHunter;
   var isNative;
   var isRunner;
   var isVisible;
   var isWalker;
   var nWalkTimeout;
   var node;
   var owner;
   var steal_sfx;
   var unwatch;
   var walkToNode;
   var wasHunter;
   var watch;
   var nLoseCoins = 0;
   var bInFight = false;
   var nSaveFrame = 1;
   function CNative()
   {
      super();
   }
   function init()
   {
      super.init();
      this.isNative = true;
      this.isHunter = false;
      this.wasHunter = false;
      this.isRunner = true;
      this.unwatch("isVisible");
      this.isVisible = false;
      this.watch("isVisible",this.onVisibleChanged,this);
      this.addAction({name:"rotateTo",arg:"stop"});
   }
   function initSFX(Void)
   {
      this.attachMovie("soundfx_mc","steal_sfx",this.getNextHighestDepth());
      this.steal_sfx.init("coin_steal");
   }
   function onVisibleChanged(prop, oldVal, newVal, owner)
   {
      if(oldVal != newVal)
      {
         if(newVal == true)
         {
            if(!owner.isHunter)
            {
               if(this.isWalker)
               {
                  owner.walking();
               }
               else
               {
                  owner.addAction({name:"initImmobileNative",arg:null});
               }
            }
            else
            {
               owner.hunt();
            }
            owner.loadAvatar(owner.data.url);
         }
         else if(!owner.isHunter)
         {
            if(owner.isHenchman)
            {
               owner.owner.removeHenchman(this);
            }
            else
            {
               if(this.isWalker)
               {
                  owner.stopWalking();
               }
               else
               {
                  owner.clearActions();
               }
               owner.unloadAvatar();
            }
         }
      }
      return newVal;
   }
   function walking(Void)
   {
      CLogger.trace("CNative::walking: " + this + " " + this.isActive);
      if(this.isActive == false)
      {
         return undefined;
      }
      var _loc3_ = {x:this._x,y:this._y};
      this.owner.localToGlobal(_loc3_);
      var _loc5_ = {x:_loc3_.x - 300,y:_loc3_.y - 300};
      var _loc7_ = {x:_loc3_.x + 300,y:_loc3_.y + 300};
      var _loc4_ = this.owner.grid_mc.getRandomNode(_loc5_,_loc7_);
      CLogger.trace("CNative::walking: " + _loc4_);
      var _loc6_;
      if(_loc4_ != null)
      {
         _loc6_ = this.owner.grid_mc.pathFinder.getPath(this.node,_loc4_);
         if(_loc6_.length > 0)
         {
            this.walkToNode(_loc4_);
            return undefined;
         }
      }
      _global.clearTimeout(this.nWalkTimeout);
      this.nWalkTimeout = _global.setTimeout(this,"walking",1000);
   }
   function hunt(__n)
   {
      CLogger.trace("CNative::hunt: " + this.node.x + " " + this.node.y);
      if(!this.isActive)
      {
         return undefined;
      }
      var _loc3_ = __n != null ? __n : this.owner.bitty_mc.node;
      var _loc4_;
      if(_loc3_ != null)
      {
         _loc4_ = this.owner.grid_mc.pathFinder.getPath(this.node,_loc3_);
         if(_loc4_.length <= 0)
         {
            if(this.isVisible == true)
            {
               this.owner.henchmanStopHunting();
            }
            else
            {
               this.owner.removeHenchman();
               this.owner.initHunting();
            }
            return undefined;
         }
         _global.clearTimeout(this.nWalkTimeout);
         this.nWalkTimeout = _global.setTimeout(this,"walkToNode",33,_loc3_);
      }
      else
      {
         this.owner.removeHenchman();
         this.owner.initHunting();
      }
   }
   function initImmobileNative(Void)
   {
      if(this.isActive == false || this.isVisible == false)
      {
         return undefined;
      }
      var _loc3_ = Math.floor(Math.random() * 5) * 1000;
      _global.setTimeout(this,"addAction",_loc3_,{name:"startIdleAnimation",arg:null});
      _global.setTimeout(this,"initImmobileNative",_loc3_ + 5000);
   }
}
