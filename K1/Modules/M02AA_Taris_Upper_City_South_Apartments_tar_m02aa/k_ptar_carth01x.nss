#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oP_carth;
	SetGlobalNumber("K_CURRENT_PLANET", 10);
	SetGlobalNumber("tar_Carth", 1);
	Db_PostString("CARTH WAKEUP", 5, 5, 5.0);
	oP_carth = CreateObject(1, "p_carth", GetLocation(GetObjectByTag("pebn_carth", 0)), 0);
	SetGlobalFadeIn(0.5, 3.0, 0.0, 0.0, 0.0);
	DelayCommand(0.5, UT_NPC_InitConversation(GetTag(oP_carth), "tar02_carth022", OBJECT_INVALID));
}
