#include "k_inc_utility"

void main() {
	SetGlobalNumber("650DAN_006EBO_Trans", 1);
	object oWP_HAND_0 = GetObjectByTag("WP_HAND_0", 0);
	object oWP_SISTER1_0 = GetObjectByTag("WP_SISTER1_0", 0);
	object oWP_SISTER2_0 = GetObjectByTag("WP_SISTER2_0", 0);
	CreateObject(1, "p_handmaiden", GetLocation(oWP_HAND_0), 0);
	if ((GetGlobalBoolean("000_PLAYER_GENDER") == 0)) {
		CreateObject(1, "p_sister", GetLocation(oWP_SISTER1_0), 0);
		CreateObject(1, "p_sister2", GetLocation(oWP_SISTER2_0), 0);
	}
	if (IsAvailableCreature(4)) {
		SetNPCSelectability(4, 0);
	}
}
