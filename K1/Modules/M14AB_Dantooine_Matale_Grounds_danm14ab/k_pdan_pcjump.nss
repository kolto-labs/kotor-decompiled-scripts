#include "k_inc_utility"

void main() {
	object oDan_party_jump0 = GetObjectByTag("dan_party_jump0", 0);
	object oDan_party_jump1 = GetObjectByTag("dan_party_jump1", 0);
	object oDan_party_jump2 = GetObjectByTag("dan_party_jump2", 0);
	UT_ActionPauseConversation(3.0);
	UT_TeleportWholeParty(oDan_party_jump0, oDan_party_jump1, oDan_party_jump2);
}
