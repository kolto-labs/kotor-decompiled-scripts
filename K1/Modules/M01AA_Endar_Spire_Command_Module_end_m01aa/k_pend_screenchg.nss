#include "k_inc_end"

void main() {
	object oPC = GetFirstPC();
	int nTraskState = GetTraskState();
	int nScreen = GetSubScreenID();
	object oTrask = GetTrask();
	if (((nTraskState == TRASK_MUST_EQUIP) && (nScreen == 1))) {
		AssignCommand(oTrask, ActionWait(0.1));
		AssignCommand(oTrask, ActionDoCommand(SignalEvent(GetTrask(), EventUserDefined(200))));
	}
	else {
		if (((nTraskState == TRASK_MUST_MAP) && ((nScreen == 5) || (nScreen == 6)))) {
			SetTraskState(TRASK_MAP_DONE);
			AssignCommand(oTrask, ActionWait(0.1));
			AssignCommand(oTrask, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", ""));
		}
		else {
			if (((nTraskState == TRASK_MUST_MAP_02) && (nScreen == 5))) {
				SetTraskState(TRASK_NOTHING_02);
			}
		}
	}
 }
