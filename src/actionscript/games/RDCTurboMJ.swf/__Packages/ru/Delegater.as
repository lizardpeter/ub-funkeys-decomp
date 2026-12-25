class ru.Delegater extends Object
{
   function Delegater()
   {
      super();
   }
   static function create(obj, func, arg) /*: 9 6 7 8 */
   {
      var _loc2_ = function()
      {
         var _loc4_ = arguments.callee.target;
         var _loc3_ = arguments.callee.func;
         var _loc2_ = null;
         if(arguments.callee.arg)
         {
            _loc2_ = arguments.callee.arg;
         }
         else
         {
            _loc2_ = arguments;
         }
         return _loc3_.apply(_loc4_, _loc2_);
      };
      _loc2_.target = obj;
      _loc2_.func = func;
      _loc2_.arg = arg;
      return _loc2_;
   }
}
