#include "k_inc_utility"

void main() {
	location location1 = GetLocation(GetObjectByTag("wp_vornspawn", 0));
	location location3 = GetLocation(GetObjectByTag("tat_vorn_move", 0));
	UT_ActionPauseConversation(7.0);
	CreateObject(1, "vorn", location1, 0);
	DelayCommand(1.5, AssignCommand(GetObjectByTag("Vorn", 0), ActionMoveToLocation(location3, 0)));
}
