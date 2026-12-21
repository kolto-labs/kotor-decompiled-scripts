#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetPartyLeader())) {
		if (GetLocalBoolean(OBJECT_SELF, 30)) {
			return;
		}
		SetLocalBoolean(OBJECT_SELF, 30, 1);
		object oRefugee3 = GetObjectByTag("Refugee3", 0);
		if ((!GetIsObjectValid(oRefugee3))) {
			return;
		}
		object oKreia = GetObjectByTag("Kreia", 0);
		if ((!GetIsObjectValid(oKreia))) {
			oKreia = SpawnIndividualPartyMember(6, "wp_kreia");
		}
		object oPC = GetFirstPC();
		AssignCommand(oKreia, ClearAllActions());
		AssignCommand(oPC, ClearAllActions());
		AssignCommand(oRefugee3, ClearAllActions());
		AssignCommand(oRefugee3, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
