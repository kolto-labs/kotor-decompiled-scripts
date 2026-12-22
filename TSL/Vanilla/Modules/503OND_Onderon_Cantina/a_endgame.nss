#include "k_inc_ai_old"

object sub1(string stringParam1, int intParam2) {
	string string1;
	if ((intParam2 == 0)) {
		string1 = ("sp_" + stringParam1);
	}
	else {
		string1 = (("sp_" + stringParam1) + IntToString(intParam2));
	}
	return CreateObject(1, stringParam1, GetLocation(GetObjectByTag(string1, 0)), 0);
}

void main() {
	int nParam1 = GetScriptParameter(1);
	int int3;
	object oAreaObject;
	object object2;
	effect efStun;
	switch (nParam1) {
		case 0:
			sub1("npc_col_tobin", 0);
			int3 = 1;
			while ((int3 <= 5)) {
				sub1("vaklu_troop", int3);
				(int3++);
			}
			break;
		case 1:
			oAreaObject = GetObjectByTag("col_tobin", 0);
			AssignCommand(oAreaObject, ActionMoveToObject(GetObjectByTag("wp_end_tobin", 0), 0, 1.0));
			oAreaObject = GetObjectByTag("vaklu_troop", 0);
			DelayCommand(1.0, AssignCommand(oAreaObject, ActionMoveToObject(GetObjectByTag("wp_vaklu_troop_end1", 0), 0, 1.0)));
			oAreaObject = GetObjectByTag("vaklu_troop", 1);
			DelayCommand(1.0, AssignCommand(oAreaObject, ActionMoveToObject(GetObjectByTag("wp_vaklu_troop_end2", 0), 0, 1.0)));
			oAreaObject = GetObjectByTag("vaklu_troop", 2);
			DelayCommand(2.0, AssignCommand(oAreaObject, ActionMoveToObject(GetObjectByTag("wp_vaklu_troop_end3", 0), 0, 1.0)));
			oAreaObject = GetObjectByTag("vaklu_troop", 3);
			DelayCommand(3.0, AssignCommand(oAreaObject, ActionMoveToObject(GetObjectByTag("wp_vaklu_troop_end4", 0), 0, 1.0)));
			oAreaObject = GetObjectByTag("vaklu_troop", 4);
			DelayCommand(3.0, AssignCommand(oAreaObject, ActionMoveToObject(GetObjectByTag("wp_vaklu_troop_end5", 0), 0, 1.0)));
			break;
		case 2:
			oAreaObject = GetObjectByTag("vaklu_troop", 0);
			int3 = 0;
			while ((int3 <= 4)) {
				object2 = GetObjectByTag("vaklu_troop", int3);
				efStun = EffectStunned();
				ApplyEffectToObject(0, efStun, object2, 3.0);
				(int3++);
			}
			ActionForceMoveToObject(GetObjectByTag("sw_exit", 0), 1, 1.0, 30.0);
			ActionDoCommand(SetCommandable(1, OBJECT_SELF));
			break;
		case 3:
			oAreaObject = GetObjectByTag("col_tobin", 0);
			AssignCommand(oAreaObject, ClearAllEffects());
			AssignCommand(oAreaObject, ClearAllActions());
			AssignCommand(oAreaObject, ActionForceMoveToObject(GetObjectByTag("From_502OND", 0), 1, 1.0, 30.0));
			ActionDoCommand(SetCommandable(1, OBJECT_SELF));
			break;
		case 4:
			int3 = 0;
			while ((int3 <= 4)) {
				object2 = GetObjectByTag("vaklu_troop", int3);
				AssignCommand(object2, ClearAllEffects());
				ChangeToStandardFaction(object2, 1);
				AssignCommand(object2, GN_OldDetermineCombatRound(OBJECT_INVALID));
				(int3++);
			}
			oAreaObject = GetObjectByTag("col_tobin", 0);
			AssignCommand(oAreaObject, ClearAllActions());
			ActionDoCommand(DestroyObject(oAreaObject, 0.0, 0, 0.0, 0));
			AssignCommand(oAreaObject, SetCommandable(0, OBJECT_SELF));
			ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0));
			SetCommandable(0, OBJECT_SELF);
			SetGlobalNumber("502OND_End_First", 2);
			SetGlobalNumber("503OND_Tobin_Battle", 1);
			break;
		case 5:
			oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
			while (GetIsObjectValid(oAreaObject)) {
				if ((GetStandardFaction(oAreaObject) == 1)) {
					ChangeToStandardFaction(oAreaObject, 5);
				}
				oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
			}
			break;
		case 6:
			oAreaObject = GetFirstObjectInArea(OBJECT_INVALID, 1);
			while (GetIsObjectValid(oAreaObject)) {
				if ((GetTag(oAreaObject) == "vaklu_troop")) {
					ChangeToStandardFaction(oAreaObject, 1);
				}
				oAreaObject = GetNextObjectInArea(OBJECT_INVALID, 1);
			}
			break;
		case 7:
			AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("sw_exit", 0), 0, 1.0));
			break;
		case 8:
			SetGlobalNumber("500OND_DarkSide_Iziz", 1);
			StartNewModule("512OND", "From_503OND", "", "", "", "", "", "");
			break;
		case 10:
			SetGlobalNumber("500OND_DarkSide_Iziz", 1);
			break;
	}
}
