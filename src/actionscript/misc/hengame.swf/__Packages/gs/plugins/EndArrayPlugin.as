class gs.plugins.EndArrayPlugin extends gs.plugins.TweenPlugin
{
   static var VERSION = 1.02;
   static var API = 1;
   function EndArrayPlugin()
   {
      super();
      this.propName = "endArray";
      this.overwriteProps = ["endArray"];
      this._info = [];
   }
   function onInitTween($target, $value, $tween) /*: 6 5 4 0 */
   {
      if(!($target instanceof Array) || !($value instanceof Array))
      {
         return false;
      }
      var _loc3_ = $target;
      var _loc2_ = $value;
      this.init(_loc3_, _loc2_);
      return true;
   }
   function init($start, $end) /*: 5 4 3 */
   {
      this._a = $start;
      for(var _loc2_ = $end.length - 1; _loc2_ > -1; _loc2_--)
      {
         if($start[_loc2_] != $end[_loc2_] && $start[_loc2_] != undefined)
         {
            this._info[this._info.length] = new gs.utils.tween.ArrayTweenInfo(_loc2_, this._a[_loc2_], $end[_loc2_] - this._a[_loc2_]);
         }
      }
   }
   function set changeFactor($n)
   {
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      if(this.round)
      {
         for(_loc3_ = this._info.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc2_ = this._info[_loc3_];
            this._a[_loc2_.index] = Math.round(_loc2_.start + _loc2_.change * $n);
         }
      }
      else
      {
         for(_loc3_ = this._info.length - 1; _loc3_ > -1; _loc3_--)
         {
            _loc2_ = this._info[_loc3_];
            this._a[_loc2_.index] = _loc2_.start + _loc2_.change * $n;
         }
      }
   }
}
