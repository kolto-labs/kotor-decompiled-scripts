#include "k_inc_utility"

int StartingConditional() {
	return (IsNPCPartyMember(NPC_MISSION) && IsAvailableCreature(NPC_ZAALBAR));
}
