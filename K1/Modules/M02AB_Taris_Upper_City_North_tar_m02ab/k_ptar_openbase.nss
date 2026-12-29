#include "k_inc_utility"

int GetParty(object oParty) {

	string sTag = GetTag(oParty);

	if (!GetIsObjectValid(oParty)) {
		return (-1);
	}
	if (sTag == "bastila") {
		return 0;
	}
	if (sTag == "cand") {
		return 1;
	}
	if (sTag == "carth") {
		return 2;
	}
	if (sTag == "hk47") {
		return 3;
	}
	if (sTag == "jolee") {
		return 4;
	}
	if (sTag == "juhani") {
		return 5;
	}
	if (sTag == "mission") {
		return 6;
	}
	if (sTag == "t3m4") {
		return 7;
	}
	if (sTag == "zaalbar") {
		return 8;
	}
	return (-1);
}

void main() {

	object oEntering = GetEnteringObject();
	object oHelper = GetObjectByTag("tar02_drdtalker", 0);

	if (GetIsPC(oEntering) && GetParty(oEntering) == 7 && !UT_GetTalkedToBooleanFlag(OBJECT_SELF))
		{
			UT_SetTalkedToBooleanFlag(OBJECT_SELF, TRUE);

			AssignCommand(oHelper, ActionStartConversation(oHelper, "tar02_base_dlg", FALSE, CONVERSATION_TYPE_CINEMATIC, FALSE));

			object oDoor = GetObjectByTag("tar02_sithdoor", 0);

			if (GetIsObjectValid(oDoor))
				{
					AssignCommand(oDoor, ActionUnlockObject(oDoor));
				}
		}
}
