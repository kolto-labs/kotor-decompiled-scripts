#include "k_inc_glob_party"

// Prototypes
void TravelToFreedonNaddTomb();
void ClearSpawnedCompanions();

void TravelToFreedonNaddTomb() {
	effect eParalyze = EffectCutSceneParalyze();
	object oLeader = GetPartyMemberByIndex(0);
	ApplyEffectToObject(1, eParalyze, oLeader, 4.0);
	StartNewModule("410DXN", "From_403DXN", "", "", "", "", "", "");
}
void ClearSpawnedCompanions() {
	AurPostString("a_to_tomb: Clear Spawnins", 15, 21, 10.0);
	int nNPC;
	int bIsXbox = GetIsXBox();
	string sCompanionTag;
	object oCompanion;
	nNPC = 0;
	while ((nNPC < 12)) {
		sCompanionTag = GetNPCTag(nNPC);
		oCompanion = GetObjectByTag(sCompanionTag, 0);
		if (GetIsObjectValid(oCompanion)) {
			DestroyObject(oCompanion, 0.0, bIsXbox, 0.0, 0);
		}
		(nNPC++);
	}
	object oRemote = GetObjectByTag("remote", 0);
	if (GetIsObjectValid(oRemote)) {
		DestroyObject(oRemote, 0.0, bIsXbox, 0.0, 0);
	}
}

void main() {
	int nTransition = GetScriptParameter(1);
	if ((nTransition == 1)) {
		SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
		int nFirstCompanion = GetGlobalNumber("403DXN_PARTY2_NPC1");
		int nSecondCompanion = GetGlobalNumber("403DXN_PARTY2_NPC2");
		int nThirdCompanion = GetGlobalNumber("403DXN_PARTY2_NPC3");
		int nNPC = 0;
		nNPC = 0;
		while ((nNPC < 12)) {
			if ((((nNPC != nFirstCompanion) && (nNPC != nSecondCompanion)) && (nNPC != nThirdCompanion))) {
				SetNPCSelectability(nNPC, 0);
			}
			(nNPC++);
		}
		ClearPlayerParty();
		ClearSpawnedCompanions();
	}
	else {
		if ((nTransition == 2)) {
			DelayCommand(1.0, TravelToFreedonNaddTomb());
		}
	}
}
