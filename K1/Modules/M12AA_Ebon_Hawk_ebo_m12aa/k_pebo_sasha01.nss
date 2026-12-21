#include "k_inc_utility"

void main() {
	RemoveJournalQuestEntry("ebo_supplies");
	UT_DarkMed(GetFirstPC());
	SetGlobalNumber("EBO_SASHA_PLOT", 3);
	SetGlobalNumber("Ebo_Sasha_State", 99);
	object oSashaExit = GetObjectByTag("SashaExit", 0);
	ActionForceMoveToObject(oSashaExit, 1, 1.0, 30.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
}
