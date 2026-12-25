package com.mockingbirdgames.tags.behaviors
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.events.BehaviorEventPriority;
   import com.mockingbirdgames.events.LogicEvent;
   import com.mockingbirdgames.views.InstanceView;
   
   public class LogicBehavior extends Behavior
   {
      
      public function LogicBehavior(param1:InstanceView, param2:SceneManager)
      {
         super(param1,param2);
         param1.addEventListener(LogicEvent.PRE_LOGIC,preHandleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
         param1.addEventListener(LogicEvent.LOGIC,preHandleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
         param1.addEventListener(LogicEvent.POST_LOGIC,preHandleLogicTick,false,BehaviorEventPriority.DEFAULT,true);
      }
      
      private function preHandleLogicTick(param1:LogicEvent) : void
      {
         if(param1.type == LogicEvent.LOGIC)
         {
            handleLogicTick(param1.deltaTime);
         }
         else if(param1.type == LogicEvent.PRE_LOGIC)
         {
            handlePreLogicTick(param1.deltaTime);
         }
         else if(param1.type == LogicEvent.POST_LOGIC)
         {
            handlePostLogicTick(param1.deltaTime);
         }
      }
      
      protected function handleLogicTick(param1:Number) : void
      {
      }
      
      protected function handlePostLogicTick(param1:Number) : void
      {
      }
      
      override public function dispose() : void
      {
         instanceView.removeEventListener(LogicEvent.PRE_LOGIC,preHandleLogicTick);
         instanceView.removeEventListener(LogicEvent.LOGIC,preHandleLogicTick);
         instanceView.removeEventListener(LogicEvent.POST_LOGIC,preHandleLogicTick);
      }
      
      protected function handlePreLogicTick(param1:Number) : void
      {
      }
   }
}

