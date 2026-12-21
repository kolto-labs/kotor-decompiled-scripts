#include "k_inc_kor35"

void SetState(int nValue) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, nValue);
}

int GetState() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {

	object oPC = GetFirstPC();

	if (GetEnteringObject() == oPC && !GetState() && GetGlobalBoolean("KOR_END_HOSTILE"))
		{
			SetEncounterActive(TRUE, OBJECT_SELF);

			SetState(TRUE);
		}
}
