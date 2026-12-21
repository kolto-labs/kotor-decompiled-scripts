#include "k_inc_glob_party"

void RestorePlayerAndParty() {
	SwitchPlayerCharacter(0xFFFFFFFF);
	int nFirstCompanion = GetGlobalNumber("204_B4D4_PARTY_1");
	int nSecondCompanion = GetGlobalNumber("204_B4D4_PARTY_2");
	SetPlayerParty(nFirstCompanion, nSecondCompanion);
}

void main() {
	int nDatapadAction = GetScriptParameter(1);
	if ((nDatapadAction == 1)) {
		CreateItemOnObject("czerkadatapad", GetPCSpeaker(), 1, 0);
	}
	else {
		if ((nDatapadAction == 2)) {
			if (GetIsXBox()) {
				DestroyObject(GetItemPossessedBy(GetPCSpeaker(), "CzerkaDatapad"), 0.0, 0, 0.0, 0);
				SetGlobalNumber("203TEL_Habat", 12);
				SetGlobalNumber("203TEL_B-4D4_PC", 0);
				SetGlobalNumber("203TEL_T1N1_Done", 2);
				SetGlobalFadeIn(0.7, 0.2, 0.0, 0.0, 0.0);
				SetGlobalBoolean("203TEL_Mainframe_Seal", 1);
				DelayCommand(0.5, RestorePlayerAndParty());
				RemoveAvailableNPC(1);
				DelayCommand(1.0, AssignCommand(GetObjectByTag("203_Habat", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			}
			else {
				DestroyObject(GetItemPossessedBy(GetPCSpeaker(), "CzerkaDatapad"), 0.0, 0, 0.0, 0);
				SetGlobalNumber("203TEL_Habat", 12);
				SetGlobalNumber("203TEL_B-4D4_PC", 0);
				SetGlobalNumber("203TEL_T1N1_Done", 2);
				SetGlobalFadeIn(0.7, 0.2, 0.0, 0.0, 0.0);
				SetGlobalBoolean("203TEL_Mainframe_Seal", 1);
				RemoveAvailableNPC(1);
				RestorePlayerAndParty();
			}
		}
	}
}
