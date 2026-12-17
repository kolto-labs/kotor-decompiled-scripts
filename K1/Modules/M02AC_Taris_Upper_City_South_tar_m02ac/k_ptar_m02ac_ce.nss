#include "k_inc_debug"

void main() {
	Db_PostString("RUNNING ON LOAD", 5, 5, 10.0);
	if ((GetGlobalNumber("Tar_Gana") == 20)) {
		if ((!GetIsObjectValid(GetObjectByTag("tar02_wpgana02", 0)))) {
			Db_PostString("BAD WAYPOINT", 5, 5, 10.0);
		}
		CreateObject(1, "tar02_gana21", GetLocation(GetObjectByTag("tar02_wpgana02", 0)), 0);
	}
}
