package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.document.GoalInstance;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import com.mockingbirdgames.funkeysapp.model.vo.SceneGoalsVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChangeSceneGoalCommand extends SimpleCommand
   {
      
      public function ChangeSceneGoalCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:GoalInstance = null;
         var _loc2_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         var _loc3_:SceneGoalsVO = _loc2_.sceneGoals.getItemAt(int(param1.getBody())) as SceneGoalsVO;
         _loc2_.scene.goals.removeAll();
         for each(_loc4_ in _loc3_.instances)
         {
            _loc2_.scene.goals.addItem(_loc4_);
         }
         _loc2_.scene.lives = _loc3_.lives;
         _loc2_.scene.timeLimit = _loc3_.timeLimit;
         _loc2_.scene.keepScore = _loc3_.keepScore;
         _loc2_.scene.targetScore = _loc3_.targetScore;
         _loc2_.scene.finishLine = _loc3_.finishLine;
         _loc2_.scene.finishLineDistance = _loc3_.finishLineDistance;
         ++_loc2_.numChanges;
      }
   }
}

