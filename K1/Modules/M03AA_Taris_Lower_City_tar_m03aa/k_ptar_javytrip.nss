#include "k_inc_utility"
#include "k_inc_debug"
#include "k_inc_tar"

void main() {
	object oEntering = GetEnteringObject();
	object oTar03_javydoor = GetObjectByTag("tar03_javydoor", 0);
	if (!GetIsObjectValid(oTar03_javydoor)) {
		Db_PostString("DOOR BAD", 5, 6, 5.0);
	}
	if ((TAR_GetWearingSithArmor(GetPartyMemberByIndex(0)) || TAR_GetWearingSithArmor(GetPartyMemberByIndex(1))) || TAR_GetWearingSithArmor(GetPartyMemberByIndex(2))) {
		Db_PostString("DOOR LOCKED", 5, 5, 5.0);
		SetLocked(oTar03_javydoor, 1);
	}
	else {
		Db_PostString("DOOR UNLOCKED", 5, 5, 5.0);
		SetLocked(oTar03_javydoor, 0);
	}
}
