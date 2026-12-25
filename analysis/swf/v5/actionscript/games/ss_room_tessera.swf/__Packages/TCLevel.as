class TCLevel
{
   var levelArray;
   var nLevel;
   var nLevelTimeOut;
   var nPlanTask;
   var nPreTasks;
   var rApp;
   function TCLevel(__app)
   {
      this.rApp = __app;
      this.init();
   }
   function init(Void)
   {
      this.levelArray = new Array();
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.rApp.rWorkArea.Width)
      {
         this.levelArray[_loc3_] = [];
         _loc2_ = 0;
         while(_loc2_ < this.rApp.rWorkArea.Height)
         {
            this.levelArray[_loc3_][_loc2_] = 0;
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function decodeLevel(theNum)
   {
      this.nLevel = theNum;
      this.levelArray[3][0] = 2;
      this.levelArray[4][0] = 1;
      this.levelArray[2][1] = 2;
      this.levelArray[3][1] = 5;
      this.levelArray[4][1] = 5;
      this.levelArray[5][1] = 1;
      this.levelArray[1][2] = 2;
      this.levelArray[2][2] = 5;
      this.levelArray[3][2] = 5;
      this.levelArray[4][2] = 5;
      this.levelArray[5][2] = 5;
      this.levelArray[6][2] = 1;
      this.levelArray[0][3] = 2;
      this.levelArray[1][3] = 5;
      this.levelArray[2][3] = 5;
      this.levelArray[3][3] = 5;
      this.levelArray[4][3] = 5;
      this.levelArray[5][3] = 5;
      this.levelArray[6][3] = 5;
      this.levelArray[7][3] = 1;
   }
   function getLevelPlanTask(Void)
   {
      return this.nPlanTask;
   }
   function getLevelPreTasks(Void)
   {
      return this.nPreTasks;
   }
   function getLevelTimeOut(Void)
   {
      return this.nLevelTimeOut;
   }
}
