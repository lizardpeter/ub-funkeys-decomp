stop();
myintro.start();
sndIntro.start(0,999);
var totalBeats = 0;
count = 0;
while(count < skillNames.length)
{
   eval(skillNames[count] + "Text").text = numSkillSuccess[count];
   totalBeats += numSkillSuccess[count];
   count++;
}
rankPresentor.gotoAndStop(Math.floor((numSkillSuccess[4] + numSkillSuccess[5]) * 7 / totalBeats));
