var xml_str = "<levels>";
xml_str += "<level name=\"training\" levelTime=\"88888888\" levelPoints=\"3000\" bkg=\"training_pipe.swf\" levelStory=\"Get some practice before the real skating starts\" levelTitle=\"Training\"/>";
xml_str += "<level name=\"level 1\" levelTime=\"150\" levelPoints=\"60\" audienceForgiveness=\"1.1\" bkg=\"city_pipe.swf\" levelStory=\"Welcome to the Hectic Half Pipe! Let\'s first see how high you can go! Use the mouse to move the cursor in the direction you want Flurry to go in order to build up speed on the half pipe. You can also use the arrow keys on the keyboard.\" levelTitle=\" Training \"/>";
xml_str += "<level name=\"level 2\" levelTime=\"40\" levelPoints=\"100\" audienceForgiveness=\"1\" bkg=\"city_pipe.swf\" levelStory=\"Build up speed again! This time, when in the air, click and hold the left mouse button while moving it to set up your tricks.  When you release the mouse button, if you made the correct movements, you will pull a wicked trick! You can also hold the space bar to set up tricks.  Lets see if you can get to 200 points to advance to the next level!\" levelTitle=\"Grinder\'s Alley\"/>";
xml_str += "<level name=\"level 3\" levelTime=\"60\" levelPoints=\"300\" audienceForgiveness=\".9\" bkg=\"city_pipe.swf\" levelStory=\"Change up your tricks. Judges get bored with the same trick over and over. Get 300 points to get to the next level\" levelTitle=\"Big City\"/>";
xml_str += "<level name=\"level 4\" levelTime=\"90\" levelPoints=\"600\" audienceForgiveness=\".8\" bkg=\"city_pipe.swf\" levelStory=\"Change up your tricks. Judges get bored with the same trick over and over. Get 600 points to get to the next level\" levelTitle=\"Funkeys Dreams\"/>";
xml_str += "<level name=\"level 5\" levelTime=\"110\" levelPoints=\"1000\" audienceForgiveness=\".7\" bkg=\"city_pipe.swf\" levelStory=\"Change up your tricks. Judges get bored with the same trick over and over. Get 1000 to get to the next level \" levelTitle=\"Funkeys Paradise\"/>";
xml_str += "<level name=\"level 6\" levelTime=\"130\" levelPoints=\"2500\" audienceForgiveness=\".6\" bkg=\"city_pipe.swf\" levelStory=\"Change up your tricks. Judges get bored with the same trick over and over. Get 2500 to get to the next level \" levelTitle=\"Annihilations\"/>";
xml_str += "<level name=\"level 7\" levelTime=\"150\" levelPoints=\"5000\" audienceForgiveness=\".5\" bkg=\"city_pipe.swf\" levelStory=\"Change up your tricks. Judges get bored with the same trick over and over. Get 5000 to win the game\" levelTitle=\"Apocalyptic\"/>";
xml_str += "</levels>";
xml_str += "<moves>";
xml_str += "<move name=\"Back Snow-Roll\" moveList=\"_left\" pointValue=\"40\" requiredLevel=\'2\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Front Snow-Roll\" moveList=\"_right\" pointValue=\"40\" requiredLevel=\'2\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Flurry-Flip\" moveList=\"_clockwise\" pointValue=\"100\" requiredLevel=\'2\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Nose-Grab Spinner\" moveList=\"_left_right\" pointValue=\"200\" requiredLevel=\'3\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Reverse Nose-Grab Spinner\" moveList=\"_right_left\" pointValue=\"200\" requiredLevel=\'3\' requiredState=\"rest\"/>";
xml_str += "<move name=\"helicopter\" moveList=\"_down_right_down\" pointValue=\"300\" requiredLevel=\'4\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Goofy-Helicopter\" moveList=\"_up_left_up\" pointValue=\"300\" requiredLevel=\'4\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Snowflake Swimmer\" moveList=\"_counterclockwise\" pointValue=\"300\" requiredLevel=\'5\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Flurry-Freakout\" moveList=\"_up_down_up_down\" pointValue=\"300\" requiredLevel=\'6\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Reverse Flurry-Freakout\" moveList=\"_down_up_down_up\" pointValue=\"300\" requiredLevel=\'6\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Double-Flipper\" moveList=\"_clockwise_clockwise\" pointValue=\"500\" requiredLevel=\'7\' requiredState=\"rest\"/>";
xml_str += "<move name=\"Tripple-Flipple\" moveList=\"_clockwise_clockwise_clockwise\" requiredLevel=\'7\' pointValue=\"2000\" requiredState=\"rest\"/>";
xml_str += "</moves>";
puzzle_XML = new XML();
puzzle_XML.ignoreWhite = true;
puzzle_XML.onLoad = function(success)
{
   if(success)
   {
      loadPuzzleValues();
      gotoAndStop("playGameFrame");
      play();
   }
};
puzzle_XML.parseXML(xml_str);
