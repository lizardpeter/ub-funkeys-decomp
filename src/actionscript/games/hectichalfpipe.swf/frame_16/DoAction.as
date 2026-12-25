stop();
backPopWindow._visible = false;
scoremeter._width = 0;
game_obj._gameReady = true;
level == 1 ? (noTrick2 = "there is no trick available in training") : (noTrick2 = "");
game_obj._training = true;
trace(level);
if(level == 1)
{
   btnSkipTraining._visible = true;
   btArrows._visible = false;
}
else
{
   btnSkipTraining._visible = false;
   btArrows._visible = true;
}
if(level != 0)
{
   helpBtnPanel._x = 748;
   BlnTrainingOn = false;
   helpBtnPanel._visible = true;
   A_HideTrainingArrows();
   switch_btn._visible = false;
   trainingarrows._visible = false;
   trainingMc._visible = false;
   pauseBtnPanel._visible = true;
   pointsText._visible = true;
   livesCounter._visible = true;
   ampenergy._visible = true;
   ampenergy.play();
   helpBtnPanel._visible = true;
   scoremeter._visible = true;
   livesCounter._visible = true;
   levelpts._visible = true;
   leveltext._visible = true;
   clock._visible = true;
   currentpoints_txt._visible = true;
   back_btn._visible = false;
}
else
{
   helpBtnPanel._x = 948;
   BlnTrainingOn = true;
   hotTrick._visible = false;
   A_ShowTrainingArrows();
   A_TrainingArrows();
   A_InitialTrainingArrow();
   switch_btn._visible = true;
   trainingarrows._visible = true;
   trainingMc._visible = false;
   pauseBtnPanel._visible = false;
   pointsText._visible = false;
   livesCounter._visible = false;
   ampenergy._visible = false;
   ampenergy.stop();
   helpBtnPanel._visible = true;
   scoremeter._visible = false;
   livesCounter._visible = false;
   levelpts._visible = false;
   leveltext._visible = false;
   clock._visible = false;
   currentpoints_txt._visible = false;
   back_btn._visible = true;
}
_quality = "BEST";
_root.okButtonAction = function()
{
};
startNewRound();
initClickBackground();
_root.livesCounter.gotoAndStop(4 - lives);
