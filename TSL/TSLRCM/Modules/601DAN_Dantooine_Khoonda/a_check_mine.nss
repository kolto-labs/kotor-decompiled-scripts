void main() {
	if (((GetGlobalNumber("601DAN_Azkul") == 1) || (GetGlobalNumber("601DAN_Azkul") == 2)) && (GetGlobalNumber("601DAN_Battle_Mili") == 0)) {
		float float1 = 12.0;
		location lLoc = GetLocation(GetObjectByTag("WP_mine_east", 0));
		location lLoc2 = GetLocation(GetObjectByTag("WP_mine_west", 0));
		int int4 = 0;
		int int5 = 32767;
		int nGlobal = GetGlobalNumber("601DAN_Mines_West");
		int nGlobal2 = GetGlobalNumber("601DAN_Mines_East");
		int nGlobal3 = GetGlobalNumber("601DAN_Mines_East");
		int int12 = 0;
		object oShapeObject = GetFirstObjectInShape(4, float1, lLoc, int4, int5, [0.0,0.0,0.0]);
		while (GetIsObjectValid(oShapeObject)) {
			if ((GetObjectType(oShapeObject) == 4) && (GetTrapBaseType(oShapeObject) != (-1))) {
				(int12++);
			}
			oShapeObject = GetNextObjectInShape(4, float1, lLoc, int4, int5, [0.0,0.0,0.0]);
		}
		SetGlobalNumber("601DAN_Mines_East", int12);
		AurPostString(("Num East Mines: " + IntToString(int12)), 5, 20, 10.0);
		if ((int12 == 10) && (int12 > nGlobal2)) {
			AssignCommand(GetObjectByTag("MineCheckE", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
		nGlobal3 = GetGlobalNumber("601DAN_Mines_West");
		int12 = 0;
		oShapeObject = GetFirstObjectInShape(4, float1, lLoc2, int4, int5, [0.0,0.0,0.0]);
		while (GetIsObjectValid(oShapeObject)) {
			if ((GetObjectType(oShapeObject) == 4) && (GetTrapBaseType(oShapeObject) != (-1))) {
				(int12++);
			}
			oShapeObject = GetNextObjectInShape(4, float1, lLoc2, int4, int5, [0.0,0.0,0.0]);
		}
		SetGlobalNumber("601DAN_Mines_West", int12);
		AurPostString(("Num West Mines: " + IntToString(int12)), 5, 21, 10.0);
		if ((int12 == 10) && (int12 > nGlobal)) {
			AssignCommand(GetObjectByTag("MineCheckW", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
		}
	}
}
