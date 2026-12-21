#include "k_inc_debug"
#include "k_inc_tar"

void main() {
	object oPC = GetFirstPC();
	if ((oPC == OBJECT_INVALID)) {
		Db_PostString("BAD PC", 5, 5, 5.0);
	}
	TAR_MarkForCleanup(GetObjectByTag("bountyhunt022", 0));
	TAR_MarkForCleanup(GetObjectByTag("bountyhunt023", 0));
	TAR_MarkForCleanup(GetObjectByTag("bulliedmer021", 0));
	ChangeToStandardFaction(GetObjectByTag("bountyhunt022", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("bountyhunt023", 0), 1);
	AssignCommand(GetObjectByTag("bountyhunt022", 0), ActionAttack(oPC, 0));
	AssignCommand(GetObjectByTag("bountyhunt023", 0), ActionAttack(oPC, 0));
}
