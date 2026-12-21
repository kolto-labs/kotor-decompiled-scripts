#include "k_inc_kor34"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if (((!GetGlobalBoolean("KOR_CAVE_ACTIVE")) && (GetEnteringObject() == oNPC))) {
		ActivateCaveEncounter("k_kor_tukata");
	}
}
