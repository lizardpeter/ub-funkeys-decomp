package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.display.DisplayObject;
   import flash.utils.getTimer;
   
   public class RotationAnimation extends Animation
   {
      
      public static const PROPERTY:String = "rotation";
      
      protected var m_nTargetValue:Number;
      
      protected var m_nChangeValue:Number;
      
      protected var m_nStartValue:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nStartTime:Number;
      
      protected var m_uNumRepeats:uint;
      
      protected var m_uRepeatCount:uint;
      
      protected var m_fncTransition:Function;
      
      public function RotationAnimation(param1:DisplayObject, param2:Number, param3:Number, param4:uint, param5:String, param6:uint)
      {
         super(param1,PROPERTY,param6);
         m_nTargetValue = param2;
         m_nDuration = param3;
         m_uNumRepeats = param4;
         m_uRepeatCount = 0;
         m_fncTransition = Transitions[param5];
         m_nStartValue = m_objTarget.rotation;
         m_nChangeValue = m_uNumRepeats == 1 ? m_nTargetValue - m_nStartValue : m_nTargetValue;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            m_objTarget.rotation = m_fncTransition(_loc1_,m_nStartValue,m_nChangeValue,m_nDuration);
         }
         else
         {
            if(m_uNumRepeats != 0 && ++m_uRepeatCount == m_uNumRepeats)
            {
               m_objTarget.rotation = m_nTargetValue;
               return false;
            }
            m_nStartValue = m_objTarget.rotation;
            m_nStartTime = getTimer();
         }
         return true;
      }
   }
}

