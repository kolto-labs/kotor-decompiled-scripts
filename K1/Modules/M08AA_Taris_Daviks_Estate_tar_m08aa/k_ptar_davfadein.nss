#include "k_inc_utility"

void main() {
	object oNearestPtar_davdoor = GetNearestObjectByTag("ptar_davdoor", GetObjectByTag("tar08_wpdavtour2", 0), 1);
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	AssignCommand(oNearestPtar_davdoor, ActionOpenDoor(oNearestPtar_davdoor));
}
