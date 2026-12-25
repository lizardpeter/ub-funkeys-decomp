class gs.plugins.TweenPlugin
{
   static var VERSION = 1.04;
   static var API = 1;
   function TweenPlugin()
   {
      this._tweens = [];
      this._changeFactor = 0;
   }
   function onInitTween($target, $value, $tween)
   {
      this.addTween($target, this.propName, $target[this.propName], $value, this.propName);
      return true;
   }
   function addTween($object, $propName, $start, $end, $overwriteProp)
   {
      if($end != undefined)
      {
         _loc3_ = typeof $end == "number" ? $end - $start : Number($end);
         if(_loc3_ != 0)
         {
            this._tweens[this._tweens.length] = new gs.utils.tween.TweenInfo($object, $propName, $start, _loc3_, $overwriteProp || $propName);
         }
      }
   }
   function updateTweens($changeFactor)
   {
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      if(this.round)
      {
         for(_loc3_ = this._tweens.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc2_ = this._tweens[_loc3_];
            _loc2_.target[_loc2_.property] = Math.round(_loc2_.start + _loc2_.change * $changeFactor);
         }
      }
      else
      {
         for(_loc3_ = this._tweens.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc2_ = this._tweens[_loc3_];
            _loc2_.target[_loc2_.property] = _loc2_.start + _loc2_.change * $changeFactor;
         }
      }
   }
   function set changeFactor($n)
   {
      this.updateTweens($n);
      this._changeFactor = $n;
   }
   function get changeFactor()
   {
      return this._changeFactor;
   }
   function killProps($lookup)
   {
      var _loc2_ = undefined;
      for(_loc2_ = this.overwriteProps.length - 1; _loc2_ > -1; _loc2_--)
      {
         if($lookup[this.overwriteProps[_loc2_]] != undefined)
         {
            this.overwriteProps.splice(_loc2_, 1);
         }
      }
      for(_loc2_ = this._tweens.length - 1; _loc2_ > -1; _loc2_--)
      {
         if($lookup[this._tweens[_loc2_].name] != undefined)
         {
            this._tweens.splice(_loc2_, 1);
         }
      }
   }
   static function activate($plugins)
   {
      var _loc1_ = undefined;
      var _loc3_ = undefined;
      for(_loc1_ = $plugins.length - 1; _loc1_ > -1; _loc1_--)
      {
         _loc3_ = new $plugins[_loc1_]();
         gs.TweenLite.plugins[_loc3_.propName] = $plugins[_loc1_];
      }
      return true;
   }
}
