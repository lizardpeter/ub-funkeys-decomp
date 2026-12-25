class firstR
{
   var fR = false;
   static var _cInstance = null;
   function firstR()
   {
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = new firstR();
      }
      return _cInstance;
   }
}
