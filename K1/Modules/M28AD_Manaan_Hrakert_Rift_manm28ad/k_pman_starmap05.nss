// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	int int1 = GetUserDefinedEventNumber();
 	switch (int1) {
 		case 10:
 			ActionPlayAnimation(200, 1.0, 0.0);
 			ActionPlayAnimation(UT_StarMap3GetLoopAnim(GetGlobalNumber("K_STAR_MAP")), 1.0, 0.0);
 			ActionDoCommand(SignalEvent(GetObjectByTag("man28_starmapobj", 0), EventUserDefined(0)));
 			break;
 		case 20:
 			ActionDoCommand(SignalEvent(GetObjectByTag("man28_starmapobj", 0), EventUserDefined(0)));
 			break;
 	}
 }
