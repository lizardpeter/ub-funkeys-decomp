package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import com.boostworthy.core.IColorable;
   import flash.utils.getTimer;
   
   public class SaturationAnimation extends Animation
   {
      
      public static const PROPERTY:String = "colorMatrix.saturation";
      
      protected var m_nTargetValue:Number;
      
      protected var m_nChangeValue:Number;
      
      protected var m_nStartValue:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nStartTime:Number;
      
      protected var m_fncTransition:Function;
      
      public function SaturationAnimation(param1:IColorable, param2:Number, param3:Number, param4:String, param5:uint)
      {
         super(param1,PROPERTY,param5);
         m_nTargetValue = param2;
         m_nDuration = param3;
         m_fncTransition = Transitions[param4];
         m_nStartValue = param1.colorMatrix.saturation;
         m_nChangeValue = m_nTargetValue - m_nStartValue;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            m_objTarget.colorMatrix.saturation = m_fncTransition(_loc1_,m_nStartValue,m_nChangeValue,m_nDuration);
            return true;
         }
         m_objTarget.colorMatrix.saturation = m_nTargetValue;
         return false;
      }
   }
}

