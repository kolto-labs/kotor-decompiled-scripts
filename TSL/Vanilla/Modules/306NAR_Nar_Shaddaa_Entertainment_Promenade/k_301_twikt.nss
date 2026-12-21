#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetPartyLeader())) {
		if (IsNPCPartyMember(GetNPCConstant("g0t0"))) {
			object oS4c8 = GetObjectByTag("s4c8", 0);
			DestroyObject(oS4c8, 0.0, 0, 0.0, 0);
			object oDhanis = GetObjectByTag("dhanis", 0);
			if (GetIsObjectValid(oDhanis)) {
				SetLocalBoolean(oDhanis, 46, 1);
			}
		}
		if (GetLocalBoolean(OBJECT_SELF, 30)) {
			return;
		}
		SetLocalBoolean(OBJECT_SELF, 30, 1);
		object oTwik = GetObjectByTag("Twik", 0);
		if ((!GetIsObjectValid(oTwik))) {
			return;
		}
		AssignCommand(oTwik, ClearAllActions());
		AssignCommand(oTwik, ActionStartConversation(GetFirstPC(), "twik_trigger", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	}
}
