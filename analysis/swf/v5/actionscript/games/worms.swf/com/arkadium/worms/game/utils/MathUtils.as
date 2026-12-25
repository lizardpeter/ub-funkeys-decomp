package com.arkadium.worms.game.utils
{
   import flash.display.BitmapData;
   
   public class MathUtils
   {
      
      protected static var _instance:MathUtils;
      
      protected var _bSeedInvalid:Boolean = true;
      
      protected var _bdRandomize:BitmapData;
      
      protected var _iPosition:int = 0;
      
      protected var _iSeed:int = 0;
      
      public function MathUtils(param1:int = 0)
      {
         super();
         _bdRandomize = new BitmapData(1000,200);
         _iSeed = param1;
      }
      
      public static function random() : Number
      {
         return instance.random();
      }
      
      public static function range(param1:Number, param2:Number) : Number
      {
         return param1 + Math.random() * (param2 - param1);
      }
      
      public static function get position() : uint
      {
         return instance.position;
      }
      
      public static function bit(param1:Number = 0.5) : int
      {
         return instance.bit(param1);
      }
      
      public static function boolean(param1:Number = 0.5) : Boolean
      {
         return instance.boolean(param1);
      }
      
      public static function get seed() : uint
      {
         return instance.seed;
      }
      
      public static function set position(param1:uint) : void
      {
         instance.position = param1;
      }
      
      public static function get instance() : MathUtils
      {
         if(_instance == null)
         {
            _instance = new MathUtils();
         }
         return _instance;
      }
      
      public static function reset() : void
      {
         instance.reset();
      }
      
      public static function set seed(param1:uint) : void
      {
         instance.seed = param1;
      }
      
      public static function float(param1:Number, param2:Number) : Number
      {
         return instance.float(param1,param2);
      }
      
      public static function sign(param1:Number = 0.5) : int
      {
         return instance.sign(param1);
      }
      
      public static function integer(param1:Number, param2:Number) : int
      {
         return instance.integer(param1,param2);
      }
      
      public function set seed(param1:int) : void
      {
         if(param1 != _iSeed)
         {
            _bSeedInvalid = true;
            _iPosition = 0;
         }
         _iSeed = param1;
      }
      
      public function boolean(param1:Number = 0.5) : Boolean
      {
         return random() < param1;
      }
      
      public function get position() : int
      {
         return _iPosition;
      }
      
      public function random() : Number
      {
         if(_bSeedInvalid)
         {
            _bdRandomize.noise(_iSeed,0,255,1 | 2 | 4 | 8);
            _bSeedInvalid = false;
         }
         _iPosition = (_iPosition + 1) % 200000;
         return (_bdRandomize.getPixel32(_iPosition % 1000,_iPosition / 1000 >> 0) * 0.999999999999998 + 1e-15) / 4294967295;
      }
      
      public function reset() : void
      {
         _iPosition = 0;
      }
      
      public function get seed() : int
      {
         return _iSeed;
      }
      
      public function set position(param1:int) : void
      {
         _iPosition = param1;
      }
      
      public function bit(param1:Number = 0.5) : int
      {
         return random() < param1 ? 1 : 0;
      }
      
      public function float(param1:Number, param2:Number = NaN) : Number
      {
         if(isNaN(param2))
         {
            param2 = param1;
            param1 = 0;
         }
         return random() * (param2 - param1) + param1;
      }
      
      public function sign(param1:Number = 0.5) : int
      {
         return random() < param1 ? 1 : -1;
      }
      
      public function integer(param1:Number, param2:Number = NaN) : int
      {
         if(isNaN(param2))
         {
            param2 = param1;
            param1 = 0;
         }
         return Math.floor(float(param1,param2));
      }
   }
}

