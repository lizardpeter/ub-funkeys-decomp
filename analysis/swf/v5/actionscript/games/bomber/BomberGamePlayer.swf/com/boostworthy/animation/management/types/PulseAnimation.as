package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.utils.getTimer;
   
   public class PulseAnimation extends Animation
   {
      
      protected var m_nMax:Number;
      
      protected var m_nMedian:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nStartTime:Number;
      
      protected var m_nValue:Number;
      
      protected var m_nMin:Number;
      
      public function PulseAnimation(param1:Object, param2:String, param3:Number, param4:Number, param5:Number, param6:uint)
      {
         super(param1,param2,param6);
         m_nMin = param3;
         m_nMax = param4;
         m_nDuration = param5;
         m_nValue = (m_nMax - m_nMin) / 2;
         m_nMedian = m_nMin + m_nValue;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         m_objTarget[m_strProperty] = m_nMedian + Math.cos(_loc1_ / m_nDuration * (Math.PI * 2)) * m_nValue;
         return true;
      }
   }
}

