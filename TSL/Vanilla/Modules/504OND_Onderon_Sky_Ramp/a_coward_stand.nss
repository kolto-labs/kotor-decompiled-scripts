#include "k_inc_ai_old"
#include "k_inc_utility"

void main() {
	object oVaklu_sergeant3;
	object oVa_troop_coward;
	oVaklu_sergeant3 = GetObjectByTag("vaklu_sergeant3", 0);
	int int1 = 0;
	while ((int1 <= 8)) {
		oVa_troop_coward = GetObjectByTag("va_troop_coward", int1);
		if (GetIsObjectValid(oVa_troop_coward)) {
			DelayCommand(0.2, ChangeToStandardFaction(oVa_troop_coward, 1));
			DelayCommand(0.2, AssignCommand(oVa_troop_coward, ActionAttack(GetFirstPC(), 0)));
		}
		(int1++);
	}
	DelayCommand(0.2, ChangeToStandardFaction(oVaklu_sergeant3, 1));
	DelayCommand(0.3, GN_OldDetermineCombatRound(OBJECT_INVALID));
	UT_DarkMed(GetPCSpeaker());
	ChangeToStandardFaction(GetObjectByTag("G_DARKJEDI04", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("SithAppren", 0), 1);
	ChangeToStandardFaction(GetObjectByTag("SithAppren", 1), 1);
}
