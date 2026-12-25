package com.arkadium.worms.common
{
   public dynamic class FlashVars
   {
      
      public static var _cInstance:FlashVars;
      
      private var _smcStage:*;
      
      public function FlashVars()
      {
         super();
      }
      
      public static function getInstance() : FlashVars
      {
         if(_cInstance == null)
         {
            _cInstance = new FlashVars();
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
      
      public function overWriteUndefinedVar(param1:String, param2:*) : *
      {
         if(getData(param1) == null)
         {
            setData(param1,param2);
         }
      }
      
      public function getData(param1:String) : String
      {
         if(_smcStage.loaderInfo.parameters[param1] != null)
         {
            _smcStage[param1] = _smcStage.loaderInfo.parameters[param1];
         }
         return _smcStage[param1];
      }
      
      public function setData(param1:String, param2:*) : *
      {
         _smcStage[param1] = param2;
      }
      
      public function initFlashVars(param1:*) : *
      {
         _smcStage = param1.root;
         generateStandardVars();
      }
      
      private function generateStandardVars() : *
      {
         var _loc1_:* = new Array();
         var _loc2_:* = "";
         _loc1_ = _smcStage.loaderInfo.url.split("/");
         var _loc3_:* = 0;
         while(_loc3_ < _loc1_.length - 1)
         {
            _loc2_ += _loc1_[_loc3_] + "/";
            _loc3_++;
         }
         overWriteUndefinedVar("baseURL",_loc2_);
      }
   }
}

