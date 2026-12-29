void main() {
	if (GetEnteringObject() == GetFirstPC()) {
		int int1 = 1;
		int int2 = 0;
		string string1 = "g_assassindrd01";
		object oTarget = GetObjectByTag(string1, int2);
		object oPrisonroomdr = GetObjectByTag("prisonroomdr", 0);
		while (oTarget != OBJECT_INVALID) {
			if (GetIsObjectValid(oTarget)) {
				if (GetReputation(oTarget, GetFirstPC()) <= 10) {
					SetLocalBoolean(oPrisonroomdr, 30, 0);
					int1 = 0;
					break;
				}
			}
			else {
				AurPostString("Droid not valid", 5, 7, 3.0);
			}
			(int2++);
			oTarget = GetObjectByTag(string1, int2);
		}
		if (int1 == 1) {
			if (GetLocked(oPrisonroomdr) == TRUE) {
				AssignCommand(oPrisonroomdr, ClearAllEffects());
				SetLocked(oPrisonroomdr, 0);
			}
		}
	}
}
