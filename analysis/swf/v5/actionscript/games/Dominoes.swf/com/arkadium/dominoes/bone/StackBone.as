package com.arkadium.dominoes.bone
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class StackBone extends BasicBone implements iBone
   {
      
      public static var STACK_BONE_CLICK:String = "stackBoneClick";
      
      public function StackBone($pipA:int = -1, $pipB:int = -1, $o:Object = null)
      {
         super($pipA,$pipB,$o);
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private function onAddedToStage(e:Event) : void
      {
         addChild(new mcStackBone());
      }
      
      override protected function onBoneClick(e:Event) : void
      {
         trace(pipA,pipB);
      }
      
      override public function clearMe() : void
      {
         removeChildAt(0);
         removeEventListener(MouseEvent.CLICK,this.onBoneClick);
      }
   }
}

