fscommand("showmenu", "false");
stop();
System.security.allowDomain(domainToAllow);
System.security.allowDomain("http://freeplay.gamedek.com/");
loadVariables("config.txt", _global.myRevengeGame);
