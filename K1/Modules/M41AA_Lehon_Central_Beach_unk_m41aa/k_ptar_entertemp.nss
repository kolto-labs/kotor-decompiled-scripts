#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		if (IsAvailableCreature(5)) {
			if ((((((IsNPCPartyMember(5) && IsNPCPartyMember(4)) && (!IsNPCPartyMember(1))) && (!IsNPCPartyMember(2))) && (!IsNPCPartyMember(6))) && (!IsNPCPartyMember(8)))) {
				StartNewModule("unk_m44aa", "unk44_sw44aa01", "", "", "", "", "", "");
				return;
			}
		}
		else {
			if (((((IsNPCPartyMember(4) && (!IsNPCPartyMember(1))) && (!IsNPCPartyMember(2))) && (!IsNPCPartyMember(6))) && (!IsNPCPartyMember(8)))) {
				StartNewModule("unk_m44aa", "unk44_sw44aa01", "", "", "", "", "", "");
				return;
			}
		}
	}
	ActionStartConversation(GetFirstPC(), "unk41_temple2", 0, 0, 1, "", "", "", "", "", "");
}
