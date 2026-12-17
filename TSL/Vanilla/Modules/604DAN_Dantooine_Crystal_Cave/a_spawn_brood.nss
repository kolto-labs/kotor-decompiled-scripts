#include "k_inc_fab"

void main() {
	object oTr_kreia_crystal = GetObjectByTag("tr_kreia_crystal", 0);
	object oKinrath_hatch;
	int int1;
	if (((!GetLocalBoolean(oTr_kreia_crystal, 50)) && (GetJournalEntry("cavecrawl") <= 10))) {
		SetLocalBoolean(oTr_kreia_crystal, 50, 1);
		int1 = 0;
		while ((int1 <= 8)) {
			oKinrath_hatch = GetObjectByTag("kinrath_hatch", int1);
			if ((!GetIsObjectValid(oKinrath_hatch))) {
				FAB_Spawn("kinrath_hatch", int1);
			}
			(int1++);
		}
		if (((GetJournalEntry("cavecrawl") == 10) && (!GetLocalBoolean(oTr_kreia_crystal, 51)))) {
			SetLocalBoolean(oTr_kreia_crystal, 51, 1);
			FAB_Spawn("g_kinrath_mom", 0);
			DelayCommand(0.5, AssignCommand(oTr_kreia_crystal, ActionStartConversation(GetFirstPC(), "brood", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
		}
		else {
			if (((!GetLocalBoolean(oTr_kreia_crystal, 52)) && (GetJournalEntry("cavecrawl") != 10))) {
				SetLocalBoolean(oTr_kreia_crystal, 52, 1);
				DelayCommand(0.5, AssignCommand(oTr_kreia_crystal, ActionStartConversation(GetFirstPC(), "brood", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			}
			else {
				int1 = 0;
				while ((int1 <= 8)) {
					oKinrath_hatch = GetObjectByTag("kinrath_hatch", int1);
					if (GetIsObjectValid(oKinrath_hatch)) {
						ChangeToStandardFaction(oKinrath_hatch, 1);
					}
					(int1++);
				}
			}
		}
	}
}
