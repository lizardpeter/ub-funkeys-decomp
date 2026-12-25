package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.utils.getTimer;
   
   public class FunctionsAnimation extends Animation
   {
      
      protected var m_nTargetValue:Number;
      
      protected var m_nChangeValue:Number;
      
      protected var m_nStartValue:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nStartTime:Number;
      
      protected var m_fncSet:Function;
      
      protected var m_fncTransition:Function;
      
      public function FunctionsAnimation(param1:Object, param2:String, param3:String, param4:Number, param5:Number, param6:String, param7:uint)
      {
         super(param1,param2 + "(), " + param3 + "()",param7);
         m_nTargetValue = param4;
         m_nDuration = param5;
         m_fncTransition = Transitions[param6];
         m_nStartValue = m_objTarget[param2]();
         m_nChangeValue = m_nTargetValue - m_nStartValue;
         m_fncSet = m_objTarget[param3];
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            m_fncSet(m_fncTransition(_loc1_,m_nStartValue,m_nChangeValue,m_nDuration));
            return true;
         }
         m_fncSet(m_nTargetValue);
         return false;
      }
   }
}

