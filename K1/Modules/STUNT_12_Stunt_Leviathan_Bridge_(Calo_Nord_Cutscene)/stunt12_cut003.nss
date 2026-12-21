#include "k_inc_util_old"

void main() {
	object oStunt12_malak = GetObjectByTag("stunt12_malak", 0);
	object oStunt12_wp_04 = GetWaypointByTag("stunt12_wp_04");
	UT_ActionPauseConversation(3.1);
	SetLockOrientationInDialog(oStunt12_malak, 1);
}
