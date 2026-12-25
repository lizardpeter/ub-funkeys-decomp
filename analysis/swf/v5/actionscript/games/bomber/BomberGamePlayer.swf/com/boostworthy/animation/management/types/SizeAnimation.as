package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.display.DisplayObject;
   import flash.utils.getTimer;
   
   public class SizeAnimation extends Animation
   {
      
      public static const PROPERTY:String = "width, height";
      
      protected var m_nStartTime:Number;
      
      protected var m_nChangeValueH:Number;
      
      protected var m_nTargetValueH:Number;
      
      protected var m_nStartValueW:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nChangeValueW:Number;
      
      protected var m_nTargetValueW:Number;
      
      protected var m_nStartValueH:Number;
      
      protected var m_fncTransition:Function;
      
      public function SizeAnimation(param1:DisplayObject, param2:Number, param3:Number, param4:Number, param5:String, param6:uint)
      {
         super(param1,PROPERTY,param6);
         m_nTargetValueW = param2;
         m_nTargetValueH = param3;
         m_nDuration = param4;
         m_fncTransition = Transitions[param5];
         m_nStartValueW = m_objTarget.width;
         m_nStartValueH = m_objTarget.height;
         m_nChangeValueW = m_nTargetValueW - m_nStartValueW;
         m_nChangeValueH = m_nTargetValueH - m_nStartValueH;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:Number = getTimer() - m_nStartTime;
         if(_loc1_ < m_nDuration)
         {
            m_objTarget.width = m_fncTransition(_loc1_,m_nStartValueW,m_nChangeValueW,m_nDuration);
            m_objTarget.height = m_fncTransition(_loc1_,m_nStartValueH,m_nChangeValueH,m_nDuration);
            return true;
         }
         m_objTarget.width = m_nTargetValueW;
         m_objTarget.height = m_nTargetValueH;
         return false;
      }
   }
}

