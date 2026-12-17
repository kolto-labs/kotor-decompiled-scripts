#include "k_inc_tar"

void main() {
	object oMission = GetObjectByTag("mission", 0);
	object oTar05_wpmiscomp = GetObjectByTag("tar05_wpmiscomp", 0);
	TAR_TeleportPartyMember(oMission, GetLocation(oTar05_wpmiscomp));
}
