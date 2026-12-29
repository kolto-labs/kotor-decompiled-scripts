#include "k_inc_utility"
#include "k_inc_debug"

void sub2(object objectParam1);

void sub2(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oPC = GetFirstPC();
	if (oPC == OBJECT_INVALID) {
		Db_PostString("BAD PC", 5, 5, 5.0);
	}
	sub2(GetObjectByTag("bountyhunt022", 0));
	sub2(GetObjectByTag("bountyhunt023", 0));
	sub2(GetObjectByTag("bulliedmer021", 0));
	ChangeToStandardFaction(GetObjectByTag("bountyhunt022", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("bountyhunt023", 0), 1);
	AssignCommand(GetObjectByTag("bountyhunt022", 0), ActionAttack(oPC, 0));
	AssignCommand(GetObjectByTag("bountyhunt023", 0), ActionAttack(oPC, 0));
}
