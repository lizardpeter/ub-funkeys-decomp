class firstR
{
   var fR = false;
   static var _cInstance = null;
   function firstR()
   {
   }
   static function getInstance()
   {
      if(!firstR._cInstance)
      {
         firstR._cInstance = new firstR();
      }
      return firstR._cInstance;
   }
}
