package
{
   public class CMessageMngAS3
   {
      
      private var messageArr:Array;
      
      private var mainAS3:MainAS3;
      
      private var objArr:Array;
      
      public function CMessageMngAS3(param1:MainAS3)
      {
         super();
         this.mainAS3 = param1;
         this.init();
      }
      
      public function getMessageById(param1:String, param2:* = null, ... rest) : void
      {
         var _loc5_:String = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         if(this.messageArr[param1])
         {
            _loc5_ = this.messageArr[param1];
            if(rest == null)
            {
               param2.text = _loc5_;
               return;
            }
            _loc6_ = Number(rest.length);
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc8_ = "%" + (_loc7_ + 1);
               _loc9_ = _loc5_.indexOf(_loc8_);
               if(_loc9_ >= 0)
               {
                  _loc5_ = _loc5_.substr(0,_loc9_) + rest[_loc7_] + _loc5_.substr(_loc9_ + _loc8_.length);
               }
               _loc7_++;
            }
            param2.text = _loc5_;
            return;
         }
         var _loc4_:int = -1;
         if(param2)
         {
            this.objArr.push(param2);
            _loc4_ = this.objArr.length - 1;
         }
         this.mainAS3.Comm.getMessage(_loc4_,param1);
      }
      
      public function setMessage(param1:XML) : void
      {
         var _loc2_:Number = Number(param1.@cnt);
         var _loc3_:String = param1.@mess;
         var _loc4_:String = param1.@messid;
         this.messageArr[_loc4_] = _loc3_.toUpperCase();
         if(_loc2_ == -1)
         {
            return;
         }
         this.objArr[_loc2_].text = _loc3_.toUpperCase();
      }
      
      private function init() : void
      {
         this.messageArr = new Array();
         this.objArr = new Array();
      }
   }
}

