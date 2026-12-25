class CBot extends CFunkey
{
   var PATH_BITTY;
   var _aQuestPath;
   var _mcQuestIcon;
   var _name;
   var _oQuest;
   var _oWalkArea;
   var _sBotPhrase;
   var _x;
   var _xQuestData;
   var _xQuestWalkingData;
   var _y;
   var addAction;
   var container_mc;
   var data;
   var defDirection;
   var isActive;
   var isBot;
   var isHenchman;
   var isQuestBot;
   var isRunner;
   var isVisible;
   var isWalker;
   var loadingAvatar;
   var nChangePathTimeout;
   var nCoconuts;
   var nCoins;
   var nDirtLevel;
   var nIdleTimeout;
   var nWalkTimeout;
   var node;
   var oldAvatarURL;
   var owner;
   var rnd_directions_array;
   var sDirt5_url;
   var timeouts_array;
   var walkToNode;
   var watch;
   function CBot()
   {
      super();
   }
   function init()
   {
      super.init();
      this.isBot = true;
      this.nCoins = 0;
      this.nCoconuts = 0;
      this.watch("isVisible",this.onVisibleChanged,this);
   }
   function destroy(Void)
   {
      super.destroy();
      this.removeQuestIcon();
   }
   function onVisibleChanged(prop, oldVal, newVal, owner)
   {
      if(oldVal != newVal)
      {
         if(newVal == true)
         {
            if(owner.isWalker)
            {
               owner.walking();
            }
            else
            {
               owner.addAction({name:"initImmobileBot",arg:null});
            }
            owner.loadAvatar(owner.data.url);
         }
         else if(owner.isQuestBot)
         {
            if(owner._aQuestPath != null)
            {
               owner.stopWalking();
               owner.owner.root.QuestMng.checkEvents("missbot",this._oQuest._sID);
            }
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
      return newVal;
   }
   function loadAvatar(__url)
   {
      var _loc2_ = this.PATH_BITTY + (!(this.nDirtLevel != null && this.nDirtLevel == 5 && this.data.special == "0") ? __url : this.sDirt5_url);
      this.loadingAvatar(_loc2_);
   }
   function unloadAvatar(Void)
   {
      this.oldAvatarURL = null;
      this.container_mc.removeMovieClip();
      this.container_mc = null;
   }
   function walking(Void)
   {
      _global.clearTimeout(this.nChangePathTimeout);
      _global.clearTimeout(this.nWalkTimeout);
      if(!this.isActive)
      {
         return undefined;
      }
      var _loc3_;
      var _loc6_;
      var _loc9_;
      var _loc7_;
      var _loc5_;
      var _loc4_;
      var _loc8_;
      if(this._aQuestPath == null)
      {
         _loc3_ = {x:this._x,y:this._y};
         this.owner.localToGlobal(_loc3_);
         if(this.owner.sType == "zone")
         {
            _loc6_ = {x:_loc3_.x - 150,y:_loc3_.y - 105};
            _loc9_ = {x:_loc3_.x + 150,y:_loc3_.y + 105};
            _loc7_ = this.owner.grid_mc.getRandomNode(_loc6_,_loc9_);
            _loc5_ = 8;
         }
         else
         {
            _loc6_ = {x:(_loc3_.x - 400 >= 0 ? _loc3_.x - 400 : 0),y:(_loc3_.y - 300 >= 0 ? _loc3_.y - 300 : 0)};
            _loc9_ = {x:(_loc3_.x + 400 <= 800 ? _loc3_.x + 400 : 800),y:(_loc3_.y + 300 <= 600 ? _loc3_.y + 300 : 600)};
            _loc7_ = this.owner.grid_mc.getRandomNode(_loc6_,_loc9_);
            _loc5_ = 12;
         }
         if(_loc7_ != null && this._oWalkArea != null)
         {
            if(_loc7_.x < this._oWalkArea.from.x || _loc7_.x > this._oWalkArea.to.x || _loc7_.y < this._oWalkArea.to.y || _loc7_.y > this._oWalkArea.from.y)
            {
               this.nWalkTimeout = _global.setTimeout(this,"walking",500);
               return undefined;
            }
         }
         if(_loc7_ != null)
         {
            _loc4_ = this.owner.grid_mc.pathFinder.getPath(this.node,_loc7_);
            if(_loc4_.length > 0)
            {
               _loc8_ = 1000 * this.timeouts_array[Math.floor(Math.random() * this.timeouts_array.length)];
               this.nWalkTimeout = _global.setTimeout(this,"walkToNode",_loc8_,_loc7_);
               this.isRunner = _loc4_.length > _loc5_ && Math.floor(Math.random() * 3) == 1;
            }
         }
         else
         {
            this.nWalkTimeout = _global.setTimeout(this,"walking",2000);
         }
      }
      else
      {
         if(this._aQuestPath.length == 1 && this.node.x == this._aQuestPath[0].x && this.node.y == this._aQuestPath[0].y)
         {
            this._aQuestPath.shift();
         }
         if(this._aQuestPath.length > 0)
         {
            _loc7_ = this.owner.grid_mc.getNodeAt(this._aQuestPath[0]);
            _loc4_ = this.owner.grid_mc.getPathNearNode(this.node,_loc7_);
            if(_loc4_ != null && _loc4_.length > 0)
            {
               this.isRunner = false;
               this.walkToNode(_loc4_[0],_loc4_);
               if(this._aQuestPath.length > 1)
               {
                  this._aQuestPath.shift();
               }
            }
         }
         else
         {
            this.isWalker = false;
            this._aQuestPath = null;
            if(this._xQuestWalkingData)
            {
               this.owner.root.QuestMng.runIt(this._xQuestWalkingData);
            }
            else
            {
               this.owner.root.QuestMng.runIt(this._xQuestData);
            }
         }
      }
   }
   function dispatchNewNode(Void)
   {
      this.owner.checkIsVisible(this);
      if(this.isHenchman)
      {
         this.owner.dispatchPlayersNode(this);
      }
      else if(this.isQuestBot && this._aQuestPath != null)
      {
         this.owner.dispatchPlayersNode(this);
      }
   }
   function initImmobileBot(Void)
   {
      if(!this.isActive || !this.isVisible)
      {
         return undefined;
      }
      this.addAction({name:"rotateTo",arg:this.getRandRotate()});
      var _loc3_ = (10 + Math.floor(Math.random() * 10)) * 1000;
      _global.clearTimeout(this.nIdleTimeout);
      this.nIdleTimeout = _global.setTimeout(this,"addAction",_loc3_,{name:"startIdleAnimation",arg:null});
      _global.setTimeout(this,"initImmobileBot",_loc3_ + 5000);
   }
   function getRandRotate(Void)
   {
      var _loc2_ = Math.floor(Math.random() * this.rnd_directions_array.length);
      this.defDirection = this.rnd_directions_array[_loc2_];
      return this.defDirection;
   }
   function setPhrase(__phrase)
   {
      this._sBotPhrase = __phrase.toUpperCase();
   }
   function addQuestIcon(Void)
   {
      this.removeQuestIcon();
      var _loc2_ = this.owner.getNextHighestDepth();
      _loc2_ = _loc2_ > 0 ? _loc2_ : 1;
      this._mcQuestIcon.removeMovieClip();
      this._mcQuestIcon = this.owner.createEmptyMovieClip("qIcon_" + this._name + "_mc",_loc2_,{_x:this._x,_y:this._y});
      this._mcQuestIcon.owner = this;
      var _loc3_ = this._mcQuestIcon.createEmptyMovieClip("container_mc",1);
      _loc3_.loadMovie(this.PATH_BITTY + "quest_icon.swf");
      this._mcQuestIcon.onEnterFrame = function()
      {
         this._x = this.owner._x;
         this._y = this.owner._y;
      };
   }
   function removeQuestIcon(Void)
   {
      this._mcQuestIcon.onEnterFrame = null;
      this._mcQuestIcon.container_mc.removeMovieClip();
      var _loc2_ = this.owner.grid_mc.getDepth();
      if(_loc2_ != null)
      {
         this._mcQuestIcon.swapDepths(_loc2_ - 1);
      }
      this._mcQuestIcon.removeMovieClip();
      this._mcQuestIcon = null;
   }
}
