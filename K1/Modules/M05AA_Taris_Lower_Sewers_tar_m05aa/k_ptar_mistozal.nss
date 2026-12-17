#include "k_inc_tar"

void main() {
	object oMission = GetObjectByTag("mission", 0);
	TAR_TeleportPartyMember(oMission, GetLocation(GetObjectByTag("tar05_wpmiszal", 0)));
	DestroyObject(GetObjectByTag("tar05_zaalcage", 0), 0.0, 0, 0.0);
}
