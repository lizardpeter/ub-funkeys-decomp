package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.utils.getTimer;
   
   public class PropertyAnimation extends Animation
   {
      
      protected var m_nTargetValue:Number;
      
      protected var m_nChangeValue:Number;
      
      protected var m_nStartValue:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nStartTime:Number;
      
      protected var m_fncTransition:Function;
      
      public function PropertyAnimation(param1:Object, param2:String, param3:Number, param4:Number, param5:String, param6:uint)
      {
         super(param1,param2,param6);
         m_nTargetValue = param3;
         m_nDuration = param4;
         m_fncTransition = Transitions[param5];
         m_nStartValue = m_objTarget[m_strProperty];
         m_nChangeValue = m_nTargetValue - m_nStartValue;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            m_objTarget[m_strProperty] = m_fncTransition(_loc1_,m_nStartValue,m_nChangeValue,m_nDuration);
            return true;
         }
         m_objTarget[m_strProperty] = m_nTargetValue;
         return false;
      }
   }
}

