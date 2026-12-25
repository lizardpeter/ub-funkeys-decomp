stop();
LoaderMc.swapDepths(MyApp.MessageBoardDepth);
MyApp.oLevel.oBoardCreator.createSlowLoadingGrid();
var sMes = _parent.getMessage("loading");
mcLoader.tfLoading.text = sMes != undefined && sMes != "" ? sMes.toUpperCase() + "..." : "LOADING...";
