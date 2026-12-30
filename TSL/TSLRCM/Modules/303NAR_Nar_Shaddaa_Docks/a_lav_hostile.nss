#include "k_inc_generic"

void main() {
	object oLasavvou = GetObjectByTag("lasavvou", 0);
	if (GetIsObjectValid(oLasavvou)) {
		AurPostString("Setting up Lasavvou special hostility.", 5, 5, 3.0);
		ChangeToStandardFaction(oLasavvou, 1);
		ClearAllActions();
		GN_SetSpawnInCondition(SW_FLAG_COMMONER_BEHAVIOR, 1);
		GN_SetSpawnInCondition(SW_FLAG_SPECTATOR_STATE, 1);
	}
}
