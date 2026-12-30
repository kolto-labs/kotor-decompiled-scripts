#include "k_inc_utility"

void main() {
	if (IsAvailableCreature(10)) {
		return;
	}
	object oEntering = GetEnteringObject();
	if ((!IsObjectPartyMember(oEntering))) {
		return;
	}
	if ((!GetLocalBoolean(OBJECT_SELF, 31))) {
		object oWP_HANHARR_VOGGA_0 = GetObjectByTag("WP_HANHARR_VOGGA_0", 0);
		CreateObject(1, "p_hanharr001", GetLocation(oWP_HANHARR_VOGGA_0), 0);
		object oHanharr = GetObjectByTag("Hanharr", 0);
		object o303Han = GetObjectByTag("303Han", 0);
		if (GetIsObjectValid(oHanharr)) {
			SetLocalBoolean(OBJECT_SELF, 31, 1);
			AssignCommand(oHanharr, ClearAllActions());
			AssignCommand(oHanharr, ActionStartConversation(GetFirstPC(), "303Han", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
}
