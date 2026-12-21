#include "k_inc_debug"
#include "k_inc_tar_scene"
#include "k_inc_gen_early"

void main() {
	object oPC = GetFirstPC();
	if ((oPC == OBJECT_INVALID)) {
		Db_PostString("BAD PC", 5, 5, 5.0);
	}
	TAR_SetActorForCleanup(GetObjectByTag("bountyhunt022", 0));
	TAR_SetActorForCleanup(GetObjectByTag("bountyhunt023", 0));
	TAR_SetActorForCleanup(GetObjectByTag("bulliedmerc021", 0));
	ChangeToStandardFaction(GetObjectByTag("bountyhunt022", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("bountyhunt023", 0), 1);
	DelayCommand(1.0, AssignCommand(GetObjectByTag("bountyhunt022", 0), GN_DetermineCombatRound(OBJECT_INVALID)));
	DelayCommand(1.0, AssignCommand(GetObjectByTag("bountyhunt023", 0), GN_DetermineCombatRound(OBJECT_INVALID)));
}
