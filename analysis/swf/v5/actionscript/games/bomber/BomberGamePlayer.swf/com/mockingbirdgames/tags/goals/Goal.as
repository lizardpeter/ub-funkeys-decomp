package com.mockingbirdgames.tags.goals
{
   import com.mockingbirdgames.engine.SceneManager;
   import com.mockingbirdgames.tags.Tag;
   
   public class Goal extends Tag
   {
      
      private var _sceneManager:SceneManager;
      
      public function Goal(param1:SceneManager)
      {
         super();
         _sceneManager = param1;
      }
      
      protected function get sceneManager() : SceneManager
      {
         return _sceneManager;
      }
      
      public function get status() : String
      {
         return GoalStatus.POSSIBLE;
      }
   }
}

