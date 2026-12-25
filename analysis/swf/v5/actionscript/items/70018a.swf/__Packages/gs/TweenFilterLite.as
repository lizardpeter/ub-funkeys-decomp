class gs.TweenFilterLite extends gs.TweenLite
{
   var _clrsa;
   var _cmf;
   var _endMatrix;
   var _filters;
   var _hasUpdate;
   var _hst;
   var _matrix;
   var _roundProps;
   var _subTweens;
   var _timeScale;
   var combinedTimeScale;
   var complete;
   var delay;
   var duration;
   var ease;
   var endTargetID;
   var initTime;
   var startTime;
   var target;
   var tweens;
   var vars;
   static var version = 9.27;
   static var delayedCall = gs.TweenLite.delayedCall;
   static var killTweensOf = gs.TweenLite.killTweensOf;
   static var killDelayedCallsTo = gs.TweenLite.killTweensOf;
   static var _globalTimeScale = 1;
   static var _idMatrix = [1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0];
   static var _lumR = 0.212671;
   static var _lumG = 0.71516;
   static var _lumB = 0.072169;
   var _hf = false;
   function TweenFilterLite($target, $duration, $vars)
   {
      super($target,$duration,$vars);
      if(this.combinedTimeScale != 1 && this.target instanceof gs.TweenFilterLite)
      {
         this._timeScale = 1;
         this.combinedTimeScale = _globalTimeScale;
      }
      else
      {
         this._timeScale = this.combinedTimeScale;
         this.combinedTimeScale *= _globalTimeScale;
      }
      if(this.combinedTimeScale != 1 && this.delay != 0)
      {
         this.startTime = this.initTime + this.delay * (1000 / this.combinedTimeScale);
      }
      if(gs.TweenLite.version < 9.26)
      {
         trace("TweenFilterLite error: Please update your TweenLite class or try clearing your ASO files. TweenFilterLite requires a more recent version. Download updates at http://www.TweenLite.com.");
      }
   }
   static function to($target, $duration, $vars)
   {
      return new gs.TweenFilterLite($target,$duration,$vars);
   }
   static function from($target, $duration, $vars)
   {
      $vars.runBackwards = true;
      return new gs.TweenFilterLite($target,$duration,$vars);
   }
   function initTweenVals($hrp, $reservedProps)
   {
      if($hrp != true && gs.TweenLite.overwriteManager.enabled)
      {
         gs.TweenLite.overwriteManager.manageOverwrites(this,gs.TweenLite.masterList[this.endTargetID].tweens);
      }
      this._clrsa = [];
      this._filters = [];
      this._matrix = _idMatrix.slice();
      $reservedProps = $reservedProps || "";
      $reservedProps += " blurFilter glowFilter colorMatrixFilter dropShadowFilter bevelFilter roundProps ";
      this._roundProps = this.vars.roundProps instanceof Array;
      var _loc3_;
      var _loc6_;
      var _loc9_;
      var _loc4_;
      if(typeof this.target == "movieclip" || this.target instanceof TextField)
      {
         if(this.vars.blurFilter != undefined)
         {
            _loc6_ = this.vars.blurFilter;
            this.addFilter("blurFilter",_loc6_,flash.filters.BlurFilter,["blurX","blurY","quality"],new flash.filters.BlurFilter(0,0,_loc6_.quality || 2));
         }
         if(this.vars.glowFilter != undefined)
         {
            _loc6_ = this.vars.glowFilter;
            this.addFilter("glowFilter",_loc6_,flash.filters.GlowFilter,["alpha","blurX","blurY","color","quality","strength","inner","knockout"],new flash.filters.GlowFilter(16777215,0,0,0,_loc6_.strength || 1,_loc6_.quality || 2,_loc6_.inner,_loc6_.knockout));
         }
         if(this.vars.colorMatrixFilter != undefined)
         {
            _loc6_ = this.vars.colorMatrixFilter;
            _loc9_ = this.addFilter("colorMatrixFilter",_loc6_,flash.filters.ColorMatrixFilter,[],new flash.filters.ColorMatrixFilter(this._matrix));
            this._cmf = _loc9_.filter;
            this._matrix = this._cmf.matrix;
            if(_loc6_.matrix != undefined && _loc6_.matrix instanceof Array)
            {
               this._endMatrix = _loc6_.matrix;
            }
            else
            {
               if(_loc6_.relative == true)
               {
                  this._endMatrix = this._matrix.slice();
               }
               else
               {
                  this._endMatrix = _idMatrix.slice();
               }
               this._endMatrix = setBrightness(this._endMatrix,_loc6_.brightness);
               this._endMatrix = setContrast(this._endMatrix,_loc6_.contrast);
               this._endMatrix = setHue(this._endMatrix,_loc6_.hue);
               this._endMatrix = setSaturation(this._endMatrix,_loc6_.saturation);
               this._endMatrix = setThreshold(this._endMatrix,_loc6_.threshold);
               if(!isNaN(_loc6_.colorize))
               {
                  this._endMatrix = colorize(this._endMatrix,_loc6_.colorize,_loc6_.amount);
               }
               else if(!isNaN(_loc6_.color))
               {
                  this._endMatrix = colorize(this._endMatrix,_loc6_.color,_loc6_.amount);
               }
            }
            _loc3_ = 0;
            while(_loc3_ < this._endMatrix.length)
            {
               if(this._matrix[_loc3_] != this._endMatrix[_loc3_] && this._matrix[_loc3_] != undefined)
               {
                  this.tweens[this.tweens.length] = [this._matrix,_loc3_.toString(),this._matrix[_loc3_],this._endMatrix[_loc3_] - this._matrix[_loc3_],"colorMatrixFilter"];
               }
               _loc3_ = _loc3_ + 1;
            }
         }
         if(this.vars.dropShadowFilter != undefined)
         {
            _loc6_ = this.vars.dropShadowFilter;
            this.addFilter("dropShadowFilter",_loc6_,flash.filters.DropShadowFilter,["alpha","angle","blurX","blurY","color","distance","quality","strength","inner","knockout","hideObject"],new flash.filters.DropShadowFilter(0,45,0,0,0,0,1,_loc6_.quality || 2,_loc6_.inner,_loc6_.knockout,_loc6_.hideObject));
         }
         if(this.vars.bevelFilter != undefined)
         {
            _loc6_ = this.vars.bevelFilter;
            this.addFilter("bevelFilter",_loc6_,flash.filters.BevelFilter,["angle","blurX","blurY","distance","highlightAlpha","highlightColor","quality","shadowAlpha","shadowColor","strength"],new flash.filters.BevelFilter(0,0,16777215,0.5,0,0.5,2,2,0,_loc6_.quality || 2));
         }
         if(this.vars.runBackwards == true)
         {
            _loc3_ = 0;
            while(_loc3_ < this._clrsa.length)
            {
               _loc4_ = this._clrsa[_loc3_];
               _loc4_.sr += _loc4_.cr;
               _loc4_.cr *= -1;
               _loc4_.sg += _loc4_.cg;
               _loc4_.cg *= -1;
               _loc4_.sb += _loc4_.cb;
               _loc4_.cb *= -1;
               _loc4_.f[_loc4_.p] = _loc4_.sr << 16 | _loc4_.sg << 8 | _loc4_.sb;
               _loc3_ = _loc3_ + 1;
            }
         }
         super.initTweenVals(true,$reservedProps);
      }
      else
      {
         super.initTweenVals($hrp,$reservedProps);
      }
      var _loc5_;
      var _loc7_;
      if(this._roundProps)
      {
         _loc3_ = this.vars.roundProps.length - 1;
         while(_loc3_ > -1)
         {
            _loc7_ = this.vars.roundProps[_loc3_];
            _loc5_ = this.tweens.length - 1;
            while(_loc5_ > -1)
            {
               if(this.tweens[_loc5_][1] == _loc7_ && this.tweens[_loc5_][0] == this.target)
               {
                  this.tweens[_loc5_][5] = true;
                  break;
               }
               _loc5_ = _loc5_ - 1;
            }
            _loc3_ = _loc3_ - 1;
         }
      }
   }
   function addFilter($name, $fv, $filterType, $props, $defaultFilter)
   {
      var _loc5_ = {type:$filterType,name:$name};
      var _loc8_ = this.target.filters;
      var _loc3_;
      var _loc2_;
      var _loc9_;
      var _loc4_;
      var _loc7_;
      _loc3_ = 0;
      while(_loc3_ < _loc8_.length)
      {
         if(_loc8_[_loc3_] instanceof $filterType)
         {
            _loc5_.filter = _loc8_[_loc3_];
            break;
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc5_.filter == undefined)
      {
         _loc5_.filter = $defaultFilter;
         _loc8_[_loc8_.length] = _loc5_.filter;
         this.target.filters = _loc8_;
      }
      _loc3_ = 0;
      while(_loc3_ < $props.length)
      {
         _loc2_ = $props[_loc3_];
         if($fv[_loc2_] != undefined)
         {
            if(_loc2_ == "color" || _loc2_ == "highlightColor" || _loc2_ == "shadowColor")
            {
               _loc4_ = this.HEXtoRGB(_loc5_.filter[_loc2_]);
               _loc7_ = this.HEXtoRGB($fv[_loc2_]);
               this._clrsa[this._clrsa.length] = {f:_loc5_.filter,p:_loc2_,sr:_loc4_.rb,cr:_loc7_.rb - _loc4_.rb,sg:_loc4_.gb,cg:_loc7_.gb - _loc4_.gb,sb:_loc4_.bb,cb:_loc7_.bb - _loc4_.bb};
            }
            else if(_loc2_ == "quality" || _loc2_ == "inner" || _loc2_ == "knockout" || _loc2_ == "hideObject")
            {
               _loc5_.filter[_loc2_] = $fv[_loc2_];
            }
            else
            {
               if(typeof $fv[_loc2_] == "number")
               {
                  _loc9_ = $fv[_loc2_] - _loc5_.filter[_loc2_];
               }
               else
               {
                  _loc9_ = Number($fv[_loc2_]);
               }
               this.tweens[this.tweens.length] = [_loc5_.filter,_loc2_,_loc5_.filter[_loc2_],_loc9_,$name];
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      this._filters[this._filters.length] = _loc5_;
      this._hf = true;
      return _loc5_;
   }
   function render($t)
   {
      var _loc10_ = ($t - this.startTime) / 1000 * this.combinedTimeScale;
      var _loc5_;
      var _loc2_;
      var _loc3_;
      if(_loc10_ >= this.duration)
      {
         _loc10_ = this.duration;
         _loc5_ = !(this.ease == this.vars.ease || this.duration == 0.001) ? 0 : 1;
      }
      else
      {
         _loc5_ = this.ease(_loc10_,0,1,this.duration);
      }
      if(!this._roundProps)
      {
         _loc3_ = this.tweens.length - 1;
         while(_loc3_ > -1)
         {
            _loc2_ = this.tweens[_loc3_];
            _loc2_[0][_loc2_[1]] = _loc2_[2] + _loc5_ * _loc2_[3];
            _loc3_ = _loc3_ - 1;
         }
      }
      else
      {
         _loc3_ = this.tweens.length - 1;
         while(_loc3_ > -1)
         {
            _loc2_ = this.tweens[_loc3_];
            if(_loc2_[5])
            {
               _loc2_[0][_loc2_[1]] = Math.round(_loc2_[2] + _loc5_ * _loc2_[3]);
            }
            else
            {
               _loc2_[0][_loc2_[1]] = _loc2_[2] + _loc5_ * _loc2_[3];
            }
            _loc3_ = _loc3_ - 1;
         }
      }
      var _loc4_;
      var _loc8_;
      var _loc9_;
      var _loc7_;
      var _loc6_;
      if(this._hf)
      {
         _loc3_ = this._clrsa.length - 1;
         while(_loc3_ > -1)
         {
            _loc2_ = this._clrsa[_loc3_];
            _loc8_ = _loc2_.sr + _loc5_ * _loc2_.cr;
            _loc9_ = _loc2_.sg + _loc5_ * _loc2_.cg;
            _loc7_ = _loc2_.sb + _loc5_ * _loc2_.cb;
            _loc2_.f[_loc2_.p] = _loc8_ << 16 | _loc9_ << 8 | _loc7_;
            _loc3_ = _loc3_ - 1;
         }
         if(this._cmf)
         {
            this._cmf.matrix = this._matrix;
         }
         _loc6_ = this.target.filters;
         _loc3_ = 0;
         while(_loc3_ < this._filters.length)
         {
            _loc4_ = _loc6_.length - 1;
            while(_loc4_ > -1)
            {
               if(_loc6_[_loc4_] instanceof this._filters[_loc3_].type)
               {
                  _loc6_.splice(_loc4_,1,this._filters[_loc3_].filter);
                  break;
               }
               _loc4_ = _loc4_ - 1;
            }
            _loc3_ = _loc3_ + 1;
         }
         this.target.filters = _loc6_;
      }
      if(this._hst)
      {
         _loc3_ = this._subTweens.length - 1;
         while(_loc3_ > -1)
         {
            this._subTweens[_loc3_].proxy(this._subTweens[_loc3_],_loc10_);
            _loc3_ = _loc3_ - 1;
         }
      }
      if(this._hasUpdate)
      {
         this.vars.onUpdate.apply(this.vars.onUpdateScope,this.vars.onUpdateParams);
      }
      if(_loc10_ == this.duration)
      {
         this.complete(true);
      }
   }
   function killVars($vars)
   {
      if(gs.TweenLite.overwriteManager.enabled)
      {
         gs.TweenLite.overwriteManager.killVars($vars,this.vars,this.tweens,this._subTweens,this._filters || []);
      }
   }
   static function setGlobalTimeScale($scale)
   {
      if($scale < 0.00001)
      {
         $scale = 0.00001;
      }
      var _loc3_ = gs.TweenLite.masterList;
      var _loc4_;
      var _loc1_;
      var _loc2_;
      _globalTimeScale = $scale;
      for(_loc4_ in _loc3_)
      {
         _loc2_ = _loc3_[_loc4_].tweens;
         _loc1_ = _loc2_.length - 1;
         while(_loc1_ > -1)
         {
            if(_loc2_[_loc1_] instanceof gs.TweenFilterLite)
            {
               _loc2_[_loc1_].timeScale *= 1;
            }
            _loc1_ = _loc1_ - 1;
         }
      }
   }
   function HEXtoRGB($n)
   {
      return {rb:$n >> 16,gb:$n >> 8 & 0xFF,bb:$n & 0xFF};
   }
   static function colorize($m, $color, $amount)
   {
      if($color == undefined || isNaN($color))
      {
         return $m;
      }
      if($amount == undefined)
      {
         $amount = 1;
      }
      var _loc3_ = ($color >> 16 & 0xFF) / 255;
      var _loc5_ = ($color >> 8 & 0xFF) / 255;
      var _loc2_ = ($color & 0xFF) / 255;
      var _loc4_ = 1 - $amount;
      var _loc7_ = [_loc4_ + $amount * _loc3_ * _lumR,$amount * _loc3_ * _lumG,$amount * _loc3_ * _lumB,0,0,$amount * _loc5_ * _lumR,_loc4_ + $amount * _loc5_ * _lumG,$amount * _loc5_ * _lumB,0,0,$amount * _loc2_ * _lumR,$amount * _loc2_ * _lumG,_loc4_ + $amount * _loc2_ * _lumB,0,0,0,0,0,1,0];
      return applyMatrix(_loc7_,$m);
   }
   static function setThreshold($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      var _loc2_ = [_lumR * 256,_lumG * 256,_lumB * 256,0,-256 * $n,_lumR * 256,_lumG * 256,_lumB * 256,0,-256 * $n,_lumR * 256,_lumG * 256,_lumB * 256,0,-256 * $n,0,0,0,1,0];
      return applyMatrix(_loc2_,$m);
   }
   static function setHue($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      $n *= 0.017453292519943295;
      var _loc1_ = Math.cos($n);
      var _loc2_ = Math.sin($n);
      var _loc4_ = [_lumR + _loc1_ * (1 - _lumR) + _loc2_ * (- _lumR),_lumG + _loc1_ * (- _lumG) + _loc2_ * (- _lumG),_lumB + _loc1_ * (- _lumB) + _loc2_ * (1 - _lumB),0,0,_lumR + _loc1_ * (- _lumR) + _loc2_ * 0.143,_lumG + _loc1_ * (1 - _lumG) + _loc2_ * 0.14,_lumB + _loc1_ * (- _lumB) + _loc2_ * -0.283,0,0,_lumR + _loc1_ * (- _lumR) + _loc2_ * (- (1 - _lumR)),_lumG + _loc1_ * (- _lumG) + _loc2_ * _lumG,_lumB + _loc1_ * (1 - _lumB) + _loc2_ * _lumB,0,0,0,0,0,1,0,0,0,0,0,1];
      return applyMatrix(_loc4_,$m);
   }
   static function setBrightness($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      $n = $n * 100 - 100;
      return applyMatrix([1,0,0,0,$n,0,1,0,0,$n,0,0,1,0,$n,0,0,0,1,0,0,0,0,0,1],$m);
   }
   static function setSaturation($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      var _loc4_ = 1 - $n;
      var _loc3_ = _loc4_ * _lumR;
      var _loc5_ = _loc4_ * _lumG;
      var _loc2_ = _loc4_ * _lumB;
      var _loc6_ = [_loc3_ + $n,_loc5_,_loc2_,0,0,_loc3_,_loc5_ + $n,_loc2_,0,0,_loc3_,_loc5_,_loc2_ + $n,0,0,0,0,0,1,0];
      return applyMatrix(_loc6_,$m);
   }
   static function setContrast($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      $n += 0.01;
      var _loc2_ = [$n,0,0,0,128 * (1 - $n),0,$n,0,0,128 * (1 - $n),0,0,$n,0,128 * (1 - $n),0,0,0,1,0];
      return applyMatrix(_loc2_,$m);
   }
   static function applyMatrix($m, $m2)
   {
      if($m == undefined || !($m instanceof Array) || $m2 == undefined || !($m2 instanceof Array))
      {
         return $m2;
      }
      var _loc7_ = [];
      var _loc2_ = 0;
      var _loc5_ = 0;
      var _loc6_;
      var _loc1_;
      _loc6_ = 0;
      while(_loc6_ < 4)
      {
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            if(_loc1_ == 4)
            {
               _loc5_ = $m[_loc2_ + 4];
            }
            else
            {
               _loc5_ = 0;
            }
            _loc7_[_loc2_ + _loc1_] = $m[_loc2_] * $m2[_loc1_] + $m[_loc2_ + 1] * $m2[_loc1_ + 5] + $m[_loc2_ + 2] * $m2[_loc1_ + 10] + $m[_loc2_ + 3] * $m2[_loc1_ + 15] + _loc5_;
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ += 5;
         _loc6_ = _loc6_ + 1;
      }
      return _loc7_;
   }
   function get timeScale()
   {
      return this._timeScale;
   }
   function set timeScale($n)
   {
      var _loc0_;
      if($n < 0.00001)
      {
         $n = this._timeScale = 0.00001;
      }
      else
      {
         this._timeScale = $n;
         $n *= _globalTimeScale;
      }
      this.initTime = gs.TweenLite.currentTime - (gs.TweenLite.currentTime - this.initTime - this.delay * (1000 / this.combinedTimeScale)) * this.combinedTimeScale * (1 / $n) - this.delay * (1000 / $n);
      if(this.startTime != 999999999999999)
      {
         this.startTime = this.initTime + this.delay * (1000 / $n);
      }
      this.combinedTimeScale = $n;
   }
   function set enabled($b)
   {
      super.enabled = $b;
      if($b)
      {
         this.combinedTimeScale = this._timeScale * _globalTimeScale;
      }
   }
   static function set globalTimeScale($n)
   {
      setGlobalTimeScale($n);
   }
   static function get globalTimeScale()
   {
      return _globalTimeScale;
   }
}
