#include "k_inc_utility"

void main() {
	object oSaulkarath402 = GetObjectByTag("saulkarath402", 0);
	object oCarth = GetObjectByTag("carth", 0);
	location location1 = GetLocation(GetObjectByTag("lev_carth_move_wp", 0));
	UT_ActionPauseConversation(2.6);
	AssignCommand(oCarth, ActionMoveToLocation(location1, 0));
	DelayCommand(2.0, AssignCommand(oCarth, ActionPlayAnimation(29, 0.1, 40.0)));
}
