class gs.TweenLite
{
   static var version = 5.8;
   static var _all = new Object();
   static var _cnt = -16000;
   static var killDelayedCallsTo = gs.TweenLite.killTweensOf;
   function TweenLite($target, $duration, $vars) /*: 8 3 4 6 */
   {
      gs.TweenLite._cnt++;
      this.tweenID = "tw" + gs.TweenLite._cnt;
      this.endTargetID = gs.TweenLite.getID($target, true);
      if($vars.overwrite != false && $target != undefined)
      {
         delete gs.TweenLite._all[this.endTargetID];
         gs.TweenLite._all[this.endTargetID] = {info: [$target, this.endTargetID]};
      }
      gs.TweenLite._all[this.endTargetID][this.tweenID] = this;
      this.vars = $vars;
      this.duration = $duration;
      this.delay = $vars.delay || 0;
      if($duration == 0)
      {
         this.duration = 0.001;
         if(this.delay == 0)
         {
            this.vars.runBackwards = true;
         }
      }
      this.target = this._endTarget = $target;
      if(typeof this.vars.ease != "function")
      {
         this.vars.ease = gs.TweenLite.easeOut;
      }
      if(this.vars.easeParams != undefined)
      {
         this.vars.proxiedEase = this.vars.ease;
         this.vars.ease = this.easeProxy;
      }
      if(this.vars.mcColor != undefined)
      {
         this.vars.tint = this.vars.mcColor;
      }
      if(typeof this.vars.autoAlpha == "number")
      {
         this.vars._alpha = this.vars.autoAlpha;
      }
      this.tweens = {};
      this.extraTweens = {};
      this.initTime = getTimer();
      if(this.vars.runBackwards == true)
      {
         this.initTweenVals();
      }
      this._active = false;
      if($duration == 0 && this.delay == 0)
      {
         this.complete(true);
      }
      else
      {
         if(gs.TweenLite._e._visible != false)
         {
            if(!_root.tweenLite_mc)
            {
               _loc5_ = _root.getNextHighestDepth() || 9999;
               gs.TweenLite._e = _root.createEmptyMovieClip("tweenLite_mc", _loc5_);
               gs.TweenLite._e.swapDepths(-1);
            }
            else
            {
               gs.TweenLite._e = _root.tweenLite_mc;
            }
            gs.TweenLite._e._visible = false;
            clearInterval(gs.TweenLite._gc);
            gs.TweenLite._gc = setInterval(gs.TweenLite.killGarbage, 2000);
         }
         gs.TweenLite._e.onEnterFrame = gs.TweenLite.executeAll;
      }
   }
   function initTweenVals()
   {
      var _loc5_ = this.delay - (getTimer() - this.initTime) / 1000;
      var _loc8_ = undefined;
      if(this.target instanceof Array)
      {
         _loc7_ = this.vars.endArray || [];
         for(_loc2_ = 0; _loc2_ < _loc7_.length; _loc2_++)
         {
            if(this.target[_loc2_] != _loc7_[_loc2_] && this.target[_loc2_] != undefined)
            {
               this.tweens[_loc2_.toString()] = {o: this.target, s: this.target[_loc2_], c: _loc7_[_loc2_] - this.target[_loc2_]};
            }
         }
      }
      else
      {
         for(var _loc27_ in this.vars)
         {
            if(_loc27_ == "delay" || _loc27_ == "ease" || _loc27_ == "overwrite" || _loc27_ == "onComplete" || _loc27_ == "onCompleteParams" || _loc27_ == "runBackwards" || _loc27_ == "onUpdate" || _loc27_ == "onUpdateParams" || _loc27_ == "autoAlpha" || _loc27_ == "_autoAlpha" || _loc27_ == "onStart" || _loc27_ == "onStartParams" || _loc27_ == "easeParams" || _loc27_ == "mcColor")
            {
            }
            else if(_loc27_ == "tint" && (typeof this.target == "movieclip" || this.target instanceof TextField))
            {
               this.color = new Color(this.target);
               this.colorParts = this.color.getTransform();
               _loc6_ = undefined;
               _loc4_ = undefined;
               if(this.vars[_loc27_] == null || this.vars[_loc27_] == "")
               {
                  if(this.vars._alpha != undefined)
                  {
                     _loc4_ = this.vars._alpha;
                     delete this.vars._alpha;
                     delete this.tweens._alpha;
                  }
                  else
                  {
                     _loc4_ = this.target._alpha;
                  }
                  _loc6_ = {rb: 0, gb: 0, bb: 0, ra: _loc4_, ga: _loc4_, ba: _loc4_, ease: this.vars.ease, delay: _loc5_, overwrite: false, runBackwards: this.vars.runBackwards};
               }
               else
               {
                  _loc6_ = {rb: this.vars[_loc27_] >> 16, gb: this.vars[_loc27_] >> 8 & 255, bb: this.vars[_loc27_] & 255, ra: 0, ga: 0, ba: 0, ease: this.vars.ease, delay: _loc5_, overwrite: false, runBackwards: this.vars.runBackwards};
               }
               _loc10_ = new gs.TweenLite(this.colorParts, this.duration, _loc6_);
               _loc11_ = new gs.TweenLite(this, this.duration, {colorProxy: 1, delay: _loc5_, overwrite: false, runBackwards: this.vars.runBackwards});
               _loc10_.endTarget = _loc11_.endTarget = this.target;
            }
            else if(_loc27_ == "volume" && typeof this.target == "movieclip")
            {
               this._sound = new Sound(this.target);
               _loc9_ = new gs.TweenLite(this, this.duration, {volumeProxy: this.vars[_loc27_], ease: gs.TweenLite.easeOut, delay: _loc5_, overwrite: false, runBackwards: this.vars.runBackwards});
               _loc9_.endTarget = this.target;
            }
            else if(this.target[_loc27_] != undefined)
            {
               if(typeof this.vars[_loc27_] == "number")
               {
                  _loc8_ = this.vars[_loc27_] - this.target[_loc27_];
               }
               else
               {
                  _loc8_ = Number(this.vars[_loc27_]);
               }
               this.tweens[_loc27_] = {o: this.target, s: this.target[_loc27_], c: _loc8_};
            }
            else
            {
               this.extraTweens[_loc27_] = {o: this.target, s: 0, c: 0, v: this.vars[_loc27_]};
            }
         }
      }
      if(this.vars.runBackwards == true)
      {
         _loc3_ = undefined;
         for(var _loc27_ in this.tweens)
         {
            _loc3_ = this.tweens[_loc27_];
            _loc3_.s += _loc3_.c;
            _loc3_.c *= -1;
            _loc3_.o[_loc27_] = _loc3_.s;
         }
         if(this.vars.onUpdate != undefined)
         {
            this.vars.onUpdate.apply(null, this.vars.onUpdateParams);
         }
      }
      if(typeof this.vars.autoAlpha == "number")
      {
         this.target._visible = !(this.vars.runBackwards == true && this.target._alpha == 0);
      }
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
   static function delayedCall($delay, $onComplete, $onCompleteParams) /*: 8 6 1 7 */
   {
      return new gs.TweenLite($onComplete, 0, {delay: $delay, onComplete: $onComplete, onCompleteParams: $onCompleteParams, overwrite: false});
   }
   static function removeTween($t) /*: 3 1 */
   {
      gs.TweenLite._all[$t.endTargetID][$t.tweenID] = {active: false};
      delete gs.TweenLite._all[$t.endTargetID][$t.tweenID];
   }
   static function killTweensOf($tg, $complete) /*: 6 5 4 */
   {
      var _loc3_ = gs.TweenLite.getID($tg, true);
      if($complete)
      {
         _loc1_ = gs.TweenLite._all[_loc3_];
         for(var _loc2_ in _loc1_)
         {
            _loc1_[_loc2_].complete(false);
         }
      }
      delete gs.TweenLite._all[_loc3_];
   }
   function complete($skipRender)
   {
      if($skipRender != true)
      {
         this.startTime = 0;
         this.render(this.duration * 1000);
         return;
      }
      if(typeof this.vars.autoAlpha == "number" && this.target._alpha == 0)
      {
         this.target._visible = false;
      }
      if(this.vars.onComplete)
      {
         this.vars.onComplete.apply(null, this.vars.onCompleteParams);
      }
      gs.TweenLite.removeTween(this);
   }
   static function getID($tg, $lookup) /*: 7 2 6 */
   {
      var _loc3_ = undefined;
      if($lookup)
      {
         _loc1_ = gs.TweenLite._all;
         if(typeof $tg == "movieclip")
         {
            if(_loc1_[String($tg)] != undefined)
            {
               return String($tg);
            }
            else
            {
               _loc3_ = String($tg);
               gs.TweenLite._all[_loc3_] = {info: [$tg, _loc3_]};
               return _loc3_;
            }
         }
         else
         {
            for(var _loc4_ in _loc1_)
            {
               if(_loc1_[_loc4_].info[0] == $tg)
               {
                  return _loc4_;
               }
            }
         }
      }
      gs.TweenLite._cnt++;
      _loc3_ = "t" + gs.TweenLite._cnt;
      gs.TweenLite._all[_loc3_] = {info: [$tg, _loc3_]};
      return _loc3_;
   }
   function render(t)
   {
      var _loc4_ = (t - this.startTime) / 1000;
      if(_loc4_ > this.duration)
      {
         _loc4_ = this.duration;
      }
      var _loc2_ = undefined;
      var _loc3_ = this.vars.ease(_loc4_, 0, 1, this.duration);
      for(var _loc5_ in this.tweens)
      {
         _loc2_ = this.tweens[_loc5_];
         _loc2_.o[_loc5_] = _loc2_.s + _loc3_ * _loc2_.c;
      }
      if(this.vars.onUpdate != undefined)
      {
         this.vars.onUpdate.apply(null, this.vars.onUpdateParams);
      }
      if(_loc4_ == this.duration)
      {
         this.complete(true);
      }
   }
   static function executeAll()
   {
      var _loc2_ = gs.TweenLite._all;
      var _loc3_ = getTimer();
      var _loc1_ = undefined;
      for(var _loc5_ in _loc2_)
      {
         for(var _loc4_ in _loc2_[_loc5_])
         {
            _loc1_ = _loc2_[_loc5_][_loc4_];
            if(_loc1_.active)
            {
               _loc1_.render(_loc3_);
            }
         }
      }
   }
   static function killGarbage()
   {
      if(gs.TweenLite._e.onEnterFrame != null)
      {
         _loc1_ = gs.TweenLite._all;
         _loc2_ = undefined;
         _loc3_ = undefined;
         _loc5_ = undefined;
         _loc6_ = 0;
         _loc4_ = 0;
         for(var _loc3_ in _loc1_)
         {
            _loc4_ = 0;
            for(var _loc5_ in _loc1_[_loc3_])
            {
               _loc2_ = _loc1_[_loc3_][_loc5_];
               if(_loc2_.tweens == undefined)
               {
                  false;
               }
               else
               {
                  _loc4_++;
               }
            }
            if(_loc4_ == 0)
            {
               delete _loc1_[_loc3_];
            }
            else
            {
               _loc6_++;
            }
         }
         if(_loc6_ == 0)
         {
            gs.TweenLite._e.onEnterFrame = null;
         }
      }
   }
   static function easeOut($t, $b, $c, $d) /*: 5 1 4 3 2 */
   {
      return -$c * ($t /= $d) * ($t - 2) + $b;
   }
   function easeProxy($t, $b, $c, $d)
   {
      var _loc3_ = this;
      return _loc3_.proxiedEase.apply(null, arguments.concat(_loc3_.easeParams));
   }
   function get active()
   {
      if(this._active)
      {
         return true;
      }
      else if((getTimer() - this.initTime) / 1000 > this.delay)
      {
         this._active = true;
         this.startTime = this.initTime + this.delay * 1000;
         if(this.vars.runBackwards != true)
         {
            this.initTweenVals();
         }
         else if(typeof this.vars.autoAlpha == "number")
         {
            this.target._visible = true;
         }
         if(this.duration == 0.001)
         {
            this.startTime -= 1;
         }
         if(this.vars.onStart != undefined)
         {
            this.vars.onStart.apply(null, this.vars.onStartParams);
         }
         return true;
      }
      else
      {
         return false;
      }
   }
   function set endTarget($t) /*: 4 2 */
   {
      gs.TweenLite._all[this.endTargetID][this.tweenID] = {active: false};
      delete gs.TweenLite._all[this.endTargetID][this.tweenID];
      this.endTargetID = gs.TweenLite.getID($t, true);
      this._endTarget = $t;
      gs.TweenLite._all[this.endTargetID][this.tweenID] = this;
   }
   function set volumeProxy($n)
   {
      this._sound.setVolume($n);
   }
   function get volumeProxy()
   {
      return this._sound.getVolume();
   }
   function set colorProxy($n)
   {
      this.color.setTransform(this.colorParts);
   }
   function get colorProxy()
   {
      return 0;
   }
}
