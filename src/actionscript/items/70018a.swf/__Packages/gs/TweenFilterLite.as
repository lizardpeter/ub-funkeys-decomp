class gs.TweenFilterLite extends gs.TweenLite
{
   static var version = 9.27;
   static var delayedCall = gs.TweenLite.delayedCall;
   static var killTweensOf = gs.TweenLite.killTweensOf;
   static var killDelayedCallsTo = gs.TweenLite.killTweensOf;
   static var _globalTimeScale = 1;
   static var _idMatrix = [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0];
   static var _lumR = 0.212671;
   static var _lumG = 0.71516;
   static var _lumB = 0.072169;
   var _hf = false;
   function TweenFilterLite($target, $duration, $vars) /*: 6 5 3 4 */
   {
      super($target, $duration, $vars);
      if(this.combinedTimeScale != 1 && this.target instanceof gs.TweenFilterLite)
      {
         this._timeScale = 1;
         this.combinedTimeScale = gs.TweenFilterLite._globalTimeScale;
      }
      else
      {
         this._timeScale = this.combinedTimeScale;
         this.combinedTimeScale *= gs.TweenFilterLite._globalTimeScale;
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
   static function to($target, $duration, $vars) /*: 4 3 1 2 */
   {
      return new gs.TweenFilterLite($target, $duration, $vars);
   }
   static function from($target, $duration, $vars) /*: 4 3 2 1 */
   {
      $vars.runBackwards = true;
      return new gs.TweenFilterLite($target, $duration, $vars);
   }
   function initTweenVals($hrp, $reservedProps)
   {
      if($hrp != true && gs.TweenLite.overwriteManager.enabled)
      {
         gs.TweenLite.overwriteManager.manageOverwrites(this, gs.TweenLite.masterList[this.endTargetID].tweens);
      }
      this._clrsa = [];
      this._filters = [];
      this._matrix = gs.TweenFilterLite._idMatrix.slice();
      $reservedProps = $reservedProps || "";
      $reservedProps += " blurFilter glowFilter colorMatrixFilter dropShadowFilter bevelFilter roundProps ";
      this._roundProps = this.vars.roundProps instanceof Array;
      var _loc3_ = undefined;
      var _loc6_ = undefined;
      if(typeof this.target == "movieclip" || this.target instanceof TextField)
      {
         if(this.vars.blurFilter != undefined)
         {
            _loc6_ = this.vars.blurFilter;
            this.addFilter("blurFilter", _loc6_, flash.filters.BlurFilter, ["blurX", "blurY", "quality"], new flash.filters.BlurFilter(0, 0, _loc6_.quality || 2));
         }
         if(this.vars.glowFilter != undefined)
         {
            _loc6_ = this.vars.glowFilter;
            this.addFilter("glowFilter", _loc6_, flash.filters.GlowFilter, ["alpha", "blurX", "blurY", "color", "quality", "strength", "inner", "knockout"], new flash.filters.GlowFilter(16777215, 0, 0, 0, _loc6_.strength || 1, _loc6_.quality || 2, _loc6_.inner, _loc6_.knockout));
         }
         if(this.vars.colorMatrixFilter != undefined)
         {
            _loc6_ = this.vars.colorMatrixFilter;
            _loc9_ = this.addFilter("colorMatrixFilter", _loc6_, flash.filters.ColorMatrixFilter, [], new flash.filters.ColorMatrixFilter(this._matrix));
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
                  this._endMatrix = gs.TweenFilterLite._idMatrix.slice();
               }
               this._endMatrix = gs.TweenFilterLite.setBrightness(this._endMatrix, _loc6_.brightness);
               this._endMatrix = gs.TweenFilterLite.setContrast(this._endMatrix, _loc6_.contrast);
               this._endMatrix = gs.TweenFilterLite.setHue(this._endMatrix, _loc6_.hue);
               this._endMatrix = gs.TweenFilterLite.setSaturation(this._endMatrix, _loc6_.saturation);
               this._endMatrix = gs.TweenFilterLite.setThreshold(this._endMatrix, _loc6_.threshold);
               if(!isNaN(_loc6_.colorize))
               {
                  this._endMatrix = gs.TweenFilterLite.colorize(this._endMatrix, _loc6_.colorize, _loc6_.amount);
               }
               else if(!isNaN(_loc6_.color))
               {
                  this._endMatrix = gs.TweenFilterLite.colorize(this._endMatrix, _loc6_.color, _loc6_.amount);
               }
            }
            for(_loc3_ = 0; _loc3_ < this._endMatrix.length; _loc3_++)
            {
               if(this._matrix[_loc3_] != this._endMatrix[_loc3_] && this._matrix[_loc3_] != undefined)
               {
                  this.tweens[this.tweens.length] = [this._matrix, _loc3_.toString(), this._matrix[_loc3_], this._endMatrix[_loc3_] - this._matrix[_loc3_], "colorMatrixFilter"];
               }
            }
         }
         if(this.vars.dropShadowFilter != undefined)
         {
            _loc6_ = this.vars.dropShadowFilter;
            this.addFilter("dropShadowFilter", _loc6_, flash.filters.DropShadowFilter, ["alpha", "angle", "blurX", "blurY", "color", "distance", "quality", "strength", "inner", "knockout", "hideObject"], new flash.filters.DropShadowFilter(0, 45, 0, 0, 0, 0, 1, _loc6_.quality || 2, _loc6_.inner, _loc6_.knockout, _loc6_.hideObject));
         }
         if(this.vars.bevelFilter != undefined)
         {
            _loc6_ = this.vars.bevelFilter;
            this.addFilter("bevelFilter", _loc6_, flash.filters.BevelFilter, ["angle", "blurX", "blurY", "distance", "highlightAlpha", "highlightColor", "quality", "shadowAlpha", "shadowColor", "strength"], new flash.filters.BevelFilter(0, 0, 16777215, 0.5, 0, 0.5, 2, 2, 0, _loc6_.quality || 2));
         }
         if(this.vars.runBackwards == true)
         {
            _loc4_ = undefined;
            for(_loc3_ = 0; _loc3_ < this._clrsa.length; _loc3_++)
            {
               _loc4_ = this._clrsa[_loc3_];
               _loc4_.sr += _loc4_.cr;
               _loc4_.cr *= -1;
               _loc4_.sg += _loc4_.cg;
               _loc4_.cg *= -1;
               _loc4_.sb += _loc4_.cb;
               _loc4_.cb *= -1;
               _loc4_.f[_loc4_.p] = _loc4_.sr << 16 | _loc4_.sg << 8 | _loc4_.sb;
            }
         }
         super.initTweenVals(true, $reservedProps);
      }
      else
      {
         super.initTweenVals($hrp, $reservedProps);
      }
      if(this._roundProps)
      {
         _loc5_ = undefined;
         _loc7_ = undefined;
         for(_loc3_ = this.vars.roundProps.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc7_ = this.vars.roundProps[_loc3_];
            for(_loc5_ = this.tweens.length - 1; _loc5_ > -1; _loc5_--)
            {
               if(this.tweens[_loc5_][1] == _loc7_ && this.tweens[_loc5_][0] == this.target)
               {
                  this.tweens[_loc5_][5] = true;
                  break;
               }
            }
         }
      }
   }
   function addFilter($name, $fv, $filterType, $props, $defaultFilter) /*: 23 19 6 18 13 22 */
   {
      var _loc5_ = {type: $filterType, name: $name};
      var _loc8_ = this.target.filters;
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      var _loc9_ = undefined;
      var _loc4_ = undefined;
      var _loc7_ = undefined;
      for(_loc3_ = 0; _loc3_ < _loc8_.length; _loc3_++)
      {
         if(_loc8_[_loc3_] instanceof $filterType)
         {
            _loc5_.filter = _loc8_[_loc3_];
            break;
         }
      }
      if(_loc5_.filter == undefined)
      {
         _loc5_.filter = $defaultFilter;
         _loc8_[_loc8_.length] = _loc5_.filter;
         this.target.filters = _loc8_;
      }
      for(_loc3_ = 0; _loc3_ < $props.length; _loc3_++)
      {
         _loc2_ = $props[_loc3_];
         if($fv[_loc2_] != undefined)
         {
            if(_loc2_ == "color" || _loc2_ == "highlightColor" || _loc2_ == "shadowColor")
            {
               _loc4_ = this.HEXtoRGB(_loc5_.filter[_loc2_]);
               _loc7_ = this.HEXtoRGB($fv[_loc2_]);
               this._clrsa[this._clrsa.length] = {f: _loc5_.filter, p: _loc2_, sr: _loc4_.rb, cr: _loc7_.rb - _loc4_.rb, sg: _loc4_.gb, cg: _loc7_.gb - _loc4_.gb, sb: _loc4_.bb, cb: _loc7_.bb - _loc4_.bb};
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
               this.tweens[this.tweens.length] = [_loc5_.filter, _loc2_, _loc5_.filter[_loc2_], _loc9_, $name];
            }
         }
      }
      this._filters[this._filters.length] = _loc5_;
      this._hf = true;
      return _loc5_;
   }
   function render($t)
   {
      var _loc10_ = ($t - this.startTime) / 1000 * this.combinedTimeScale;
      var _loc5_ = undefined;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      if(_loc10_ >= this.duration)
      {
         _loc10_ = this.duration;
         _loc5_ = this.ease == this.vars.ease || this.duration == 0.001 ? 1 : 0;
      }
      else
      {
         _loc5_ = this.ease(_loc10_, 0, 1, this.duration);
      }
      if(!this._roundProps)
      {
         for(_loc3_ = this.tweens.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc2_ = this.tweens[_loc3_];
            _loc2_[0][_loc2_[1]] = _loc2_[2] + _loc5_ * _loc2_[3];
         }
      }
      else
      {
         for(_loc3_ = this.tweens.length - 1; _loc3_ > -1; _loc3_--)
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
         }
      }
      if(this._hf)
      {
         _loc4_ = undefined;
         _loc8_ = undefined;
         _loc9_ = undefined;
         _loc7_ = undefined;
         for(_loc3_ = this._clrsa.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc2_ = this._clrsa[_loc3_];
            _loc8_ = _loc2_.sr + _loc5_ * _loc2_.cr;
            _loc9_ = _loc2_.sg + _loc5_ * _loc2_.cg;
            _loc7_ = _loc2_.sb + _loc5_ * _loc2_.cb;
            _loc2_.f[_loc2_.p] = _loc8_ << 16 | _loc9_ << 8 | _loc7_;
         }
         if(this._cmf)
         {
            this._cmf.matrix = this._matrix;
         }
         _loc6_ = this.target.filters;
         for(_loc3_ = 0; _loc3_ < this._filters.length; _loc3_++)
         {
            for(_loc4_ = _loc6_.length - 1; _loc4_ > -1; _loc4_--)
            {
               if(_loc6_[_loc4_] instanceof this._filters[_loc3_].type)
               {
                  _loc6_.splice(_loc4_, 1, this._filters[_loc3_].filter);
                  break;
               }
            }
         }
         this.target.filters = _loc6_;
      }
      if(this._hst)
      {
         for(_loc3_ = this._subTweens.length - 1; _loc3_ > -1; _loc3_--)
         {
            this._subTweens[_loc3_].proxy(this._subTweens[_loc3_], _loc10_);
         }
      }
      if(this._hasUpdate)
      {
         this.vars.onUpdate.apply(this.vars.onUpdateScope, this.vars.onUpdateParams);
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
         gs.TweenLite.overwriteManager.killVars($vars, this.vars, this.tweens, this._subTweens, this._filters || []);
      }
   }
   static function setGlobalTimeScale($scale)
   {
      if($scale < 1e-05)
      {
         $scale = 1e-05;
      }
      var _loc3_ = gs.TweenLite.masterList;
      var _loc4_ = undefined;
      var _loc1_ = undefined;
      var _loc2_ = undefined;
      gs.TweenFilterLite._globalTimeScale = $scale;
      for(var _loc4_ in _loc3_)
      {
         _loc2_ = _loc3_[_loc4_].tweens;
         for(_loc1_ = _loc2_.length - 1; _loc1_ > -1; _loc1_--)
         {
            if(_loc2_[_loc1_] instanceof gs.TweenFilterLite)
            {
               _loc2_[_loc1_].timeScale *= 1;
            }
         }
      }
   }
   function HEXtoRGB($n) /*: 5 1 */
   {
      return {rb: $n >> 16, gb: $n >> 8 & 255, bb: $n & 255};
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
      var _loc3_ = ($color >> 16 & 255) / 255;
      var _loc5_ = ($color >> 8 & 255) / 255;
      var _loc2_ = ($color & 255) / 255;
      var _loc4_ = 1 - $amount;
      var _loc7_ = [_loc4_ + $amount * _loc3_ * gs.TweenFilterLite._lumR, $amount * _loc3_ * gs.TweenFilterLite._lumG, $amount * _loc3_ * gs.TweenFilterLite._lumB, 0, 0, $amount * _loc5_ * gs.TweenFilterLite._lumR, _loc4_ + $amount * _loc5_ * gs.TweenFilterLite._lumG, $amount * _loc5_ * gs.TweenFilterLite._lumB, 0, 0, $amount * _loc2_ * gs.TweenFilterLite._lumR, $amount * _loc2_ * gs.TweenFilterLite._lumG, _loc4_ + $amount * _loc2_ * gs.TweenFilterLite._lumB, 0, 0, 0, 0, 0, 1, 0];
      return gs.TweenFilterLite.applyMatrix(_loc7_, $m);
   }
   static function setThreshold($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      var _loc2_ = [gs.TweenFilterLite._lumR * 256, gs.TweenFilterLite._lumG * 256, gs.TweenFilterLite._lumB * 256, 0, -256 * $n, gs.TweenFilterLite._lumR * 256, gs.TweenFilterLite._lumG * 256, gs.TweenFilterLite._lumB * 256, 0, -256 * $n, gs.TweenFilterLite._lumR * 256, gs.TweenFilterLite._lumG * 256, gs.TweenFilterLite._lumB * 256, 0, -256 * $n, 0, 0, 0, 1, 0];
      return gs.TweenFilterLite.applyMatrix(_loc2_, $m);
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
      var _loc4_ = [gs.TweenFilterLite._lumR + _loc1_ * (1 - gs.TweenFilterLite._lumR) + _loc2_ * -gs.TweenFilterLite._lumR, gs.TweenFilterLite._lumG + _loc1_ * -gs.TweenFilterLite._lumG + _loc2_ * -gs.TweenFilterLite._lumG, gs.TweenFilterLite._lumB + _loc1_ * -gs.TweenFilterLite._lumB + _loc2_ * (1 - gs.TweenFilterLite._lumB), 0, 0, gs.TweenFilterLite._lumR + _loc1_ * -gs.TweenFilterLite._lumR + _loc2_ * 0.143, gs.TweenFilterLite._lumG + _loc1_ * (1 - gs.TweenFilterLite._lumG) + _loc2_ * 0.14, gs.TweenFilterLite._lumB + _loc1_ * -gs.TweenFilterLite._lumB + _loc2_ * -0.283, 0, 0, gs.TweenFilterLite._lumR + _loc1_ * -gs.TweenFilterLite._lumR + _loc2_ * (0 - (1 - gs.TweenFilterLite._lumR)), gs.TweenFilterLite._lumG + _loc1_ * -gs.TweenFilterLite._lumG + _loc2_ * gs.TweenFilterLite._lumG, gs.TweenFilterLite._lumB + _loc1_ * (1 - gs.TweenFilterLite._lumB) + _loc2_ * gs.TweenFilterLite._lumB, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1];
      return gs.TweenFilterLite.applyMatrix(_loc4_, $m);
   }
   static function setBrightness($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      $n = $n * 100 - 100;
      return gs.TweenFilterLite.applyMatrix([1, 0, 0, 0, $n, 0, 1, 0, 0, $n, 0, 0, 1, 0, $n, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1], $m);
   }
   static function setSaturation($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      var _loc4_ = 1 - $n;
      var _loc3_ = _loc4_ * gs.TweenFilterLite._lumR;
      var _loc5_ = _loc4_ * gs.TweenFilterLite._lumG;
      var _loc2_ = _loc4_ * gs.TweenFilterLite._lumB;
      var _loc6_ = [_loc3_ + $n, _loc5_, _loc2_, 0, 0, _loc3_, _loc5_ + $n, _loc2_, 0, 0, _loc3_, _loc5_, _loc2_ + $n, 0, 0, 0, 0, 0, 1, 0];
      return gs.TweenFilterLite.applyMatrix(_loc6_, $m);
   }
   static function setContrast($m, $n)
   {
      if($n == undefined || isNaN($n))
      {
         return $m;
      }
      $n += 0.01;
      var _loc2_ = [$n, 0, 0, 0, 128 * (1 - $n), 0, $n, 0, 0, 128 * (1 - $n), 0, 0, $n, 0, 128 * (1 - $n), 0, 0, 0, 1, 0];
      return gs.TweenFilterLite.applyMatrix(_loc2_, $m);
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
      var _loc6_ = undefined;
      var _loc1_ = undefined;
      for(_loc6_ = 0; _loc6_ < 4; _loc6_++)
      {
         for(_loc1_ = 0; _loc1_ < 5; _loc1_++)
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
         }
         _loc2_ += 5;
      }
      return _loc7_;
   }
   function get timeScale()
   {
      return this._timeScale;
   }
   function set timeScale($n)
   {
      if($n < 1e-05)
      {
         $n = this._timeScale = 1e-05;
      }
      else
      {
         this._timeScale = $n;
         $n *= gs.TweenFilterLite._globalTimeScale;
      }
      this.initTime = gs.TweenLite.currentTime - (gs.TweenLite.currentTime - this.initTime - this.delay * (1000 / this.combinedTimeScale)) * this.combinedTimeScale * (1 / $n) - this.delay * (1000 / $n);
      if(this.startTime != 999999999999999.0)
      {
         this.startTime = this.initTime + this.delay * (1000 / $n);
      }
      this.combinedTimeScale = $n;
   }
   function set enabled($b)
   {
      super.__set__enabled($b);
      if($b)
      {
         this.combinedTimeScale = this._timeScale * gs.TweenFilterLite._globalTimeScale;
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
}
