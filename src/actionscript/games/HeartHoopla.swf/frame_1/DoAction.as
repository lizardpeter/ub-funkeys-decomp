_global.myPandaGame = this;
fscommand("showmenu", "false");
stop();
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
globalSound = new Sound(this);
