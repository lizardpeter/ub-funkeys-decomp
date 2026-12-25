package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   
   public class RicochetBehavior extends Behavior
   {
      
      public function RicochetBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.isRicochet = true;
         param1.isRicochetHurtShooter = String(propertyValues.hurtShooter).toLowerCase() == "true";
      }
      
      override public function setPropertyValue(param1:String, param2:String) : void
      {
         super.setPropertyValue(param1,param2);
         instanceView.isRicochetHurtShooter = String(propertyValues.hurtShooter).toLowerCase() == "true";
      }
      
      override public function dispose() : void
      {
         super.dispose();
         instanceView.isRicochet = false;
      }
   }
}

