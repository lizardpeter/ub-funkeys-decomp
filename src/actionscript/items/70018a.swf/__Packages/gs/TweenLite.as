class gs.TweenLite
{
   static var version = 9.28;
   static var killDelayedCallsTo = gs.TweenLite.killTweensOf;
   static var masterList = new Object();
   static var _cnt = -16000;
   static var _hrp = false;
   function TweenLite($target, $duration, $vars) /*: 9 5 7 4 */
   {
      if(gs.TweenLite.timerClip._visible != false || !gs.TweenLite._classInitted)
      {
         gs.TweenLite.currentTime = getTimer();
         for(_loc3_ = 999; _root.getInstanceAtDepth(_loc3_) != undefined; _loc3_++)
         {
         }
         gs.TweenLite.timerClip = _root.createEmptyMovieClip("__tweenLite_mc", _loc3_);
         gs.TweenLite.timerClip._visible = false;
         clearInterval(gs.TweenLite._gcInterval);
         gs.TweenLite._gcInterval = setInterval(gs.TweenLite.killGarbage, 2000);
         gs.TweenLite.timerClip.onEnterFrame = gs.TweenLite.updateAll;
         if(gs.TweenLite.overwriteManager == undefined)
         {
            gs.TweenLite.overwriteManager = {mode: 1, enabled: false};
         }
         gs.TweenLite._classInitted = true;
      }
      this.vars = $vars;
      this.duration = $duration || 0.001;
      this.delay = $vars.delay || 0;
      this.combinedTimeScale = $vars.timeScale || 1;
      this.active = $duration == 0 && this.delay == 0;
      this.target = $target;
      if(typeof this.vars.ease != "function")
      {
         this.vars.ease = gs.TweenLite.defaultEase;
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
      this.initTime = gs.TweenLite.currentTime;
      this.startTime = this.initTime + this.delay * 1000;
      this.endTargetID = gs.TweenLite.getID($target, true);
      var _loc6_ = $vars.overwrite == undefined || !gs.TweenLite.overwriteManager.enabled && $vars.overwrite > 1 ? gs.TweenLite.overwriteManager.mode : Number($vars.overwrite);
      if(_loc6_ == 1 && $target != undefined)
      {
         delete gs.TweenLite.masterList[this.endTargetID];
         gs.TweenLite.masterList[this.endTargetID] = {target: $target, tweens: []};
      }
      gs.TweenLite.masterList[this.endTargetID].tweens.push(this);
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
   function initTweenVals($hrp, $reservedProps) /*: 26 8 9 */
   {
      var _loc6_ = typeof this.target == "movieclip";
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      if($hrp != true && gs.TweenLite.overwriteManager.enabled)
      {
         gs.TweenLite.overwriteManager.manageOverwrites(this, gs.TweenLite.masterList[this.endTargetID].tweens);
      }
      if(this.target instanceof Array)
      {
         _loc5_ = this.vars.endArray || [];
         for(_loc3_ = 0; _loc3_ < _loc5_.length; _loc3_++)
         {
            if(this.target[_loc3_] != _loc5_[_loc3_] && this.target[_loc3_] != undefined)
            {
               this.tweens[this.tweens.length] = [this.target, _loc3_.toString(), this.target[_loc3_], _loc5_[_loc3_] - this.target[_loc3_], _loc3_.toString()];
            }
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
               this.addSubTween("tint", gs.TweenLite.tintProxy, _loc10_.getTransform(), {rb: 0, gb: 0, bb: 0, ab: 0, ra: _loc7_, ga: _loc7_, ba: _loc7_, aa: _loc7_}, {color: _loc10_});
            }
            else
            {
               this.addSubTween("tint", gs.TweenLite.tintProxy, _loc10_.getTransform(), {rb: this.vars.tint >> 16, gb: this.vars.tint >> 8 & 255, bb: this.vars.tint & 255, ra: 0, ga: 0, ba: 0, aa: _loc7_}, {color: _loc10_});
            }
         }
         if(this.vars.frame != undefined && _loc6_)
         {
            this.addSubTween("frame", gs.TweenLite.frameProxy, {frame: this.target._currentframe}, {frame: this.vars.frame}, {mc: this.target});
         }
         if(this.vars.volume != undefined && (_loc6_ || this.target instanceof Sound))
         {
            _loc11_ = undefined;
            if(_loc6_)
            {
               _loc11_ = new Sound(this.target);
            }
            else
            {
               _loc11_ = <Sound>(this.target);
            }
            this.addSubTween("volume", gs.TweenLite.volumeProxy, {volume: _loc11_.getVolume()}, {volume: this.vars.volume}, {sound: _loc11_});
         }
         if(this.vars._visible != undefined && (_loc6_ || this.target instanceof TextField))
         {
            this.addSubTween("_visible", gs.TweenLite.visibleProxy, {}, {}, {tween: this});
         }
         for(var _loc2_ in this.vars)
         {
            if(_loc2_ == "ease" || _loc2_ == "delay" || _loc2_ == "overwrite" || _loc2_ == "onComplete" || _loc2_ == "onCompleteParams" || _loc2_ == "onCompleteScope" || _loc2_ == "runBackwards" || _loc2_ == "onUpdate" || _loc2_ == "onUpdateParams" || _loc2_ == "onUpdateScope" || _loc2_ == "persist" || _loc2_ == "volume" || _loc2_ == "timeScale" && !(this.target instanceof gs.TweenLite) || _loc2_ == "onStart" || _loc2_ == "onStartParams" || _loc2_ == "onStartScope" || _loc2_ == "renderOnStart" || _loc2_ == "proxiedEase" || _loc2_ == "easeParams" || $hrp && $reservedProps.indexOf(" " + _loc2_ + " ") != -1)
            {
            }
            else if(!(_loc6_ && (_loc2_ == "_visible" || _loc2_ == "autoAlpha" || _loc2_ == "tint" || _loc2_ == "removeTint" || _loc2_ == "frame")) && this.target[_loc2_] != undefined)
            {
               if(typeof this.vars[_loc2_] == "number")
               {
                  this.tweens[this.tweens.length] = [this.target, _loc2_, this.target[_loc2_], this.vars[_loc2_] - this.target[_loc2_], _loc2_];
               }
               else
               {
                  this.tweens[this.tweens.length] = [this.target, _loc2_, this.target[_loc2_], Number(this.vars[_loc2_]), _loc2_];
               }
            }
         }
      }
      if(this.vars.runBackwards == true)
      {
         _loc4_ = undefined;
         for(_loc3_ = this.tweens.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc4_ = this.tweens[_loc3_];
            _loc4_[2] += _loc4_[3];
            _loc4_[3] *= -1;
         }
      }
      if(this.vars.onUpdate != null)
      {
         this._hasUpdate = true;
      }
      this.initted = true;
   }
   function addSubTween($name, $proxy, $target, $props, $info) /*: 12 4 11 2 3 10 */
   {
      this._subTweens[this._subTweens.length] = {name: $name, proxy: $proxy, target: $target, info: $info};
      for(var _loc5_ in $props)
      {
         if(typeof $props[_loc5_] == "number")
         {
            this.tweens[this.tweens.length] = [$target, _loc5_, $target[_loc5_], $props[_loc5_] - $target[_loc5_], $name];
         }
         else
         {
            this.tweens[this.tweens.length] = [$target, _loc5_, $target[_loc5_], Number($props[_loc5_]), $name];
         }
      }
      this._hst = true;
   }
   static function to($target, $duration, $vars) /*: 4 3 1 2 */
   {
      return new gs.TweenLite($target, $duration, $vars);
   }
   static function from($target, $duration, $vars) /*: 4 3 2 1 */
   {
      $vars.runBackwards = true;
      return new gs.TweenLite($target, $duration, $vars);
   }
   static function delayedCall($delay, $onComplete, $onCompleteParams, $onCompleteScope) /*: 10 7 1 8 9 */
   {
      return new gs.TweenLite($onComplete, 0, {delay: $delay, onComplete: $onComplete, onCompleteParams: $onCompleteParams, onCompleteScope: $onCompleteScope, overwrite: 0});
   }
   function render($t)
   {
      var _loc4_ = ($t - this.startTime) / 1000;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      if(_loc4_ >= this.duration)
      {
         _loc4_ = this.duration;
         _loc5_ = this.ease == this.vars.ease || this.duration == 0.001 ? 1 : 0;
      }
      else
      {
         _loc5_ = this.ease(_loc4_, 0, 1, this.duration);
      }
      for(_loc2_ = this.tweens.length - 1; _loc2_ > -1; _loc2_--)
      {
         _loc3_ = this.tweens[_loc2_];
         _loc3_[0][_loc3_[1]] = _loc3_[2] + _loc5_ * _loc3_[3];
      }
      if(this._hst)
      {
         for(_loc2_ = this._subTweens.length - 1; _loc2_ > -1; _loc2_--)
         {
            this._subTweens[_loc2_].proxy(this._subTweens[_loc2_], _loc4_);
         }
      }
      if(this._hasUpdate)
      {
         this.vars.onUpdate.apply(this.vars.onUpdateScope, this.vars.onUpdateParams);
      }
      if(_loc4_ == this.duration)
      {
         this.complete(true);
      }
   }
   static function updateAll()
   {
      var _loc4_ = gs.TweenLite.currentTime = getTimer();
      var _loc5_ = gs.TweenLite.masterList;
      var _loc6_ = undefined;
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      var _loc1_ = undefined;
      for(var _loc6_ in _loc5_)
      {
         _loc3_ = _loc5_[_loc6_].tweens;
         for(_loc2_ = _loc3_.length - 1; _loc2_ > -1; _loc2_--)
         {
            _loc1_ = _loc3_[_loc2_];
            if(_loc1_.active)
            {
               _loc1_.render(_loc4_);
            }
            else if(_loc1_.gc)
            {
               _loc3_.splice(_loc2_, 1);
            }
            else if(_loc4_ >= _loc1_.startTime)
            {
               _loc1_.activate();
               _loc1_.render(_loc4_);
            }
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
         this.vars.onStart.apply(this.vars.onStartScope, this.vars.onStartParams);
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
         this.startTime = gs.TweenLite.currentTime - this.duration * 1000 / this.combinedTimeScale;
         this.render(gs.TweenLite.currentTime);
         return;
      }
      if(this.vars.persist != true)
      {
         this.__set__enabled(false);
      }
      if(this.vars.onComplete)
      {
         this.vars.onComplete.apply(this.vars.onCompleteScope, this.vars.onCompleteParams);
      }
   }
   static function removeTween($t, $clear)
   {
      if($clear != false)
      {
         $t.clear();
      }
      $t.__set__enabled(false);
   }
   function clear()
   {
      this.tweens = [];
      this._subTweens = [];
      this.vars = {};
      this._hst = this._hasUpdate = false;
   }
   static function killTweensOf($target, $complete) /*: 7 6 4 */
   {
      var _loc5_ = gs.TweenLite.getID($target, true);
      var _loc3_ = gs.TweenLite.masterList[_loc5_];
      var _loc2_ = undefined;
      var _loc1_ = undefined;
      if(_loc3_ != undefined)
      {
         for(_loc2_ = _loc3_.length - 1; _loc2_ > -1; _loc2_--)
         {
            _loc1_ = _loc3_[_loc2_];
            if($complete && !_loc1_.gc)
            {
               _loc1_.complete(false);
            }
            _loc1_.clear();
         }
         delete gs.TweenLite.masterList[_loc5_];
      }
   }
   function killVars($vars)
   {
      if(gs.TweenLite.overwriteManager.enabled)
      {
         gs.TweenLite.overwriteManager.killVars($vars, this.vars, this.tweens, this._subTweens, []);
      }
   }
   static function getID($target, $lookup) /*: 8 2 7 */
   {
      var _loc3_ = undefined;
      if($lookup)
      {
         _loc1_ = gs.TweenLite.masterList;
         if(typeof $target == "movieclip")
         {
            if(_loc1_[String($target)] != undefined)
            {
               return String($target);
            }
            else
            {
               _loc3_ = String($target);
               gs.TweenLite.masterList[_loc3_] = {target: $target, tweens: []};
               return _loc3_;
            }
         }
         else
         {
            for(var _loc4_ in _loc1_)
            {
               if(_loc1_[_loc4_].target == $target)
               {
                  return _loc4_;
               }
            }
         }
      }
      gs.TweenLite._cnt++;
      _loc3_ = "t" + gs.TweenLite._cnt;
      gs.TweenLite.masterList[_loc3_] = {target: $target, tweens: []};
      return _loc3_;
   }
   static function killGarbage()
   {
      var _loc1_ = gs.TweenLite.masterList;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      for(var _loc2_ in _loc1_)
      {
         if(_loc1_[_loc2_].tweens.length == 0)
         {
            delete _loc1_[_loc2_];
         }
      }
   }
   static function defaultEase($t, $b, $c, $d) /*: 5 1 4 3 2 */
   {
      return -$c * ($t /= $d) * ($t - 2) + $b;
   }
   function easeProxy($t, $b, $c, $d)
   {
      return this.vars.proxiedEase.apply(null, arguments.concat(this.vars.easeParams));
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
   function set enabled($b) /*: 8 7 */
   {
      if($b)
      {
         if(gs.TweenLite.masterList[this.endTargetID] == undefined)
         {
            gs.TweenLite.masterList[this.endTargetID] = {target: this.target, tweens: [this]};
         }
         else
         {
            _loc3_ = gs.TweenLite.masterList[this.endTargetID].tweens;
            _loc4_ = undefined;
            _loc2_ = undefined;
            for(_loc2_ = _loc3_.length - 1; _loc2_ > -1; _loc2_--)
            {
               if(_loc3_[_loc2_] == this)
               {
                  _loc4_ = true;
                  break;
               }
            }
            if(!_loc4_)
            {
               gs.TweenLite.masterList[this.endTargetID].tweens.push(this);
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
