package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.views.InstanceView;
   import com.mockingbirdgames.views.SpriteView;
   
   public class DecorateBehavior extends Behavior
   {
      
      private var decoration:SpriteView;
      
      public function DecorateBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         setupDecoration();
         applyDecoration();
      }
      
      override public function setPropertyValue(param1:String, param2:String) : void
      {
         super.setPropertyValue(param1,param2);
         applyDecoration();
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
      }
      
      override public function dispose() : void
      {
         if(decoration)
         {
            instanceView.spriteView.backgroundDecorations.removeChild(decoration);
            decoration.dispose();
            decoration = null;
         }
      }
   }
}

