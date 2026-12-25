onClipEvent(mouseDown){
   if(this._currentframe <= 3 && _global.mySkeetShoot.mcPack._currentframe < 3)
   {
      if(this.hitTest(_global.mySkeetShoot.mcMiniSight))
      {
         this.gotoAndPlay("destroyed");
         trace("NUMDEAD" + _global.mySkeetShoot.numDead);
         _global.mySkeetShoot.numDead++;
         _global.mySkeetShoot.hitPlates++;
         _global.mySkeetShoot.mcShowScoresDemo.duplicateMovieClip("mcShowScores" + _global.mySkeetShoot.numPointsPresented,_global.mySkeetShoot.numPointsPresented);
         mcShowScores = eval("_global.mySkeetShoot.mcShowScores" + _global.mySkeetShoot.numPointsPresented);
         trace("dddd" + eval(mcShowScores));
         skeetHit = new Sound(_parent);
         skeetHit.attachSound("shoot_and_hit");
         skeetHit.start();
         _global.mySkeetShoot.numPointsPresented++;
         if(_global.mySkeetShoot.numDead > 1)
         {
            mcShowScores.Graphic.varScores = "500";
            _global.mySkeetShoot.tScores += 500;
            _global.mySkeetShoot.numDead = 0;
            iHit = true;
         }
         else if(_xscale < 100 and _xscale > 75)
         {
            mcShowScores.Graphic.varScores = "25";
            _global.mySkeetShoot.tScores += 25;
            iHit = true;
         }
         else if(_xscale < 75 and _xscale > 50)
         {
            mcShowScores.Graphic.varScores = "50";
            _global.mySkeetShoot.tScores += 50;
            iHit = true;
         }
         else if(_xscale < 50 and _xscale > 25)
         {
            mcShowScores.Graphic.varScores = "75";
            _global.mySkeetShoot.tScores += 75;
            iHit = true;
         }
         else if(_xscale < 25 and _xscale > 5)
         {
            mcShowScores.Graphic.varScores = "100";
            _global.mySkeetShoot.tScores += 100;
            iHit = true;
         }
         mcShowScores._x = _X;
         mcShowScores._y = _Y;
         mcShowScores.gotoAndPlay(2);
      }
   }
}
