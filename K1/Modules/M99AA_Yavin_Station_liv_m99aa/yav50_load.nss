#include "k_inc_debug"

void main() {
	Db_PostString("load script running outside", 5, 5, 5.0);
	if ((GetLoadFromSaveGame() == 0)) {
		Db_PostString("load script running inside", 5, 6, 5.0);
		YavinHackCloseDoor(GetObjectByTag("yavinarea", 0));
		YavinHackCloseDoor(GetObjectByTag("yavindoor1", 0));
		YavinHackCloseDoor(GetObjectByTag("yavindoor2", 0));
		YavinHackCloseDoor(GetObjectByTag("yav50_airlock", 0));
	}
}
