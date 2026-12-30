#include "k_inc_glob_party"

// Prototypes
void sub4();
void sub2();

void sub4() {
	effect effect1 = EffectCutSceneParalyze();
	object oNPC = GetPartyMemberByIndex(0);
	ApplyEffectToObject(1, effect1, oNPC, 4.0);
	StartNewModule("410DXN", "From_403DXN", "", "", "", "", "", "");
}

void sub2() {
	AurPostString("a_to_tomb: Clear Spawnins", 15, 21, 10.0);
	int int1;
	int int2 = GetIsXBox();
	string string1;
	object object1;
	int1 = 0;
	while (int1 < 12) {
		string1 = GetNPCTag(int1);
		object1 = GetObjectByTag(string1, 0);
		if (GetIsObjectValid(object1)) {
			DestroyObject(object1, 0.0, int2, 0.0, 0);
		}
		(int1++);
	}
	object oRemote = GetObjectByTag("remote", 0);
	if (GetIsObjectValid(oRemote)) {
		DestroyObject(oRemote, 0.0, int2, 0.0, 0);
	}
}

void main() {
	int nParam1 = GetScriptParameter(1);
	if (nParam1 == 1) {
		SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
		int nGlobal = GetGlobalNumber("403DXN_PARTY2_NPC1");
		int nGlobal2 = GetGlobalNumber("403DXN_PARTY2_NPC2");
		int nGlobal3 = GetGlobalNumber("403DXN_PARTY2_NPC3");
		int int9 = 0;
		int9 = 0;
		while (int9 < 12) {
			if (((int9 != nGlobal) && (int9 != nGlobal2)) && (int9 != nGlobal3)) {
				SetNPCSelectability(int9, 0);
			}
			(int9++);
		}
		ClearPlayerParty();
		sub2();
	}
	else {
		if (nParam1 == 2) {
			DelayCommand(1.0, sub4());
		}
	}
}
