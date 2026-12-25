txtFld.text = this.myMsg;
keyFld.text = "";
switch(myAsciKey)
{
   case 39:
      specialImg.gotoAndStop("arrowRightFrame");
      break;
   case 37:
      specialImg.gotoAndStop("arrowLeftFrame");
      break;
   case 40:
      specialImg.gotoAndStop("arrowDownFrame");
      break;
   case 38:
      specialImg.gotoAndStop("arrowUpFrame");
      break;
   case 13:
      specialImg.gotoAndStop("enterFrame");
      break;
   default:
      specialImg.gotoAndStop(1);
      keyFld.text = chr(myAsciKey);
      break;
}
