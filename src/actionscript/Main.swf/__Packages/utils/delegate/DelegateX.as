class utils.delegate.DelegateX
{
   function DelegateX()
   {
   }
   static function create(obj, func, params)
   {
      var _loc2_ = function()
      {
         arguments.push(arguments.callee.args);
         return func.apply(arguments.callee.target, arguments);
      };
      _loc2_.args = params;
      _loc2_.target = obj;
      _loc2_.func = func;
      return _loc2_;
   }
}
