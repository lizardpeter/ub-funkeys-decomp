class gs.TweenLite
{
   var _hasUpdate;
   var _hst;
   var _subTweens;
   var active;
   var combinedTimeScale;
   var delay;
   var duration;
   var ease;
   var endTargetID;
   var gc;
   var initTime;
   var initted;
   var startTime;
   var started;
   var target;
   var tweens;
   var vars;
   static var _classInitted;
   static var _gcInterval;
   static var currentTime;
   static var overwriteManager;
   static var timerClip;
   static var version = 9.28;
   static var killDelayedCallsTo = killTweensOf;
   static var masterList = new Object();
   static var _cnt = -16000;
   static var _hrp = false;
   function TweenLite($target, $duration, $vars)
   {
      var _loc3_;
      if(timerClip._visible != false || !_classInitted)
      {
         currentTime = getTimer();
         _loc3_ = 999;
         while(_root.getInstanceAtDepth(_loc3_) != undefined)
         {
            _loc3_ = _loc3_ + 1;
         }
         timerClip = _root.createEmptyMovieClip("__tweenLite_mc",_loc3_);
         timerClip._visible = false;
         clearInterval(_gcInterval);
         _gcInterval = setInterval(killGarbage,2000);
         timerClip.onEnterFrame = updateAll;
         if(overwriteManager == undefined)
         {
            overwriteManager = {mode:1,enabled:false};
         }
         _classInitted = true;
      }
      this.vars = $vars;
      this.duration = $duration || 0.001;
      this.delay = $vars.delay || 0;
      this.combinedTimeScale = $vars.timeScale || 1;
      this.active = $duration == 0 && this.delay == 0;
      this.target = $target;
      if(typeof this.vars.ease != "function")
      {
         this.vars.ease = defaultEase;
      }
      if(this.vars.easeParams != undefined)
      {
         this.vars.proxiedEase = this.vars.ease;
         this.vars.ease = this.easeProxy;
      }
      this.ease = this.vars.ease;
      if(typeof this.vars.autoAlpha == "number")
      {
         this.vars._alpha = this.vars.autoAlpha;
         this.vars._visible = this.vars._alpha > 0;
      }
      this.tweens = [];
      this._subTweens = [];
      this._hst = this.initted = false;
      this.initTime = currentTime;
      this.startTime = this.initTime + this.delay * 1000;
      this.endTargetID = getID($target,true);
      var _loc6_ = !($vars.overwrite == undefined || !overwriteManager.enabled && $vars.overwrite > 1) ? Number($vars.overwrite) : overwriteManager.mode;
      if(_loc6_ == 1 && $target != undefined)
      {
         delete masterList[this.endTargetID];
         masterList[this.endTargetID] = {target:$target,tweens:[]};
      }
      masterList[this.endTargetID].tweens.push(this);
      if(this.active || this.vars.runBackwards == true && this.vars.renderOnStart != true)
      {
         this.initTweenVals();
         if(this.active)
         {
            this.render(this.startTime + 1);
         }
         else
         {
            this.render(this.startTime);
         }
         if(this.vars._visible != undefined && this.vars.runBackwards == true)
         {
            this.target._visible = this.vars._visible;
         }
      }
   }
   function initTweenVals($hrp, $reservedProps)
   {
      var _loc6_ = typeof this.target == "movieclip";
      var _loc2_;
      var _loc3_;
      if($hrp != true && overwriteManager.enabled)
      {
         overwriteManager.manageOverwrites(this,masterList[this.endTargetID].tweens);
      }
      var _loc5_;
      var _loc10_;
      var _loc7_;
      var _loc11_;
      if(this.target instanceof Array)
      {
         _loc5_ = this.vars.endArray || [];
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
         {
            if(this.target[_loc3_] != _loc5_[_loc3_] && this.target[_loc3_] != undefined)
            {
               this.tweens[this.tweens.length] = [this.target,_loc3_.toString(),this.target[_loc3_],_loc5_[_loc3_] - this.target[_loc3_],_loc3_.toString()];
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         if((this.vars.tint != undefined || this.vars.removeTint == true) && (_loc6_ || this.target instanceof TextField))
         {
            _loc10_ = new Color(this.target);
            _loc7_ = this.vars._alpha;
            if(_loc7_ != undefined)
            {
               delete this.vars._alpha;
            }
            else
            {
               _loc7_ = this.target._alpha;
            }
            if(this.vars.removeTint == true || this.vars.tint == null || this.vars.tint == "")
            {
               this.addSubTween("tint",tintProxy,_loc10_.getTransform(),{rb:0,gb:0,bb:0,ab:0,ra:_loc7_,ga:_loc7_,ba:_loc7_,aa:_loc7_},{color:_loc10_});
            }
            else
            {
               this.addSubTween("tint",tintProxy,_loc10_.getTransform(),{rb:this.vars.tint >> 16,gb:this.vars.tint >> 8 & 0xFF,bb:this.vars.tint & 0xFF,ra:0,ga:0,ba:0,aa:_loc7_},{color:_loc10_});
            }
         }
         if(this.vars.frame != undefined && _loc6_)
         {
            this.addSubTween("frame",frameProxy,{frame:this.target._currentframe},{frame:this.vars.frame},{mc:this.target});
         }
         if(this.vars.volume != undefined && (_loc6_ || this.target instanceof Sound))
         {
            if(_loc6_)
            {
               _loc11_ = new Sound(this.target);
            }
            else
            {
               _loc11_ = Sound(this.target);
            }
            this.addSubTween("volume",volumeProxy,{volume:_loc11_.getVolume()},{volume:this.vars.volume},{sound:_loc11_});
         }
         if(this.vars._visible != undefined && (_loc6_ || this.target instanceof TextField))
         {
            this.addSubTween("_visible",visibleProxy,{},{},{tween:this});
         }
         for(_loc2_ in this.vars)
         {
            if(!(_loc2_ == "ease" || _loc2_ == "delay" || _loc2_ == "overwrite" || _loc2_ == "onComplete" || _loc2_ == "onCompleteParams" || _loc2_ == "onCompleteScope" || _loc2_ == "runBackwards" || _loc2_ == "onUpdate" || _loc2_ == "onUpdateParams" || _loc2_ == "onUpdateScope" || _loc2_ == "persist" || _loc2_ == "volume" || _loc2_ == "timeScale" && !(this.target instanceof gs.TweenLite) || _loc2_ == "onStart" || _loc2_ == "onStartParams" || _loc2_ == "onStartScope" || _loc2_ == "renderOnStart" || _loc2_ == "proxiedEase" || _loc2_ == "easeParams" || $hrp && $reservedProps.indexOf(" " + _loc2_ + " ") != -1))
            {
               if(!(_loc6_ && (_loc2_ == "_visible" || _loc2_ == "autoAlpha" || _loc2_ == "tint" || _loc2_ == "removeTint" || _loc2_ == "frame")) && this.target[_loc2_] != undefined)
               {
                  if(typeof this.vars[_loc2_] == "number")
                  {
                     this.tweens[this.tweens.length] = [this.target,_loc2_,this.target[_loc2_],this.vars[_loc2_] - this.target[_loc2_],_loc2_];
                  }
                  else
                  {
                     this.tweens[this.tweens.length] = [this.target,_loc2_,this.target[_loc2_],Number(this.vars[_loc2_]),_loc2_];
                  }
               }
            }
         }
      }
      var _loc4_;
      if(this.vars.runBackwards == true)
      {
         _loc3_ = this.tweens.length - 1;
         while(_loc3_ > -1)
         {
            _loc4_ = this.tweens[_loc3_];
            _loc4_[2] += _loc4_[3];
            _loc4_[3] *= -1;
            _loc3_ = _loc3_ - 1;
         }
      }
      if(this.vars.onUpdate != null)
      {
         this._hasUpdate = true;
      }
      this.initted = true;
   }
   function addSubTween($name, $proxy, $target, $props, $info)
   {
      this._subTweens[this._subTweens.length] = {name:$name,proxy:$proxy,target:$target,info:$info};
      for(var _loc5_ in $props)
      {
         if(typeof $props[_loc5_] == "number")
         {
            this.tweens[this.tweens.length] = [$target,_loc5_,$target[_loc5_],$props[_loc5_] - $target[_loc5_],$name];
         }
         else
         {
            this.tweens[this.tweens.length] = [$target,_loc5_,$target[_loc5_],Number($props[_loc5_]),$name];
         }
      }
      this._hst = true;
   }
   static function to($target, $duration, $vars)
   {
      return new gs.TweenLite($target,$duration,$vars);
   }
   static function from($target, $duration, $vars)
   {
      $vars.runBackwards = true;
      return new gs.TweenLite($target,$duration,$vars);
   }
   static function delayedCall($delay, $onComplete, $onCompleteParams, $onCompleteScope)
   {
      return new gs.TweenLite($onComplete,0,{delay:$delay,onComplete:$onComplete,onCompleteParams:$onCompleteParams,onCompleteScope:$onCompleteScope,overwrite:0});
   }
   function render($t)
   {
      var _loc4_ = ($t - this.startTime) / 1000;
      var _loc5_;
      var _loc3_;
      var _loc2_;
      if(_loc4_ >= this.duration)
      {
         _loc4_ = this.duration;
         _loc5_ = !(this.ease == this.vars.ease || this.duration == 0.001) ? 0 : 1;
      }
      else
      {
         _loc5_ = this.ease(_loc4_,0,1,this.duration);
      }
      _loc2_ = this.tweens.length - 1;
      while(_loc2_ > -1)
      {
         _loc3_ = this.tweens[_loc2_];
         _loc3_[0][_loc3_[1]] = _loc3_[2] + _loc5_ * _loc3_[3];
         _loc2_ = _loc2_ - 1;
      }
      if(this._hst)
      {
         _loc2_ = this._subTweens.length - 1;
         while(_loc2_ > -1)
         {
            this._subTweens[_loc2_].proxy(this._subTweens[_loc2_],_loc4_);
            _loc2_ = _loc2_ - 1;
         }
      }
      if(this._hasUpdate)
      {
         this.vars.onUpdate.apply(this.vars.onUpdateScope,this.vars.onUpdateParams);
      }
      if(_loc4_ == this.duration)
      {
         this.complete(true);
      }
   }
   static function updateAll()
   {
      var _loc0_;
      var _loc4_ = currentTime = getTimer();
      var _loc5_ = masterList;
      var _loc6_;
      var _loc3_;
      var _loc2_;
      var _loc1_;
      for(_loc6_ in _loc5_)
      {
         _loc3_ = _loc5_[_loc6_].tweens;
         _loc2_ = _loc3_.length - 1;
         while(_loc2_ > -1)
         {
            _loc1_ = _loc3_[_loc2_];
            if(_loc1_.active)
            {
               _loc1_.render(_loc4_);
            }
            else if(_loc1_.gc)
            {
               _loc3_.splice(_loc2_,1);
            }
            else if(_loc4_ >= _loc1_.startTime)
            {
               _loc1_.activate();
               _loc1_.render(_loc4_);
            }
            _loc2_ = _loc2_ - 1;
         }
      }
   }
   function activate()
   {
      this.started = this.active = true;
      if(!this.initted)
      {
         this.initTweenVals();
      }
      if(this.vars.onStart != undefined)
      {
         this.vars.onStart.apply(this.vars.onStartScope,this.vars.onStartParams);
      }
      if(this.duration == 0.001)
      {
         this.startTime -= 1;
      }
   }
   function complete($skipRender)
   {
      if($skipRender != true)
      {
         if(!this.initted)
         {
            this.initTweenVals();
         }
         this.startTime = currentTime - this.duration * 1000 / this.combinedTimeScale;
         this.render(currentTime);
         return undefined;
      }
      if(this.vars.persist != true)
      {
         this.enabled = false;
      }
      if(this.vars.onComplete)
      {
         this.vars.onComplete.apply(this.vars.onCompleteScope,this.vars.onCompleteParams);
      }
   }
   static function removeTween($t, $clear)
   {
      if($clear != false)
      {
         $t.clear();
      }
      $t.enabled = false;
   }
   function clear()
   {
      this.tweens = [];
      this._subTweens = [];
      this.vars = {};
      this._hst = this._hasUpdate = false;
   }
   static function killTweensOf($target, $complete)
   {
      var _loc5_ = getID($target,true);
      var _loc3_ = masterList[_loc5_];
      var _loc2_;
      var _loc1_;
      if(_loc3_ != undefined)
      {
         _loc2_ = _loc3_.length - 1;
         while(_loc2_ > -1)
         {
            _loc1_ = _loc3_[_loc2_];
            if($complete && !_loc1_.gc)
            {
               _loc1_.complete(false);
            }
            _loc1_.clear();
            _loc2_ = _loc2_ - 1;
         }
         delete masterList[_loc5_];
      }
   }
   function killVars($vars)
   {
      if(overwriteManager.enabled)
      {
         overwriteManager.killVars($vars,this.vars,this.tweens,this._subTweens,[]);
      }
   }
   static function getID($target, $lookup)
   {
      var _loc3_;
      var _loc1_;
      if($lookup)
      {
         _loc1_ = masterList;
         if(typeof $target == "movieclip")
         {
            if(_loc1_[String($target)] != undefined)
            {
               return String($target);
            }
            _loc3_ = String($target);
            masterList[_loc3_] = {target:$target,tweens:[]};
            return _loc3_;
         }
         for(var _loc4_ in _loc1_)
         {
            if(_loc1_[_loc4_].target == $target)
            {
               return _loc4_;
            }
         }
      }
      _cnt++;
      _loc3_ = "t" + _cnt;
      masterList[_loc3_] = {target:$target,tweens:[]};
      return _loc3_;
   }
   static function killGarbage()
   {
      var _loc1_ = masterList;
      var _loc2_;
      var _loc3_;
      for(_loc2_ in _loc1_)
      {
         if(_loc1_[_loc2_].tweens.length == 0)
         {
            delete _loc1_[_loc2_];
         }
      }
   }
   static function defaultEase($t, $b, $c, $d)
   {
      return (- $c) * ($t /= $d) * ($t - 2) + $b;
   }
   function easeProxy($t, $b, $c, $d)
   {
      return this.vars.proxiedEase.apply(null,arguments.concat(this.vars.easeParams));
   }
   static function tintProxy($o)
   {
      $o.info.color.setTransform($o.target);
   }
   static function frameProxy($o)
   {
      $o.info.mc.gotoAndStop(Math.round($o.target.frame));
   }
   static function volumeProxy($o)
   {
      $o.info.sound.setVolume($o.target.volume);
   }
   static function visibleProxy($o, $time)
   {
      var _loc1_ = $o.info.tween;
      if(_loc1_.duration == $time)
      {
         if(_loc1_.vars.runBackwards != true && _loc1_.ease == _loc1_.vars.ease)
         {
            _loc1_.target._visible = _loc1_.vars._visible;
         }
      }
      else if(_loc1_.target._visible != true)
      {
         _loc1_.target._visible = true;
      }
   }
   function get enabled()
   {
      return !this.gc;
   }
   function set enabled($b)
   {
      var _loc3_;
      var _loc4_;
      var _loc2_;
      if($b)
      {
         if(masterList[this.endTargetID] == undefined)
         {
            masterList[this.endTargetID] = {target:this.target,tweens:[this]};
         }
         else
         {
            _loc3_ = masterList[this.endTargetID].tweens;
            _loc2_ = _loc3_.length - 1;
            while(_loc2_ > -1)
            {
               if(_loc3_[_loc2_] == this)
               {
                  _loc4_ = true;
                  break;
               }
               _loc2_ = _loc2_ - 1;
            }
            if(!_loc4_)
            {
               masterList[this.endTargetID].tweens.push(this);
            }
         }
      }
      this.gc = !$b;
      if(this.gc)
      {
         this.active = false;
      }
      else
      {
         this.active = this.started;
      }
   }
}
