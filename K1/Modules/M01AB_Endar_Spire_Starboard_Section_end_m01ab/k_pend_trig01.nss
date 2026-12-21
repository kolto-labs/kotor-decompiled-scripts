#include "k_inc_end"

void main() {
	object oEntering = GetEnteringObject();
	if (HasNeverTriggered()) {
		object oNPC = GetPartyMemberByIndex(1);
		object oPartyMember = GetPartyMemberByIndex(0);
		if ((oEntering == GetFirstPC())) {
			object oEnd_flame01 = CreateObject(64, "end_flame01", GetLocation(GetObjectByTag("end_wp_flame01", 0)), 0);
			DestroyObject(oEnd_flame01, 1.0, 0, 0.0);
			ApplyEffectToObject(0, CorridorExplosion(), oEntering, 0.0);
			SetGlobalNumber("END_TRASK_DLG", 9);
			ActionStartConversation(oNPC, "end_trask01", 0, 0, 1, "", "", "", "", "", "");
		}
		else {
			AssignCommand(oNPC, ClearAllActions());
			AssignCommand(oNPC, ActionStartConversation(oPartyMember, "end_cut02", 0, 0, 1, "", "", "", "", "", ""));
		}
	}
}
