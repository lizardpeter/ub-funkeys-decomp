package com.arkadium.worms.common
{
   import flash.net.SharedObject;
   import flash.net.SharedObjectFlushStatus;
   
   public dynamic class SharedObjectManager
   {
      
      public static var _cInstance:SharedObjectManager;
      
      public var _cSharedObject:SharedObject;
      
      public function SharedObjectManager()
      {
         super();
      }
      
      public static function getInstance() : SharedObjectManager
      {
         if(_cInstance == null)
         {
            _cInstance = new SharedObjectManager();
         }
         return _cInstance;
      }
      
      public function deleteInstance() : *
      {
         if(_cInstance)
         {
            _cInstance = null;
         }
      }
      
      public function saveData(param1:String, param2:Object) : *
      {
         var sResponse:String = null;
         var sDataName:String = param1;
         var oDataValue:Object = param2;
         _cSharedObject.data[sDataName] = oDataValue;
         try
         {
            sResponse = _cSharedObject.flush();
            if(sResponse == SharedObjectFlushStatus.PENDING)
            {
            }
            if(sResponse == SharedObjectFlushStatus.FLUSHED)
            {
            }
         }
         catch(e:Error)
         {
            trace("error saving data");
         }
      }
      
      public function loadOrSetDefaultData(param1:*, param2:*) : *
      {
         if(loadData(param1) == undefined)
         {
            saveData(param1,param2);
            return param2;
         }
         return loadData(param1);
      }
      
      public function loadData(param1:String) : *
      {
         return _cSharedObject.data[param1];
      }
      
      public function clearData() : *
      {
         _cSharedObject.clear();
      }
      
      public function onInitialize(param1:String) : *
      {
         _cSharedObject = SharedObject.getLocal(param1);
      }
   }
}

