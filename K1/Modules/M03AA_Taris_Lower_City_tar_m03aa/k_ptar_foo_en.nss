#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	if (GetGlobalBoolean("Tar_SwoopRace")) {
		if (GetIsObjectValid(CreateObject(1, "tar03_brejik031", GetLocation(GetObjectByTag("tar03_wpsrcut_01", 0)), 0))) {
			Db_PostString("BREJIK CREATED", 5, 5, 1.0);
		}
		CreateObject(1, "tar03_raceannoun", GetLocation(GetObjectByTag("tar03_wpsrcut_02", 0)), 0);
		CreateObject(1, "tar03_bastila", GetLocation(GetObjectByTag("tar03_wpsrcut_03", 0)), 0);
	}
}
