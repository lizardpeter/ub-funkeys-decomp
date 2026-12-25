package com.boostworthy.animation.management.types
{
   import com.boostworthy.animation.easing.Transitions;
   import com.boostworthy.animation.management.types.abstract.Animation;
   import flash.display.DisplayObject;
   import flash.geom.ColorTransform;
   import flash.utils.getTimer;
   
   public class ColorAnimation extends Animation
   {
      
      public static const PROPERTY:String = "transform.colorTransform.redOffset, transform.colorTransform.greenOffset, transform.colorTransform.blueOffset";
      
      protected var m_nChangeValueG:Number;
      
      protected var m_nStartValueR:Number;
      
      protected var m_nStartValueG:Number;
      
      protected var m_nChangeValueR:Number;
      
      protected var m_nDuration:Number;
      
      protected var m_nStartTime:Number;
      
      protected var m_nTargetValueB:Number;
      
      protected var m_nTargetValueG:Number;
      
      protected var m_nTargetValueR:Number;
      
      protected var m_nStartValueB:Number;
      
      protected var m_nChangeValueB:Number;
      
      protected var m_fncTransition:Function;
      
      public function ColorAnimation(param1:DisplayObject, param2:Number, param3:Number, param4:String, param5:uint)
      {
         super(param1,PROPERTY,param5);
         var _loc6_:ColorTransform = new ColorTransform(0,0,0,1,0,0,0,NaN);
         _loc6_.color = param2;
         m_nTargetValueR = _loc6_.redOffset;
         m_nTargetValueG = _loc6_.greenOffset;
         m_nTargetValueB = _loc6_.blueOffset;
         m_nDuration = param3;
         m_fncTransition = Transitions[param4];
         m_nStartValueR = m_objTarget.transform.colorTransform.redOffset;
         m_nStartValueG = m_objTarget.transform.colorTransform.greenOffset;
         m_nStartValueB = m_objTarget.transform.colorTransform.blueOffset;
         m_nChangeValueR = m_nTargetValueR - m_nStartValueR;
         m_nChangeValueG = m_nTargetValueG - m_nStartValueG;
         m_nChangeValueB = m_nTargetValueB - m_nStartValueB;
         m_nStartTime = getTimer();
      }
      
      override public function render() : Boolean
      {
         var _loc1_:ColorTransform = new ColorTransform(0,0,0,1,0,0,0,NaN);
         var _loc2_:Number = getTimer() - m_nStartTime;
         if(_loc2_ < m_nDuration)
         {
            _loc1_.redOffset = m_fncTransition(_loc2_,m_nStartValueR,m_nChangeValueR,m_nDuration);
            _loc1_.greenOffset = m_fncTransition(_loc2_,m_nStartValueG,m_nChangeValueG,m_nDuration);
            _loc1_.blueOffset = m_fncTransition(_loc2_,m_nStartValueB,m_nChangeValueB,m_nDuration);
            m_objTarget.transform.colorTransform = _loc1_;
            return true;
         }
         _loc1_.redOffset = m_nTargetValueR;
         _loc1_.greenOffset = m_nTargetValueG;
         _loc1_.blueOffset = m_nTargetValueB;
         m_objTarget.transform.colorTransform = _loc1_;
         return false;
      }
   }
}

