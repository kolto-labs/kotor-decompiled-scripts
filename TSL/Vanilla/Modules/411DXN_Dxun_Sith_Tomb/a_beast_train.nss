#include "k_inc_ai_old"

void main() {
	int nParam1 = GetScriptParameter(1);
	object object1;
	object oSp_c_boma22;
	int int3;
	location location1;
	object oShapeObject;
	switch (nParam1) {
		case 0:
			location1 = GetLocation(GetObjectByTag("wp_train_move", 0));
			oShapeObject = GetFirstObjectInShape(4, 15.0, location1, 0, 1, [0.0,0.0,0.0]);
			while (GetIsObjectValid(oShapeObject)) {
				if ((!GetIsPC(oShapeObject))) {
					SetLocalBoolean(oShapeObject, 45, 1);
					ChangeToStandardFaction(oShapeObject, 5);
				}
				oShapeObject = GetNextObjectInShape(4, 15.0, location1, 0, 1, [0.0,0.0,0.0]);
			}
			break;
		case 1:
			location1 = GetLocation(GetObjectByTag("wp_train_move", 0));
			oShapeObject = GetFirstObjectInShape(4, 15.0, location1, 0, 1, [0.0,0.0,0.0]);
			while (GetIsObjectValid(oShapeObject)) {
				if ((!GetIsPC(oShapeObject))) {
					if (((GetTag(oShapeObject) != "troop_beast_1") && (GetTag(oShapeObject) != "troop_beast_2"))) {
						AssignCommand(oShapeObject, ClearAllActions());
						DelayCommand(0.1, AssignCommand(oShapeObject, ActionMoveToObject(GetObjectByTag("wp_train_move2", 0), 1, 1.0)));
					}
				}
				oShapeObject = GetNextObjectInShape(4, 15.0, location1, 0, 1, [0.0,0.0,0.0]);
			}
			break;
		case 2:
			location1 = GetLocation(GetObjectByTag("wp_train_move", 0));
			oSp_c_boma22 = GetObjectByTag("sp_c_boma22", 0);
			oShapeObject = GetFirstObjectInShape(4, 15.0, location1, 0, 1, [0.0,0.0,0.0]);
			while (GetIsObjectValid(oShapeObject)) {
				if ((!GetIsPC(oShapeObject))) {
					if (GetLocalBoolean(oShapeObject, 45)) {
						AssignCommand(oShapeObject, ClearAllActions());
						ChangeToStandardFaction(oShapeObject, 1);
						AssignCommand(oShapeObject, GN_OldDetermineCombatRound(OBJECT_INVALID));
						DelayCommand(0.1, AssignCommand(oShapeObject, ActionForceMoveToObject(oSp_c_boma22, 1, 1.0, 30.0)));
					}
				}
				oShapeObject = GetNextObjectInShape(4, 15.0, location1, 0, 1, [0.0,0.0,0.0]);
			}
			break;
		case 5:
			{
				int int11 = 0;
				while ((int11 < 3)) {
				{
					object oBoma_train = GetObjectByTag("boma_train", int11);
					AssignCommand(oBoma_train, ActionPlayAnimation(107, 1.0, 1.0));
					DelayCommand(3.0, AssignCommand(oBoma_train, ActionPlayAnimation(107, 1.0, 1.0)));
				}
					(int11++);
				}
			}
			break;
	}
}
