mcPineapple._visible = false;
mcCoconut._visible = false;
mcQuestItem._visible = false;
if(blnPineapple && pineappleOrd == shakeCnt)
{
   mcPineapple._visible = true;
}
else if(bQuestItem)
{
   mcQuestItem._visible = true;
}
else
{
   mcCoconut._visible = true;
}
