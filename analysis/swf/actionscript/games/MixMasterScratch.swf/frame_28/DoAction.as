stop();
countST = 0;
while(countST < numStacks)
{
   var beatName = "beatStop" + countST;
   topBar2.attachMovie("beat",beatName,countST);
   eval("topBar2." + beatName)._y = targetY;
   eval("topBar2." + beatName)._x = gameFieldStartX + eval("beat" + (1 + countST) + "OffsetX");
   eval("topBar2." + beatName).gotoAndStop(3);
   eval("keyChooser" + (countST + 1))._x = gameFieldStartX + eval("beat" + (1 + countST) + "OffsetX");
   eval("keyChooser" + (countST + 1))._y = 210;
   countST++;
}
blnChooseKeys = true;
numChosenKeys = 5;
chosenKey1 = 88;
chosenKey2 = 67;
chosenKey3 = 32;
chosenKey4 = 78;
chosenKey5 = 77;
initKeyChooser();
