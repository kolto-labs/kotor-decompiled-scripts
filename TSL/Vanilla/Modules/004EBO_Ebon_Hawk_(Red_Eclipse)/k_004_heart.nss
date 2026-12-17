#include "k_inc_revive"

void LeaveModule(string sModule, string sWaypoint) {
	SetSoloMode(0);
	SetPartyLeader(0xFFFFFFFF);
	DelayCommand(0.2, StartNewModule(sModule, sWaypoint, "", "", "", "", "", ""));
}

void main() {
	switch (GetUserDefinedEventNumber()) {
		case 1:
			AurPostString("INSIDE EVENT CODE", 15, 15, 10.0);
			RevivePartyMembers();
			if (((GetGlobalNumber("301NAR_T3_Sold") > 0) && (GetGlobalNumber("303NAR_T3_Mission") == 0))) {
				DelayCommand(2.0, LeaveModule("301nar", "WP_from_ebonhawk"));
			}
			else {
				DelayCommand(2.0, LeaveModule("003ebo", "WP_from_outside"));
			}
			break;
	}
}
