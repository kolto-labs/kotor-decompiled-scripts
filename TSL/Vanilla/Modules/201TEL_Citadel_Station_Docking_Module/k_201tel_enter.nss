#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if ((!GetGlobalBoolean("201_FIRST_ENTER"))) {
			SetGlobalBoolean("201_FIRST_ENTER", 1);
			ClearPlayerParty();
			SetPlayerParty(0, 6);
			SpawnIndividualPartyMember(8, "WP_gspawn_");
		}
		if ((GetGlobalNumber("200TEL_SmugglingM2") >= 1)) {
			if ((!GetLocalBoolean(OBJECT_SELF, 48))) {
				SetLocalBoolean(OBJECT_SELF, 48, 1);
				AssignCommand(GetObjectByTag("Storage", 0), ActionCloseDoor(GetObjectByTag("Storage", 0)));
				CreateObject(1, "c_ithorian004", GetLocation(GetObjectByTag("wp_ithstorage_sp", 0)), 0);
				CreateItemOnObject("ith_shield", GetObjectByTag("ith_locker", 0), 1, 0);
			}
		}
	}
}
