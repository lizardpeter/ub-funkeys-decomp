package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.InstanceEvent;
   import com.mockingbirdgames.views.InstanceView;
   import com.mockingbirdgames.views.SpriteView;
   
   public class DecorateOnCollectBehavior extends Behavior
   {
      
      private var decoration:SpriteView;
      
      public function DecorateOnCollectBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param2.addEventListener(InstanceEvent.COLLECTED,handleInstanceCollected,false,0,true);
         setupDecoration();
      }
      
      override public function setPropertyValue(param1:String, param2:String) : void
      {
         super.setPropertyValue(param1,param2);
         if(instanceView.blackboard[propertyValues.trigger])
         {
            applyDecoration();
         }
      }
      
      private function handleInstanceCollected(param1:InstanceEvent) : void
      {
         if(Boolean(param1.targetInstance.objectResource) && param1.targetInstance.objectResource.spriteResourceId == propertyValues.trigger)
         {
            applyDecoration();
         }
      }
      
      private function setupDecoration() : void
      {
         decoration = new SpriteView(sceneManager);
         instanceView.spriteView.backgroundDecorations.addChildAt(decoration,0);
         decoration.visible = false;
      }
      
      private function applyDecoration() : void
      {
         decoration.spriteResource = sceneManager.modelLocator.resourceLibrary.getSpriteResourceById(propertyValues.decoration);
         decoration.visible = true;
         instanceView.blackboard[propertyValues.trigger] = true;
      }
      
      override public function dispose() : void
      {
         sceneManager.removeEventListener(InstanceEvent.COLLECTED,handleInstanceCollected);
         if(decoration)
         {
            instanceView.spriteView.backgroundDecorations.removeChild(decoration);
            decoration.dispose();
            decoration = null;
         }
      }
   }
}

