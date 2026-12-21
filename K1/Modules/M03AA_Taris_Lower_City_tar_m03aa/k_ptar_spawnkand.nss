#include "k_inc_utility"
#include "k_inc_debug"

void SpawnKandon() {
	object oKandon = CreateObject(1, "tar10_kandona001", GetLocation(GetObjectByTag("tar03_wpkandon", 0)), 0);
	if (((!GetIsObjectValid(oKandon)) || (!GetIsObjectValid(GetObjectByTag("tar03_wpkandon", 0))))) {
		Db_PostString("KANDON BAD", 5, 6, 5.0);
	}
	else {
		Db_PostString("KANDON GOOD", 5, 6, 5.0);
	}
	UT_NPC_InitConversation(GetTag(oKandon), "", OBJECT_INVALID);
}

void main() {
	object oEntering = GetEnteringObject();
	Db_PostString("SPAWNING KANDOR", 5, 5, 5.0);
	if ((((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && GetGlobalBoolean("Tar_GadonDead")) && (!GetGlobalBoolean("Tar_SwoopRace")))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
		DelayCommand(1.0, SpawnKandon());
	}
}
