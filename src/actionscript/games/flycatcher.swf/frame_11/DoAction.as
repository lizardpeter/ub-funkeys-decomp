stop();
LoaderMc.removeMovieClip();
messageBoardMc.swapDepths(MyApp.MessageBoardDepth);
messageBoardMc._visible = true;
var sMes = _parent.getMessage("mg_sc1", [MyApp.oLevel.arrPercent[MyApp.oLevel.getLevel()]]);
messageBoardMc.infoText.text = sMes != undefined && sMes != "" ? sMes.toLowerCase() : "reveal " + MyApp.oLevel.arrPercent[MyApp.oLevel.getLevel()] + "% to complete the round";
var sMes = _parent.getMessage("mg_rr1", [MyApp.oLevel.getLevel() + 1]);
messageBoardMc.titleText.text = sMes != undefined && sMes != "" ? sMes : "ROUND " + (MyApp.oLevel.getLevel() + 1);
orange._visible = false;
