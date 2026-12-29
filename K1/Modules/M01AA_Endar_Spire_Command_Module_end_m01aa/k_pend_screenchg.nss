#include "k_inc_end"

 void main() {
 	object oPC = GetFirstPC();
 	int int1 = GetTraskState();
 	int int3 = GetSubScreenID();
 	object object3 = GetTrask();
 	if (((int1 == TRASK_MUST_EQUIP) && (int3 == 1))) {
 		AssignCommand(object3, ActionWait(0.1));
 		AssignCommand(object3, ActionDoCommand(SignalEvent(GetTrask(), EventUserDefined(200))));
 	}
 	else {
 		if (((int1 == TRASK_MUST_MAP) && ((int3 == 5) || (int3 == 6)))) {
 			SetTraskState(TRASK_MAP_DONE);
 			AssignCommand(object3, ActionWait(0.1));
 			AssignCommand(object3, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", ""));
 		}
 		else {
 			if (((int1 == TRASK_MUST_MAP_02) && (int3 == 5))) {
 				SetTraskState(TRASK_NOTHING_02);
 			}
 		}
 	}
 }
