// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	if ((IsObjectPartyMember(GetEnteringObject()) && (GetManaanMainPlotVariable() == PLOT_HARVEST_STOPPED)) && HasNeverTriggered()) {
 		AssignCommand(GetObjectByTag("man28_safe", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", ""));
 	}
 }
