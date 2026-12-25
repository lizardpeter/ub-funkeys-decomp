class MyDelegate
{
   function MyDelegate()
   {
   }
   static function create(target, func)
   {
      var t = target;
      var f = func;
      var a = arguments.slice(2);
      var _loc2_ = function()
      {
         f.apply(t, a);
      };
      return _loc2_;
   }
}
