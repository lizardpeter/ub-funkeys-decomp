package com.boostworthy.geom
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class ColorMatrix extends EventDispatcher
   {
      
      protected var m_nHue:Number;
      
      protected const IDENTITY:Array = [1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,1,0];
      
      protected var m_nBrightness:Number;
      
      protected var m_nSaturation:Number;
      
      protected const LUMINANCE_B:Number = 0.072169;
      
      protected const LUMINANCE_G:Number = 0.71516;
      
      protected var m_nAlpha:Number;
      
      protected const LUMINANCE_R:Number = 0.212671;
      
      protected var m_aMatrix:Array;
      
      protected var m_nContrast:Number;
      
      public function ColorMatrix(param1:Array = null)
      {
         super();
         init(param1 == null ? IDENTITY.concat() : param1.concat());
      }
      
      protected function setDefaultValues() : void
      {
         m_nAlpha = 100;
         m_nBrightness = 0;
         m_nContrast = 0;
         m_nHue = 0;
         m_nSaturation = 0;
      }
      
      public function get contrast() : Number
      {
         return m_nContrast;
      }
      
      protected function multiply(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Array = new Array();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < 4)
         {
            _loc5_ = 0;
            while(_loc5_ < 5)
            {
               _loc2_[_loc3_ + _loc5_] = param1[_loc3_] * m_aMatrix[_loc5_] + param1[_loc3_ + 1] * m_aMatrix[_loc5_ + 5] + param1[_loc3_ + 2] * m_aMatrix[_loc5_ + 10] + param1[_loc3_ + 3] * m_aMatrix[_loc5_ + 15] + (_loc5_ == 4 ? param1[_loc3_ + 4] : 0);
               _loc5_++;
            }
            _loc3_ += 5;
            _loc4_++;
         }
         m_aMatrix = _loc2_.concat();
         dispatchEvent(new Event(Event.CHANGE));
      }
      
      public function reset() : void
      {
         init(IDENTITY.concat());
      }
      
      protected function init(param1:Array) : void
      {
         m_aMatrix = param1;
         setDefaultValues();
      }
      
      public function get brightness() : Number
      {
         return m_nBrightness;
      }
      
      public function get saturation() : Number
      {
         return m_nSaturation;
      }
      
      public function set contrast(param1:Number) : void
      {
         var _loc2_:Number = m_nContrast / 100 + 1;
         m_nContrast = param1;
         param1 = param1 / 100 + 1;
         param1 /= _loc2_;
         var _loc3_:Array = [param1,0,0,0,128 * (1 - param1),0,param1,0,0,128 * (1 - param1),0,0,param1,0,128 * (1 - param1),0,0,0,1,0];
         multiply(_loc3_);
      }
      
      public function set alpha(param1:Number) : void
      {
         var _loc2_:Number = m_nAlpha / 100;
         m_nAlpha = param1;
         param1 /= 100;
         param1 /= _loc2_;
         var _loc3_:Array = [1,0,0,0,0,0,1,0,0,0,0,0,1,0,0,0,0,0,param1,0];
         multiply(_loc3_);
      }
      
      public function clone() : ColorMatrix
      {
         return new ColorMatrix(valueOf());
      }
      
      public function get alpha() : Number
      {
         return m_nAlpha;
      }
      
      public function set saturation(param1:Number) : void
      {
         var _loc2_:Number = (m_nSaturation + 100) / 100;
         m_nSaturation = Math.min(100,Math.max(-99.99,param1));
         param1 = (m_nSaturation + 100) / 100;
         param1 /= _loc2_;
         var _loc3_:Number = (1 - param1) * LUMINANCE_R;
         var _loc4_:Number = (1 - param1) * LUMINANCE_G;
         var _loc5_:Number = (1 - param1) * LUMINANCE_B;
         var _loc6_:Array = [_loc3_ + param1,_loc4_,_loc5_,0,0,_loc3_,_loc4_ + param1,_loc5_,0,0,_loc3_,_loc4_,_loc5_ + param1,0,0,0,0,0,1,0];
         multiply(_loc6_);
      }
      
      public function valueOf() : Array
      {
         return m_aMatrix.concat();
      }
      
      public function set brightness(param1:Number) : void
      {
         var _loc2_:Number = m_nBrightness * (255 / 100);
         m_nBrightness = param1;
         param1 *= 255 / 100;
         param1 -= _loc2_;
         var _loc3_:Array = [1,0,0,0,param1,0,1,0,0,param1,0,0,1,0,param1,0,0,0,1,0];
         multiply(_loc3_);
      }
      
      public function set hue(param1:Number) : void
      {
         var _loc2_:Number = m_nHue * (Math.PI / 180);
         m_nHue = param1;
         param1 *= Math.PI / 180;
         param1 -= _loc2_;
         var _loc3_:Number = Math.cos(param1);
         var _loc4_:Number = Math.sin(param1);
         var _loc5_:Array = [LUMINANCE_R + _loc3_ * (1 - LUMINANCE_R) + _loc4_ * -LUMINANCE_R,LUMINANCE_G + _loc3_ * -LUMINANCE_G + _loc4_ * -LUMINANCE_G,LUMINANCE_B + _loc3_ * -LUMINANCE_B + _loc4_ * (1 - LUMINANCE_B),0,0,LUMINANCE_R + _loc3_ * -LUMINANCE_R + _loc4_ * 0.143,LUMINANCE_G + _loc3_ * (1 - LUMINANCE_G) + _loc4_ * 0.14,LUMINANCE_B + _loc3_ * -LUMINANCE_B + _loc4_ * -0.283,0,0,LUMINANCE_R + _loc3_ * -LUMINANCE_R + _loc4_ * -(1 - LUMINANCE_R),LUMINANCE_G + _loc3_ * -LUMINANCE_G + _loc4_ * LUMINANCE_G,LUMINANCE_B + _loc3_ * (1 - LUMINANCE_B) + _loc4_ * LUMINANCE_B,0,0,0,0,0,1,0];
         multiply(_loc5_);
      }
      
      public function get hue() : Number
      {
         return m_nHue;
      }
   }
}

