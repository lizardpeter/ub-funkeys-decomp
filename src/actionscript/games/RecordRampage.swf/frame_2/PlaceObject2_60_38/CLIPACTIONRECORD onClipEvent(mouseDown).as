onClipEvent(mouseDown){
   if(this._currentframe <= 3 && _root.mcPack._currentframe < 3)
   {
      if(this.hitTest(_root.mcMiniSight))
      {
         this.gotoAndPlay("destroyed");
         trace("NUMDEAD" + _root.numDead);
         _root.numDead++;
         _root.hitPlates++;
         _root.mcShowScoresDemo.duplicateMovieClip("mcShowScores" + _root.numPointsPresented,_root.numPointsPresented);
         mcShowScores = eval("_root.mcShowScores" + _root.numPointsPresented);
         trace("dddd" + eval(mcShowScores));
         skeetHit = new Sound(_parent);
         skeetHit.attachSound("shoot_and_hit");
         skeetHit.start();
         _root.numPointsPresented++;
         if(_root.numDead > 1)
         {
            mcShowScores.Graphic.varScores = "500";
            _root.tScores += 500;
            _root.numDead = 0;
            iHit = true;
         }
         else if(_xscale < 100 and _xscale > 75)
         {
            mcShowScores.Graphic.varScores = "25";
            _root.tScores += 25;
            iHit = true;
         }
         else if(_xscale < 75 and _xscale > 50)
         {
            mcShowScores.Graphic.varScores = "50";
            _root.tScores += 50;
            iHit = true;
         }
         else if(_xscale < 50 and _xscale > 25)
         {
            mcShowScores.Graphic.varScores = "75";
            _root.tScores += 75;
            iHit = true;
         }
         else if(_xscale < 25 and _xscale > 5)
         {
            mcShowScores.Graphic.varScores = "100";
            _root.tScores += 100;
            iHit = true;
         }
         mcShowScores._x = _X;
         mcShowScores._y = _Y;
         mcShowScores.gotoAndPlay(2);
      }
   }
}
