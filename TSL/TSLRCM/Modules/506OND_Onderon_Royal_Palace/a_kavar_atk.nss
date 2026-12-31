#include "k_inc_generic"

void main() {
	object oKavar = GetObjectByTag("kavar", 0);
	AssignCommand(oKavar, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0));
	DelayCommand(0.2, SetMinOneHP(oKavar, 1));
	DelayCommand(0.2, ChangeToStandardFaction(oKavar, 1));
	DelayCommand(0.3, GN_DetermineCombatRound(OBJECT_INVALID));
	DelayCommand(0.5, AssignCommand(oKavar, ActionAttack(GetFirstPC(), 0)));
}
