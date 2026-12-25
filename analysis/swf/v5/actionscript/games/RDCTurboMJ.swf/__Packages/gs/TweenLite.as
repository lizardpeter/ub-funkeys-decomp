class gs.TweenLite
{
   var _active;
   var _endTarget;
   var _sound;
   var color;
   var colorParts;
   var delay;
   var duration;
   var endTargetID;
   var extraTweens;
   var initTime;
   var startTime;
   var target;
   var tweenID;
   var tweens;
   var vars;
   static var _e;
   static var _gc;
   static var version = 5.8;
   static var _all = new Object();
   static var _cnt = -16000;
   static var killDelayedCallsTo = killTweensOf;
   function TweenLite($target, $duration, $vars)
   {
      _cnt++;
      this.tweenID = "tw" + _cnt;
      this.endTargetID = getID($target,true);
      if($vars.overwrite != false && $target != undefined)
      {
         delete _all[this.endTargetID];
         _all[this.endTargetID] = {info:[$target,this.endTargetID]};
      }
      _all[this.endTargetID][this.tweenID] = this;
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
         this.vars.ease = easeOut;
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
      var _loc5_;
      if($duration == 0 && this.delay == 0)
      {
         this.complete(true);
      }
      else
      {
         if(_e._visible != false)
         {
            if(!_root.tweenLite_mc)
            {
               _loc5_ = _root.getNextHighestDepth() || 9999;
               _e = _root.createEmptyMovieClip("tweenLite_mc",_loc5_);
               _e.swapDepths(-1);
            }
            else
            {
               _e = _root.tweenLite_mc;
            }
            _e._visible = false;
            clearInterval(_gc);
            _gc = setInterval(killGarbage,2000);
         }
         _e.onEnterFrame = executeAll;
      }
   }
   function initTweenVals()
   {
      var _loc5_ = this.delay - (getTimer() - this.initTime) / 1000;
      var _loc8_;
      var _loc7_;
      var _loc2_;
      var _loc6_;
      var _loc4_;
      var _loc10_;
      var _loc11_;
      var _loc9_;
      if(this.target instanceof Array)
      {
         _loc7_ = this.vars.endArray || [];
         _loc2_ = 0;
         while(_loc2_ < _loc7_.length)
         {
            if(this.target[_loc2_] != _loc7_[_loc2_] && this.target[_loc2_] != undefined)
            {
               this.tweens[_loc2_.toString()] = {o:this.target,s:this.target[_loc2_],c:_loc7_[_loc2_] - this.target[_loc2_]};
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      else
      {
         for(var _loc27_ in this.vars)
         {
            if(!(_loc27_ == "delay" || _loc27_ == "ease" || _loc27_ == "overwrite" || _loc27_ == "onComplete" || _loc27_ == "onCompleteParams" || _loc27_ == "runBackwards" || _loc27_ == "onUpdate" || _loc27_ == "onUpdateParams" || _loc27_ == "autoAlpha" || _loc27_ == "_autoAlpha" || _loc27_ == "onStart" || _loc27_ == "onStartParams" || _loc27_ == "easeParams" || _loc27_ == "mcColor"))
            {
               if(_loc27_ == "tint" && (typeof this.target == "movieclip" || this.target instanceof TextField))
               {
                  this.color = new Color(this.target);
                  this.colorParts = this.color.getTransform();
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
                     _loc6_ = {rb:0,gb:0,bb:0,ra:_loc4_,ga:_loc4_,ba:_loc4_,ease:this.vars.ease,delay:_loc5_,overwrite:false,runBackwards:this.vars.runBackwards};
                  }
                  else
                  {
                     _loc6_ = {rb:this.vars[_loc27_] >> 16,gb:this.vars[_loc27_] >> 8 & 0xFF,bb:this.vars[_loc27_] & 0xFF,ra:0,ga:0,ba:0,ease:this.vars.ease,delay:_loc5_,overwrite:false,runBackwards:this.vars.runBackwards};
                  }
                  _loc10_ = new gs.TweenLite(this.colorParts,this.duration,_loc6_);
                  _loc11_ = new gs.TweenLite(this,this.duration,{colorProxy:1,delay:_loc5_,overwrite:false,runBackwards:this.vars.runBackwards});
                  _loc10_.endTarget = _loc11_.endTarget = this.target;
               }
               else if(_loc27_ == "volume" && typeof this.target == "movieclip")
               {
                  this._sound = new Sound(this.target);
                  _loc9_ = new gs.TweenLite(this,this.duration,{volumeProxy:this.vars[_loc27_],ease:easeOut,delay:_loc5_,overwrite:false,runBackwards:this.vars.runBackwards});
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
                  this.tweens[_loc27_] = {o:this.target,s:this.target[_loc27_],c:_loc8_};
               }
               else
               {
                  this.extraTweens[_loc27_] = {o:this.target,s:0,c:0,v:this.vars[_loc27_]};
               }
            }
         }
      }
      var _loc3_;
      if(this.vars.runBackwards == true)
      {
         for(_loc27_ in this.tweens)
         {
            _loc3_ = this.tweens[_loc27_];
            _loc3_.s += _loc3_.c;
            _loc3_.c *= -1;
            _loc3_.o[_loc27_] = _loc3_.s;
         }
         if(this.vars.onUpdate != undefined)
         {
            this.vars.onUpdate.apply(null,this.vars.onUpdateParams);
         }
      }
      if(typeof this.vars.autoAlpha == "number")
      {
         this.target._visible = !(this.vars.runBackwards == true && this.target._alpha == 0);
      }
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
   static function delayedCall($delay, $onComplete, $onCompleteParams)
   {
      return new gs.TweenLite($onComplete,0,{delay:$delay,onComplete:$onComplete,onCompleteParams:$onCompleteParams,overwrite:false});
   }
   static function removeTween($t)
   {
      _all[$t.endTargetID][$t.tweenID] = {active:false};
      delete _all[$t.endTargetID][$t.tweenID];
   }
   static function killTweensOf($tg, $complete)
   {
      var _loc3_ = getID($tg,true);
      var _loc1_;
      if($complete)
      {
         _loc1_ = _all[_loc3_];
         for(var _loc2_ in _loc1_)
         {
            _loc1_[_loc2_].complete(false);
         }
      }
      delete _all[_loc3_];
   }
   function complete($skipRender)
   {
      if($skipRender != true)
      {
         this.startTime = 0;
         this.render(this.duration * 1000);
         return undefined;
      }
      if(typeof this.vars.autoAlpha == "number" && this.target._alpha == 0)
      {
         this.target._visible = false;
      }
      if(this.vars.onComplete)
      {
         this.vars.onComplete.apply(null,this.vars.onCompleteParams);
      }
      removeTween(this);
   }
   static function getID($tg, $lookup)
   {
      var _loc3_;
      var _loc1_;
      if($lookup)
      {
         _loc1_ = _all;
         if(typeof $tg == "movieclip")
         {
            if(_loc1_[String($tg)] != undefined)
            {
               return String($tg);
            }
            _loc3_ = String($tg);
            _all[_loc3_] = {info:[$tg,_loc3_]};
            return _loc3_;
         }
         for(var _loc4_ in _loc1_)
         {
            if(_loc1_[_loc4_].info[0] == $tg)
            {
               return _loc4_;
            }
         }
      }
      _cnt++;
      _loc3_ = "t" + _cnt;
      _all[_loc3_] = {info:[$tg,_loc3_]};
      return _loc3_;
   }
   function render(t)
   {
      var _loc4_ = (t - this.startTime) / 1000;
      if(_loc4_ > this.duration)
      {
         _loc4_ = this.duration;
      }
      var _loc2_;
      var _loc3_ = this.vars.ease(_loc4_,0,1,this.duration);
      for(var _loc5_ in this.tweens)
      {
         _loc2_ = this.tweens[_loc5_];
         _loc2_.o[_loc5_] = _loc2_.s + _loc3_ * _loc2_.c;
      }
      if(this.vars.onUpdate != undefined)
      {
         this.vars.onUpdate.apply(null,this.vars.onUpdateParams);
      }
      if(_loc4_ == this.duration)
      {
         this.complete(true);
      }
   }
   static function executeAll()
   {
      var _loc2_ = _all;
      var _loc3_ = getTimer();
      var _loc1_;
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
      var _loc1_;
      var _loc2_;
      var _loc3_;
      var _loc5_;
      var _loc6_;
      var _loc4_;
      if(_e.onEnterFrame != null)
      {
         _loc1_ = _all;
         _loc6_ = 0;
         _loc4_ = 0;
         for(_loc3_ in _loc1_)
         {
            _loc4_ = 0;
            for(_loc5_ in _loc1_[_loc3_])
            {
               _loc2_ = _loc1_[_loc3_][_loc5_];
               if(_loc2_.tweens == undefined)
               {
                  false;
               }
               else
               {
                  _loc4_ = _loc4_ + 1;
               }
            }
            if(_loc4_ == 0)
            {
               delete _loc1_[_loc3_];
            }
            else
            {
               _loc6_ = _loc6_ + 1;
            }
         }
         if(_loc6_ == 0)
         {
            _e.onEnterFrame = null;
         }
      }
   }
   static function easeOut($t, $b, $c, $d)
   {
      return (- $c) * ($t /= $d) * ($t - 2) + $b;
   }
   function easeProxy($t, $b, $c, $d)
   {
      var _loc3_ = this;
      return _loc3_.proxiedEase.apply(null,arguments.concat(_loc3_.easeParams));
   }
   function get active()
   {
      if(this._active)
      {
         return true;
      }
      if((getTimer() - this.initTime) / 1000 > this.delay)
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
            this.vars.onStart.apply(null,this.vars.onStartParams);
         }
         return true;
      }
      return false;
   }
   function set endTarget($t)
   {
      _all[this.endTargetID][this.tweenID] = {active:false};
      delete _all[this.endTargetID][this.tweenID];
      this.endTargetID = getID($t,true);
      this._endTarget = $t;
      _all[this.endTargetID][this.tweenID] = this;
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
