#include "k_inc_utility"

void main() {
	if (GetEncounterActive(GetObjectByTag("man28a_sel2", 0))) {
		SetEncounterActive(0, GetObjectByTag("man28a_sel1", 0));
		SetEncounterActive(0, GetObjectByTag("man28a_sel2", 0));
		CreateObject(1, "man28_inssel03", GetLocation(GetWaypointByTag("man_sel1")), 0);
		CreateObject(1, "man28_inssel02", GetLocation(GetWaypointByTag("man_sel1")), 0);
		CreateObject(1, "man28_inssel03", GetLocation(GetWaypointByTag("man_sel1")), 0);
		CreateObject(1, "man28_inssel03", GetLocation(GetWaypointByTag("man_sel2")), 0);
		CreateObject(1, "man28_inssel03", GetLocation(GetWaypointByTag("man_sel2")), 0);
		CreateObject(1, "man28_inssel04", GetLocation(GetWaypointByTag("man_sel2")), 0);
		CreateObject(1, "man28_inssel02", GetLocation(GetWaypointByTag("man_sel3")), 0);
		CreateObject(1, "man28_inssel02", GetLocation(GetWaypointByTag("man_sel3")), 0);
		CreateObject(1, "man28_inssel04", GetLocation(GetWaypointByTag("man_sel3")), 0);
		ActionPauseConversation();
		ActionWait(0.5);
		ActionResumeConversation();
	}
}
