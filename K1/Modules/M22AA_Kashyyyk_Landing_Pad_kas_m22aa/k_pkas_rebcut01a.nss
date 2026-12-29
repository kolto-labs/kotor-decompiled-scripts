#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	object oPC = GetFirstPC();
	object oEntering = GetEnteringObject();
	object oKas22_rebspeak_1 = GetObjectByTag("kas22_rebspeak_1", 0);
	object object7 = GetNearestObjectByTag(GetTag(OBJECT_SELF), OBJECT_SELF, 1);
	if ((IsObjectPartyMember(oEntering) == 1) && (GetChuundarDeadGlobal() == 1)) {
		CancelCombat(oPC);
		if (oEntering == oPC) {
			AssignCommand(oKas22_rebspeak_1, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
			DestroyObject(object7, 0.0, 0, 0.0);
			DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
		}
		else {
			SetPartyLeader(0xFFFFFFFF);
			AssignCommand(oKas22_rebspeak_1, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
			DestroyObject(object7, 0.0, 0, 0.0);
			DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
		}
	}
}
