#include "k_inc_glob_party"

void main() {
	AddPartyMember(6, GetObjectByTag("Kreia", 0));
	AddPartyMember(GetGlobalNumber("403DXN_PARTY2_NPC1"), GetObjectByTag(GetNPCTag(GetGlobalNumber("403DXN_PARTY2_NPC1")), 0));
}
