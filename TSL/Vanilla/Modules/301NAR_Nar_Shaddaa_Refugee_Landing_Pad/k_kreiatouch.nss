#include "k_inc_glob_party"

void main() {
	if ((GetEnteringObject() == GetPartyLeader())) {
		if (((GetGlobalNumber("301NAR_Kreia_Teach") == 1) && (GetGlobalNumber("000_Mira_Jedi") == 1))) {
			object oMira = GetObjectByTag("Mira", 0);
			if (GetIsObjectValid(oMira)) {
				AssignCommand(oMira, ClearAllActions());
				AssignCommand(oMira, ActionStartConversation(GetFirstPC(), "MiraTch", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
			}
		}
		else {
			if ((GetGlobalNumber("301NAR_Kreia_Teach") == 0)) {
				object oKreia = GetObjectByTag("Kreia", 0);
				if ((!GetIsObjectValid(oKreia))) {
					oKreia = SpawnIndividualPartyMember(6, "wp_kreia");
				}
				if (GetIsObjectValid(oKreia)) {
					AurPostString("k_kreiatouch: Hiho let's talk to KreiaTch, please don't crash.", 5, 5, 5.0);
					AssignCommand(oKreia, ClearAllActions());
					AssignCommand(oKreia, ActionStartConversation(GetFirstPC(), "KreiaTch", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
				}
			}
		}
	}
}
