#include "k_inc_generic"

void main() {
	object oCaged_tukata;
	int int1 = 0;
	while ((int1 <= 6)) {
		oCaged_tukata = GetObjectByTag("caged_tukata", int1);
		if (GetIsObjectValid(oCaged_tukata)) {
			DelayCommand(0.5, ChangeToStandardFaction(oCaged_tukata, 1));
			DelayCommand(0.5, AssignCommand(oCaged_tukata, ActionAttack(GetPartyLeader(), 0)));
		}
		(int1++);
	}
	DelayCommand(0.6, ExecuteScript("a_force_combat", OBJECT_SELF, 0xFFFFFFFF));
}
