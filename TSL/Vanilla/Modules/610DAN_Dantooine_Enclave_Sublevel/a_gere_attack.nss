#include "k_inc_generic"

void main() {
	int int1;
	object oNpc_goon;
	int1 = 0;
	while ((int1 <= 3)) {
		oNpc_goon = GetObjectByTag("npc_goon", int1);
		if (GetIsObjectValid(oNpc_goon)) {
			DelayCommand(0.2, ChangeToStandardFaction(oNpc_goon, 1));
			DelayCommand(0.2, AssignCommand(oNpc_goon, ActionAttack(GetFirstPC(), 0)));
			DelayCommand(0.2, AssignCommand(oNpc_goon, ActionMoveToLocation(GetLocation(GetFirstPC()), 0)));
		}
		(int1++);
	}
	DelayCommand(0.2, AssignCommand(GetObjectByTag("npc_gerevick", 0), ActionMoveToLocation(GetLocation(GetFirstPC()), 0)));
	DelayCommand(0.3, ExecuteScript("a_force_combat", OBJECT_SELF, 0xFFFFFFFF));
}
