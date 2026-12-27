// Client stuff
isConnected = false;
isReady = false;
isServerReady = false;
nid = -1;
frame = 0;
gameEnds = false;
reconnAttempts = 0;
want_lobby = -1;

buffer = buffer_create(256, buffer_fixed, 1);
ip = "";
port = 8606;
ping = 0;
udp_timeout = 60 * 5;

state = STATE_PENDING;
sendTimeout = 60;
isInit = false;

// Lobby
exeIds = [];
dupChars = false;
chance = 0;

// Game
lvlId = -1;
pings = ds_map_create();

players = ds_map_create();
avCharacters = net_avchars();

depth = -9999999;