#include "k_inc_kor34"

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if (((!GetGlobalBoolean("KOR_CAVE_ACTIVE")) && (GetEnteringObject() == oNPC))) {
		ActivateCaveEncounter("k34_enc_shyracne");
	}
}
