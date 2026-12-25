trace("parent: " + _parent);
this.onEnterFrame = function()
{
   if(_parent == undefined)
   {
      trace("                                break!");
      gotoAndStop(50);
   }
   runTimer();
   if(blnGameOn)
   {
      runSunTimer();
      presentHelp();
      if(moveToX > gameField.walker.gridX + xStepSpeed)
      {
         gameField.walker.gotoAndStop("right");
         gameField.walker.moveDirection = "right";
         gameField.walker.gridX += xStepSpeed;
         gameField.walker.charright.play();
         perspectiviezeObject(gameField.walker);
      }
      else if(moveToX < gameField.walker.gridX - xStepSpeed)
      {
         gameField.walker.gotoAndStop("left");
         gameField.walker.moveDirection = "left";
         gameField.walker.gridX -= xStepSpeed;
         gameField.walker.charleft.play();
         perspectiviezeObject(gameField.walker);
      }
      else if(moveToY > gameField.walker.gridY + yStepSpeed)
      {
         gameField.walker.gotoAndStop("down");
         gameField.walker.moveDirection = "down";
         gameField.walker.gridY += yStepSpeed;
         gameField.walker.chardown.play();
         perspectiviezeObject(gameField.walker);
      }
      else if(moveToY < gameField.walker.gridY - yStepSpeed)
      {
         gameField.walker.gotoAndStop("up");
         gameField.walker.moveDirection = "up";
         gameField.walker.gridY -= yStepSpeed;
         gameField.walker.charup.play();
         perspectiviezeObject(gameField.walker);
      }
      else if(blnWalkerMoving)
      {
         blnWalkerMoving = false;
         gameField.walker.X = moveToX;
         gameField.walker.Y = moveToY;
         gameField.walker.gridX = moveToX;
         gameField.walker.gridY = moveToY;
         if(gameField.walker.getDepth() != gameField.walker.gridY * 1000 + 500)
         {
            gameField.walker.swapDepths(gameField.walker.gridY * 1000 + 500);
         }
         perspectiviezeObject(gameField.walker);
         finishMove();
      }
   }
};
