#include "k_inc_utility"

void sub4(int intParam1);
int sub1();

void sub4(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if ((((GetGlobalNumber("KOR_FINAL_TEST") == 4) || (GetGlobalNumber("KOR_FINAL_TEST") == 7)) && (!sub1())) && (GetEnteringObject() == oNPC)) {
		object oK36_way_endsith1 = GetObjectByTag("k36_way_endsith1", 0);
		object oK36_way_endsith2 = GetObjectByTag("k36_way_endsith2", 0);
		object oK36_way_endsith3 = GetObjectByTag("k36_way_endsith3", 0);
		location lLoc = GetLocation(oK36_way_endsith1);
		location lLoc2 = GetLocation(oK36_way_endsith2);
		location lLoc3 = GetLocation(oK36_way_endsith3);
		DelayCommand(0.5, UT_CreateObject(1, "kor36_endsith1", lLoc));
		DelayCommand(0.5, UT_CreateObject(1, "kor36_endsith2", lLoc2));
		DelayCommand(0.5, UT_CreateObject(1, "kor36_endsith3", lLoc3));
		DelayCommand(0.5, sub4(1));
		object oKor36_lashowe = GetObjectByTag("kor36_lashowe", 0);
		if (GetIsObjectValid(oKor36_lashowe)) {
			DestroyObject(oKor36_lashowe, 0.0, 1, 0.0);
		}
	}
}
