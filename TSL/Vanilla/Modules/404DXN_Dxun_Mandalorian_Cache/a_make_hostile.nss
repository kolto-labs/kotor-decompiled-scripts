#include "k_inc_utility"
#include "k_inc_ai_old"

void sub1(object objectParam1, int intParam2) {
	if ((intParam2 == 0)) {
		AurPostString("droid hostility", 5, 5, 5.0);
		ChangeToStandardFaction(objectParam1, 1);
	}
	else {
		if ((intParam2 == 2)) {
			ClearAllActions();
			GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
			AurPostString("Come follow, follow, follow, follow, follow, follow me!", 5, 3, 10.0);
			DelayCommand(5.0, AurPostString("Whither shall I follow, follow, follow? Whither shall I follow, follow thee?", 5, 5, 10.0));
			DelayCommand(10.0, AurPostString("To the redwood, to the redwood, to the redwood, redwood tree!", 5, 7, 10.0));
		}
		else {
			if ((intParam2 == 1)) {
				AurPostString("droids go insane, got no brain", 5, 5, 5.0);
				ChangeToStandardFaction(objectParam1, 6);
			}
		}
	}
}

void main() {
	object oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	float float1 = IntToFloat(nParam1);
	while (GetIsObjectValid(oAreaObject)) {
		if (((FindSubString(GetTag(oAreaObject), "utildroid") >= 0) && (oAreaObject != OBJECT_SELF))) {
			DelayCommand(float1, AssignCommand(oAreaObject, ActionDoCommand(sub1(oAreaObject, nParam2))));
			DelayCommand(float1, AssignCommand(oAreaObject, ActionDoCommand(GN_OldDetermineCombatRound(OBJECT_INVALID))));
		}
		oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
	}
	DelayCommand((float1 + 0.5), sub1(OBJECT_SELF, nParam2));
	DelayCommand((float1 + 0.5), GN_OldDetermineCombatRound(OBJECT_INVALID));
}
