#include "k_inc_utility"

void main() {
	RemoveJournalQuestEntry("ebo_supplies");
	SetGlobalNumber("Ebo_Sasha_State", 99);
	SetGlobalNumber("EBO_LURARKA", 5);
	UT_LightMed(GetFirstPC());
	UT_ExitArea(1);
	object oSasha = GetObjectByTag("sasha", 0);
	AssignCommand(oSasha, UT_ExitArea(1));
}
