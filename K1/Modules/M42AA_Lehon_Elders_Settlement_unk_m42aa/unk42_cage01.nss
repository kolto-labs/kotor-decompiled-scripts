#include "k_inc_utility"

void main() {
	if ((GetGlobalBoolean("UNK_REDHOSTILE") == 1)) {
		if ((GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "unk42_key")) == 1)) {
			ActionPlayAnimation(202, 1.0, 1.0);
			DestroyObject(GetObjectByTag("cage1f", 0), 0.0, 1, 0.0);
			UT_SetPlotBooleanFlag(GetObjectByTag("unk42_breed01", 0), 3, 1);
			if ((GetGlobalBoolean("UNK_TEMP8") == 1)) {
				ChangeToStandardFaction(GetObjectByTag("unk42_breed01", 0), 3);
			}
			else {
				if ((GetGlobalBoolean("UNK_TEMP7") == 1)) {
					AssignCommand(GetObjectByTag("unk42_breed01", 0), ActionStartConversation(GetPartyMemberByIndex(0), "", 0, 0, 0, "", "", "", "", "", ""));
				}
				else {
					SetGlobalBoolean("UNK_TEMP7", 1);
					AssignCommand(GetObjectByTag("unk42_breed01", 0), ActionStartConversation(GetPartyMemberByIndex(0), "unk42_breedx", 0, 0, 0, "", "", "", "", "", ""));
				}
			}
		}
		else {
			BarkString(OBJECT_INVALID, 42423);
		}
	}
	else {
		BarkString(OBJECT_INVALID, 42423);
	}
}
