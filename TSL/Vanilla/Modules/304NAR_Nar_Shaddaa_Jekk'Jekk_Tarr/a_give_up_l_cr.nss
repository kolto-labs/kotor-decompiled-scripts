#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	string string1 = GetTreasureSpecific((GetGlobalNumber("G_PC_LEVEL") - 3), 244);
	AurPostString(string1, 10, 10, 2.0);
	CreateItemOnObject(string1, GetPartyLeader(), 1, 0);
}
