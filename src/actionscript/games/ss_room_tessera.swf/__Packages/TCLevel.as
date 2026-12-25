class TCLevel
{
   function TCLevel(__app)
   {
      this.rApp = __app;
      this.init();
   }
   function init(Void)
   {
      this.levelArray = new Array();
      for(var _loc3_ = 0; _loc3_ < this.rApp.rWorkArea.Width; _loc3_++)
      {
         this.levelArray[_loc3_] = [];
         for(_loc2_ = 0; _loc2_ < this.rApp.rWorkArea.Height; _loc2_++)
         {
            this.levelArray[_loc3_][_loc2_] = 0;
         }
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
