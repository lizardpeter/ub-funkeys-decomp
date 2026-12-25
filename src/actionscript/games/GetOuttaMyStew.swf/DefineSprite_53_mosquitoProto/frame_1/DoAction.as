stop();
smallBuzzSnd = new Sound(this);
smallBuzzSnd.attachSound("spider_walking_loop");
smallBuzzSnd.start(0, 99);
smallBuzzSnd.setVolume(_root.currentVolume);
gulpSnd = new Sound(this);
gulpSnd.attachSound("spider_drinks_soup");
gulpSnd.setVolume(_root.currentVolume);
