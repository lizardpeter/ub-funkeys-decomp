class gs.TweenMax extends gs.TweenFilterLite
{
   static var version = 3.39;
   static var RAD2DEG = 57.29577951308232;
   static var _overwriteMode = gs.OverwriteManager.enabled ? gs.OverwriteManager.mode : gs.OverwriteManager.init();
   static var killTweensOf = gs.TweenLite.killTweensOf;
   static var killDelayedCallsTo = gs.TweenLite.killTweensOf;
   static var removeTween = gs.TweenLite.removeTween;
   static var _pausedTweens = {};
   function TweenMax($target, $duration, $vars) /*: 6 5 3 4 */
   {
      super($target, $duration, $vars);
      this._thisReverseEase = mx.utils.Delegate.create(this, this.reverseEase);
      if(this.vars.yoyo == true || this.vars.loop == true)
      {
         this.vars.persist = true;
      }
      if(gs.TweenFilterLite.version < 9.26)
      {
         trace("TweenMax error! Please update your TweenFilterLite class or try deleting your ASO files. TweenMax requires a more recent version. Download updates at http://www.TweenMax.com.");
      }
   }
   function initTweenVals($hrp, $reservedProps) /*: 16 14 10 */
   {
      $reservedProps = $reservedProps || "";
      $reservedProps += " hexColors bezier bezierThrough orientToBezier quaternions onCompleteAll onCompleteAllParams yoyo loop ";
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      var _loc15_ = undefined;
      var _loc13_ = undefined;
      var _loc5_ = undefined;
      var _loc9_ = gs.TweenMax.bezierProxy;
      if($hrp != true && gs.TweenLite.overwriteManager.enabled)
      {
         gs.TweenLite.overwriteManager.manageOverwrites(this, gs.TweenLite.masterList[this.endTargetID].tweens);
      }
      if(this.vars.orientToBezier == true)
      {
         this.vars.orientToBezier = [["_x", "_y", "_rotation", 0]];
         _loc9_ = gs.TweenMax.bezierProxy2;
      }
      else if(this.vars.orientToBezier instanceof Array)
      {
         _loc9_ = gs.TweenMax.bezierProxy2;
      }
      if(this.vars.bezier != undefined)
      {
         _loc13_ = {};
         _loc5_ = this.vars.bezier;
         for(_loc4_ = 0; _loc4_ < _loc5_.length; _loc4_++)
         {
            for(var _loc3_ in _loc5_[_loc4_])
            {
               if(_loc13_[_loc3_] == undefined)
               {
                  _loc13_[_loc3_] = [this.target[_loc3_]];
               }
               if(typeof _loc5_[_loc4_][_loc3_] == "number")
               {
                  _loc13_[_loc3_].push(_loc5_[_loc4_][_loc3_]);
               }
               else
               {
                  _loc13_[_loc3_].push(this.target[_loc3_] + Number(_loc5_[_loc4_][_loc3_]));
               }
            }
         }
         for(var _loc3_ in _loc13_)
         {
            if(typeof this.vars[_loc3_] == "number")
            {
               _loc13_[_loc3_].push(this.vars[_loc3_]);
            }
            else
            {
               _loc13_[_loc3_].push(this.target[_loc3_] + Number(this.vars[_loc3_]));
            }
            delete this.vars[_loc3_];
         }
         this.addSubTween("bezier", _loc9_, {t: 0}, {t: 1}, {props: gs.TweenMax.parseBeziers(_loc13_, false), target: this.target, orientToBezier: this.vars.orientToBezier});
      }
      if(this.vars.bezierThrough != undefined)
      {
         _loc13_ = {};
         _loc5_ = this.vars.bezierThrough;
         for(_loc4_ = 0; _loc4_ < _loc5_.length; _loc4_++)
         {
            for(var _loc3_ in _loc5_[_loc4_])
            {
               if(_loc13_[_loc3_] == undefined)
               {
                  _loc13_[_loc3_] = [this.target[_loc3_]];
               }
               if(typeof _loc5_[_loc4_][_loc3_] == "number")
               {
                  _loc13_[_loc3_].push(_loc5_[_loc4_][_loc3_]);
               }
               else
               {
                  _loc13_[_loc3_].push(this.target[_loc3_] + Number(_loc5_[_loc4_][_loc3_]));
               }
            }
         }
         for(var _loc3_ in _loc13_)
         {
            if(typeof this.vars[_loc3_] == "number")
            {
               _loc13_[_loc3_].push(this.vars[_loc3_]);
            }
            else
            {
               _loc13_[_loc3_].push(this.target[_loc3_] + Number(this.vars[_loc3_]));
            }
            delete this.vars[_loc3_];
         }
         this.addSubTween("bezierThrough", _loc9_, {t: 0}, {t: 1}, {props: gs.TweenMax.parseBeziers(_loc13_, true), target: this.target, orientToBezier: this.vars.orientToBezier});
      }
      if(this.vars.hexColors != undefined && typeof this.vars.hexColors == "object")
      {
         for(var _loc3_ in this.vars.hexColors)
         {
            this.addSubTween("hexColors", gs.TweenMax.hexColorsProxy, {r: this.target[_loc3_] >> 16, g: this.target[_loc3_] >> 8 & 255, b: this.target[_loc3_] & 255}, {r: this.vars.hexColors[_loc3_] >> 16, g: this.vars.hexColors[_loc3_] >> 8 & 255, b: this.vars.hexColors[_loc3_] & 255}, {prop: _loc3_, target: this.target});
         }
      }
      super.initTweenVals(true, $reservedProps);
   }
   function pause()
   {
      if(isNaN(this.pauseTime))
      {
         this.pauseTime = gs.TweenLite.currentTime;
         this.startTime = 999999999999999.0;
         gs.TweenMax._pausedTweens[this.endTargetID] = this;
         this.__set__enabled(false);
      }
   }
   function resume()
   {
      this.__set__enabled(true);
      if(!isNaN(this.pauseTime))
      {
         _loc2_ = this.delay * (1000 / this.combinedTimeScale);
         this.initTime += gs.TweenLite.currentTime - this.pauseTime;
         this.startTime = this.initTime + _loc2_;
         this.pauseTime = NaN;
         if(!this.started && gs.TweenLite.currentTime >= this.startTime)
         {
            this.activate();
         }
         else
         {
            this.active = this.started;
         }
         delete gs.TweenMax._pausedTweens[this.endTargetID];
      }
   }
   function restart($includeDelay)
   {
      if($includeDelay == true)
      {
         this.initTime = gs.TweenLite.currentTime;
         this.startTime = gs.TweenLite.currentTime + this.delay * (1000 / this.combinedTimeScale);
      }
      else
      {
         this.startTime = gs.TweenLite.currentTime;
         this.initTime = gs.TweenLite.currentTime - this.delay * (1000 / this.combinedTimeScale);
      }
      if(this.target != this.vars.onComplete)
      {
         this.render(this.startTime);
      }
      this.pauseTime = NaN;
      this.__set__enabled(true);
   }
   function reverse($adjustDuration, $forcePlay) /*: 5 4 3 */
   {
      this.ease = this.vars.ease == this.ease ? this._thisReverseEase : this.vars.ease;
      var _loc2_ = this.__get__progress();
      if($adjustDuration != false && _loc2_ > 0)
      {
         this.startTime = gs.TweenLite.currentTime - (1 - _loc2_) * this.duration * 1000 / this.combinedTimeScale;
         this.initTime = this.startTime - this.delay * (1000 / this.combinedTimeScale);
      }
      if($forcePlay != false)
      {
         if(_loc2_ < 1)
         {
            this.resume();
         }
         else
         {
            this.restart();
         }
      }
   }
   function reverseEase($t, $b, $c, $d) /*: 6 3 5 4 2 */
   {
      return this.vars.ease($d - $t, $b, $c, $d);
   }
   function invalidate($adjustStartValues)
   {
      if(this.initted)
      {
         _loc2_ = this.__get__progress();
         if($adjustStartValues != true && _loc2_ != 0)
         {
            this.__set__progress(0);
         }
         this.tweens = [];
         this._subTweens = [];
         this.initTweenVals();
         this._timeScale = this.vars.timeScale || 1;
         this.combinedTimeScale = this._timeScale * gs.TweenFilterLite._globalTimeScale;
         this.delay = this.vars.delay || 0;
         if(isNaN(this.pauseTime))
         {
            this.startTime = this.initTime + this.delay * 1000 / this.combinedTimeScale;
         }
         if(_loc2_ != 0)
         {
            if($adjustStartValues)
            {
               this.adjustStartValues();
            }
            else
            {
               this.__set__progress(_loc2_);
            }
         }
      }
   }
   function setDestination($property, $value, $adjustStartValues) /*: 11 3 10 9 */
   {
      var _loc6_ = this.__get__progress();
      if(this.vars[$property] != undefined && this.initted)
      {
         if($adjustStartValues == false && _loc6_ != 0)
         {
            for(_loc2_ = this.tweens.length - 1; _loc2_ > -1; _loc2_--)
            {
               if(this.tweens[_loc2_][4] == $property)
               {
                  this.tweens[_loc2_][0][this.tweens[_loc2_][1]] = this.tweens[_loc2_][2];
               }
            }
         }
         _loc5_ = {};
         _loc5_[$property] = 1;
         this.killVars(_loc5_);
      }
      this.vars[$property] = $value;
      if(this.initted)
      {
         _loc4_ = this.vars;
         _loc8_ = this.tweens;
         _loc7_ = this._subTweens;
         this.vars = {};
         this.tweens = [];
         this._subTweens = [];
         this.vars[$property] = $value;
         this.initTweenVals();
         if(this.ease != this._thisReverseEase && typeof _loc4_.ease == "function")
         {
            this.ease = _loc4_.ease;
         }
         if($adjustStartValues != false && _loc6_ != 0)
         {
            this.adjustStartValues();
         }
         this.vars = _loc4_;
         this.tweens = _loc8_.concat(this.tweens);
         this._subTweens = _loc7_.concat(this._subTweens);
      }
   }
   function adjustStartValues()
   {
      var _loc6_ = this.__get__progress();
      if(_loc6_ != 0)
      {
         _loc5_ = 1 / (1 - this.ease(_loc6_ * this.duration, 0, 1, this.duration));
         _loc4_ = undefined;
         _loc2_ = undefined;
         _loc3_ = undefined;
         for(_loc3_ = this.tweens.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc2_ = this.tweens[_loc3_];
            _loc4_ = _loc2_[2] + _loc2_[3];
            _loc2_[3] = (_loc4_ - _loc2_[0][_loc2_[1]]) * _loc5_;
            _loc2_[2] = _loc4_ - _loc2_[3];
         }
      }
   }
   function killProperties($names)
   {
      var _loc4_ = {};
      var _loc2_ = undefined;
      for(_loc2_ = $names.length - 1; _loc2_ > -1; _loc2_--)
      {
         if(this.vars[$names[_loc2_]] != undefined)
         {
            _loc4_[$names[_loc2_]] = 1;
         }
      }
      this.killVars(_loc4_);
   }
   function complete($skipRender)
   {
      if(this.vars.yoyo == true || this.vars.loop == true)
      {
         if(this.vars.yoyo == true)
         {
            this.ease = this.vars.ease == this.ease ? this._thisReverseEase : this.vars.ease;
         }
         this.startTime = gs.TweenLite.currentTime;
         this.initTime = this.startTime - this.delay * (1000 / this.combinedTimeScale);
      }
      else if(this.vars.persist == true)
      {
         this.pause();
      }
      super.complete($skipRender);
   }
   static function to($target, $duration, $vars) /*: 4 3 1 2 */
   {
      return new gs.TweenMax($target, $duration, $vars);
   }
   static function from($target, $duration, $vars) /*: 4 3 2 1 */
   {
      $vars.runBackwards = true;
      return new gs.TweenMax($target, $duration, $vars);
   }
   static function allTo($targets, $duration, $vars)
   {
      trace("WARNING: TweenMax.allTo() and TweenMax.allFrom() have been deprecated in favor of the much more powerful and flexible TweenGroup class. See http://blog.greensock.com/tweengroup/ for more details. Future versions of TweenMax may not include allTo() and allFrom() (to conserve file size).");
      if($targets.length == 0)
      {
         return [];
      }
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      var _loc1_ = undefined;
      var _loc10_ = undefined;
      var _loc7_ = undefined;
      var _loc5_ = [];
      var _loc9_ = $vars.delayIncrement || 0;
      delete $vars.delayIncrement;
      if($vars.onCompleteAll == undefined)
      {
         _loc7_ = $vars;
      }
      else
      {
         _loc7_ = {};
         for(var _loc1_ in $vars)
         {
            _loc7_[_loc1_] = $vars[_loc1_];
         }
         _loc7_.onCompleteParams = [[$vars.onComplete, $vars.onCompleteAll], [$vars.onCompleteParams, $vars.onCompleteAllParams], [$vars.onCompleteScope, $vars.onCompleteAllScope]];
         _loc7_.onComplete = gs.TweenMax.callbackProxy;
         delete $vars.onCompleteAll;
      }
      delete $vars.onCompleteAllParams;
      delete $vars.onCompleteAllScope;
      if(_loc9_ == 0)
      {
         _loc5_[_loc5_.length] = new gs.TweenMax($targets[0], $duration, _loc7_);
         for(_loc4_ = 1; _loc4_ < $targets.length; _loc4_++)
         {
            _loc3_ = {};
            for(var _loc1_ in $vars)
            {
               _loc3_[_loc1_] = $vars[_loc1_];
            }
            _loc5_[_loc5_.length] = new gs.TweenMax($targets[_loc4_], $duration, _loc3_);
         }
      }
      else
      {
         _loc10_ = $vars.delay || 0;
         for(_loc4_ = 0; _loc4_ < $targets.length - 1; _loc4_++)
         {
            _loc3_ = {};
            for(var _loc1_ in $vars)
            {
               _loc3_[_loc1_] = $vars[_loc1_];
            }
            _loc3_.delay = _loc10_ + _loc4_ * _loc9_;
            _loc5_[_loc5_.length] = new gs.TweenMax($targets[_loc4_], $duration, _loc3_);
         }
         _loc7_.delay = _loc10_ + ($targets.length - 1) * _loc9_;
         _loc5_[_loc5_.length] = new gs.TweenMax($targets[$targets.length - 1], $duration, _loc7_);
      }
      return _loc5_;
   }
   static function allFrom($targets, $duration, $vars) /*: 4 3 2 1 */
   {
      $vars.runBackwards = true;
      return gs.TweenMax.allTo($targets, $duration, $vars);
   }
   static function callbackProxy($functions, $params, $scopes)
   {
      for(var _loc1_ = 0; _loc1_ < $functions.length; _loc1_++)
      {
         if($functions[_loc1_] != undefined)
         {
            $functions[_loc1_].apply($scopes[_loc1_], $params[_loc1_]);
         }
      }
   }
   static function sequence($target, $tweens)
   {
      for(var _loc1_ = 0; _loc1_ < $tweens.length; _loc1_++)
      {
         $tweens[_loc1_].target = $target;
      }
      return gs.TweenMax.multiSequence($tweens);
   }
   static function multiSequence($tweens)
   {
      trace("WARNING: TweenMax.multiSequence() and TweenMax.sequence() have been deprecated in favor of the much more powerful and flexible TweenGroup class. See http://blog.greensock.com/tweengroup/ for more details. Future versions of TweenMax may not include sequence() and multiSequence() (to conserve file size).");
      var _loc3_ = [];
      var _loc11_ = [];
      var _loc14_ = gs.TweenLite.overwriteManager.mode;
      var _loc12_ = 0;
      var _loc4_ = undefined;
      var _loc6_ = undefined;
      var _loc9_ = undefined;
      var _loc10_ = undefined;
      var _loc7_ = undefined;
      var _loc1_ = undefined;
      var _loc5_ = undefined;
      var _loc8_ = undefined;
      var _loc2_ = undefined;
      for(_loc7_ = 0; _loc7_ < $tweens.length; _loc7_++)
      {
         _loc4_ = $tweens[_loc7_];
         _loc10_ = _loc4_.time || 0;
         _loc1_ = {};
         for(var _loc5_ in _loc4_)
         {
            _loc1_[_loc5_] = _loc4_[_loc5_];
         }
         delete _loc1_.time;
         _loc9_ = _loc1_.delay || 0;
         _loc1_.delay = _loc12_ + _loc9_;
         _loc6_ = _loc1_.target;
         delete _loc1_.target;
         if(_loc14_ == 1)
         {
            _loc8_ = false;
            for(_loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
            {
               if(_loc3_[_loc2_] == _loc6_)
               {
                  _loc8_ = true;
                  break;
               }
            }
            if(!_loc8_ && _loc1_.overwrite == undefined)
            {
               _loc3_[_loc3_.length] = _loc6_;
            }
            else
            {
               _loc1_.overwrite = 2;
            }
         }
         _loc11_[_loc11_.length] = new gs.TweenMax(_loc6_, _loc10_, _loc1_);
         _loc12_ += _loc10_ + _loc9_;
      }
      return _loc11_;
   }
   static function delayedCall($delay, $onComplete, $onCompleteParams, $onCompleteScope, $persist) /*: 12 8 1 9 10 11 */
   {
      return new gs.TweenMax($onComplete, 0, {delay: $delay, onComplete: $onComplete, onCompleteParams: $onCompleteParams, onCompleteScope: $onCompleteScope, persist: $persist, overwrite: 0});
   }
   static function parseBeziers($props, $through) /*: 11 5 10 */
   {
      var _loc2_ = undefined;
      var _loc1_ = undefined;
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      var _loc6_ = {};
      if($through)
      {
         for(var _loc4_ in $props)
         {
            _loc1_ = $props[_loc4_];
            _loc6_[_loc4_] = _loc3_ = [];
            if(_loc1_.length > 2)
            {
               _loc3_[_loc3_.length] = {s: _loc1_[0], cp: _loc1_[1] - (_loc1_[2] - _loc1_[0]) / 4, e: _loc1_[1]};
               for(_loc2_ = 1; _loc2_ < _loc1_.length - 1; _loc2_++)
               {
                  _loc3_[_loc3_.length] = {s: _loc1_[_loc2_], cp: _loc1_[_loc2_] + (_loc1_[_loc2_] - _loc3_[_loc2_ - 1].cp), e: _loc1_[_loc2_ + 1]};
               }
            }
            else
            {
               _loc3_[_loc3_.length] = {s: _loc1_[0], cp: (_loc1_[0] + _loc1_[1]) / 2, e: _loc1_[1]};
            }
         }
      }
      else
      {
         for(var _loc4_ in $props)
         {
            _loc1_ = $props[_loc4_];
            _loc6_[_loc4_] = _loc3_ = [];
            if(_loc1_.length > 3)
            {
               _loc3_[_loc3_.length] = {s: _loc1_[0], cp: _loc1_[1], e: (_loc1_[1] + _loc1_[2]) / 2};
               for(_loc2_ = 2; _loc2_ < _loc1_.length - 2; _loc2_++)
               {
                  _loc3_[_loc3_.length] = {s: _loc3_[_loc2_ - 2].e, cp: _loc1_[_loc2_], e: (_loc1_[_loc2_] + _loc1_[_loc2_ + 1]) / 2};
               }
               _loc3_[_loc3_.length] = {s: _loc3_[_loc3_.length - 1].e, cp: _loc1_[_loc1_.length - 2], e: _loc1_[_loc1_.length - 1]};
            }
            else if(_loc1_.length == 3)
            {
               _loc3_[_loc3_.length] = {s: _loc1_[0], cp: _loc1_[1], e: _loc1_[2]};
            }
            else if(_loc1_.length == 2)
            {
               _loc3_[_loc3_.length] = {s: _loc1_[0], cp: (_loc1_[0] + _loc1_[1]) / 2, e: _loc1_[1]};
            }
         }
      }
      return _loc6_;
   }
   static function getTweensOf($target)
   {
      var _loc2_ = gs.TweenLite.masterList[gs.TweenLite.getID($target, true)].tweens;
      var _loc3_ = [];
      if(_loc2_ != undefined)
      {
         for(_loc1_ = _loc2_.length - 1; _loc1_ > -1; _loc1_--)
         {
            if(!_loc2_[_loc1_].gc)
            {
               _loc3_[_loc3_.length] = _loc2_[_loc1_];
            }
         }
      }
      return _loc3_;
   }
   static function isTweening($target)
   {
      var _loc2_ = gs.TweenMax.getTweensOf($target);
      for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
      {
         if(_loc2_[_loc1_].active && !_loc2_[_loc1_].gc)
         {
            return true;
         }
      }
      return false;
   }
   static function getAllTweens()
   {
      var _loc5_ = gs.TweenLite.masterList;
      var _loc3_ = [];
      var _loc2_ = undefined;
      var _loc4_ = undefined;
      var _loc1_ = undefined;
      for(var _loc4_ in _loc5_)
      {
         _loc2_ = _loc5_[_loc4_].tweens;
         for(_loc1_ = _loc2_.length - 1; _loc1_ > -1; _loc1_--)
         {
            if(!_loc2_[_loc1_].gc)
            {
               _loc3_[_loc3_.length] = _loc2_[_loc1_];
            }
         }
      }
      for(var _loc4_ in gs.TweenMax._pausedTweens)
      {
         _loc3_[_loc3_.length] = gs.TweenMax._pausedTweens[_loc4_];
      }
      return _loc3_;
   }
   static function killAllTweens($complete)
   {
      gs.TweenMax.killAll($complete, true, false);
   }
   static function killAllDelayedCalls($complete)
   {
      gs.TweenMax.killAll($complete, false, true);
   }
   static function killAll($complete, $tweens, $delayedCalls)
   {
      if($tweens == undefined)
      {
         $tweens = true;
      }
      if($delayedCalls == undefined)
      {
         $delayedCalls = false;
      }
      var _loc2_ = gs.TweenMax.getAllTweens();
      var _loc3_ = undefined;
      for(var _loc1_ = _loc2_.length - 1; _loc1_ > -1; _loc1_--)
      {
         _loc3_ = _loc2_[_loc1_].target == _loc2_[_loc1_].vars.onComplete;
         if(_loc3_ == $delayedCalls || _loc3_ != $tweens)
         {
            if($complete)
            {
               _loc2_[_loc1_].complete(false);
               _loc2_[_loc1_].clear();
            }
            else
            {
               gs.TweenLite.removeTween(_loc2_[_loc1_], true);
            }
         }
      }
   }
   static function pauseAll($tweens, $delayedCalls)
   {
      gs.TweenMax.changePause(true, $tweens, $delayedCalls);
   }
   static function resumeAll($tweens, $delayedCalls)
   {
      gs.TweenMax.changePause(false, $tweens, $delayedCalls);
   }
   static function changePause($pause, $tweens, $delayedCalls) /*: 7 6 4 5 */
   {
      if($pause == undefined)
      {
         $pause = true;
      }
      if($tweens == undefined)
      {
         $tweens = true;
      }
      if($delayedCalls == undefined)
      {
         $delayedCalls = false;
      }
      var _loc2_ = gs.TweenMax.getAllTweens();
      var _loc3_ = undefined;
      for(var _loc1_ = _loc2_.length - 1; _loc1_ > -1; _loc1_--)
      {
         _loc3_ = _loc2_[_loc1_].target == _loc2_[_loc1_].vars.onComplete;
         if(_loc2_[_loc1_] instanceof gs.TweenMax && (_loc3_ == $delayedCalls || _loc3_ != $tweens))
         {
            _loc2_[_loc1_].paused = $pause;
         }
      }
   }
   static function hexColorsProxy($o, $time)
   {
      $o.info.target[$o.info.prop] = $o.target.r << 16 | $o.target.g << 8 | $o.target.b;
   }
   static function bezierProxy($o, $time)
   {
      var _loc6_ = $o.target.t;
      var _loc3_ = $o.info.props;
      var _loc8_ = $o.info.target;
      var _loc2_ = undefined;
      var _loc1_ = undefined;
      var _loc4_ = undefined;
      var _loc7_ = undefined;
      var _loc5_ = undefined;
      if(_loc6_ == 1)
      {
         for(var _loc1_ in _loc3_)
         {
            _loc2_ = _loc3_[_loc1_].length - 1;
            _loc8_[_loc1_] = _loc3_[_loc1_][_loc2_].e;
         }
      }
      else
      {
         for(var _loc1_ in _loc3_)
         {
            _loc5_ = _loc3_[_loc1_].length;
            if(_loc6_ < 0)
            {
               _loc2_ = 0;
            }
            else if(_loc6_ >= 1)
            {
               _loc2_ = _loc5_ - 1;
            }
            else
            {
               _loc2_ = _loc5_ * _loc6_ >> 0;
            }
            _loc7_ = (_loc6_ - _loc2_ * (1 / _loc5_)) * _loc5_;
            _loc4_ = _loc3_[_loc1_][_loc2_];
            _loc8_[_loc1_] = _loc4_.s + _loc7_ * (2 * (1 - _loc7_) * (_loc4_.cp - _loc4_.s) + _loc7_ * (_loc4_.e - _loc4_.s));
         }
      }
   }
   static function bezierProxy2($o, $time)
   {
      gs.TweenMax.bezierProxy($o, $time);
      var _loc4_ = {};
      var _loc3_ = $o.info.target;
      $o.info.target = _loc4_;
      $o.target.t += 0.01;
      gs.TweenMax.bezierProxy($o);
      var _loc5_ = $o.info.orientToBezier;
      var _loc10_ = undefined;
      var _loc7_ = undefined;
      var _loc6_ = undefined;
      var _loc1_ = undefined;
      var _loc8_ = undefined;
      var _loc2_ = undefined;
      for(_loc2_ = 0; _loc2_ < _loc5_.length; _loc2_++)
      {
         _loc1_ = _loc5_[_loc2_];
         _loc8_ = _loc1_[3] || 0;
         _loc7_ = _loc4_[_loc1_[0]] - _loc3_[_loc1_[0]];
         _loc6_ = _loc4_[_loc1_[1]] - _loc3_[_loc1_[1]];
         _loc3_[_loc1_[2]] = Math.atan2(_loc6_, _loc7_) * gs.TweenMax.RAD2DEG + _loc8_;
      }
      $o.info.target = _loc3_;
      $o.target.t -= 0.01;
   }
   function get paused()
   {
      return !isNaN(this.pauseTime);
   }
   function set paused($b)
   {
      if($b)
      {
         this.pause();
      }
      else
      {
         this.resume();
      }
   }
   function get reversed()
   {
      return this.ease == this._thisReverseEase;
   }
   function set reversed($b)
   {
      if(this.__get__reversed() != $b)
      {
         this.reverse();
      }
   }
   static function set globalTimeScale($n)
   {
      gs.TweenFilterLite.setGlobalTimeScale($n);
   }
   static function get globalTimeScale()
   {
      return gs.TweenFilterLite._globalTimeScale;
   }
   function get progress()
   {
      var _loc3_ = !isNaN(this.pauseTime) ? this.pauseTime : gs.TweenLite.currentTime;
      var _loc2_ = ((_loc3_ - this.initTime) / 1000 - this.delay / this.combinedTimeScale) / this.duration * this.combinedTimeScale;
      if(_loc2_ > 1)
      {
         return 1;
      }
      else if(_loc2_ < 0)
      {
         return 0;
      }
      else
      {
         return _loc2_;
      }
   }
   function set progress($n)
   {
      this.startTime = gs.TweenLite.currentTime - this.duration * $n * 1000;
      this.initTime = this.startTime - this.delay * (1000 / this.combinedTimeScale);
      if(!this.started)
      {
         this.activate();
      }
      this.render(gs.TweenLite.currentTime);
      if(!isNaN(this.pauseTime))
      {
         this.pauseTime = gs.TweenLite.currentTime;
         this.startTime = 999999999999999.0;
         this.active = false;
      }
   }
}
