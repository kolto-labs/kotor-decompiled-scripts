#include "k_inc_utility"

void main() {
	object oWP_GRAN_01 = GetWaypointByTag("WP_GRAN_01");
	object oWP_ZHUG_01 = GetWaypointByTag("WP_ZHUG_01");
	object oWP_ZHUG_02 = GetWaypointByTag("WP_ZHUG_02");
	CreateObject(1, "n_gran001", GetLocation(oWP_GRAN_01), 0);
	CreateObject(1, "n_zhug002", GetLocation(oWP_ZHUG_01), 0);
	CreateObject(1, "n_zhug003", GetLocation(oWP_ZHUG_02), 0);
	object oGran = GetObjectByTag("Gran", 0);
	if (GetIsObjectValid(oGran)) {
		AssignCommand(oGran, ClearAllActions());
		DelayCommand(0.3, AssignCommand(oGran, ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
	}
}
