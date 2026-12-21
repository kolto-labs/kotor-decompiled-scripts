#include "k_inc_generic"

void main() {
	int int1 = 1;
	object object1 = GetObjectByTag(("bp_calo_ambush" + IntToString(int1)), 0);
	object oBp_calo_ambush_2 = GetObjectByTag("bp_calo_ambush_2", 0);
	while ((GetIsObjectValid(object1) || (int1 < 5))) {
		if (GetIsObjectValid(object1)) {
			ChangeToStandardFaction(object1, 1);
			if (((int1 == 1) || (int1 == 3))) {
				DelayCommand(0.4, AssignCommand(object1, ClearAllActions()));
				DelayCommand(0.5, AssignCommand(object1, ActionAttack(GetFirstPC(), 1)));
			}
			else {
				DelayCommand(1.4, AssignCommand(object1, ClearAllActions()));
				DelayCommand(1.5, AssignCommand(object1, ActionAttack(GetPartyMemberByIndex(0), 0)));
			}
		}
		(int1++);
		object1 = GetObjectByTag(("bp_calo_ambush" + IntToString(int1)), 0);
	}
	ChangeToStandardFaction(oBp_calo_ambush_2, 1);
	DelayCommand(2.4, AssignCommand(oBp_calo_ambush_2, ClearAllActions()));
	DelayCommand(2.5, AssignCommand(oBp_calo_ambush_2, ActionAttack(GetPartyMemberByIndex(0), 0)));
}
