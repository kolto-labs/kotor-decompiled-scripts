#include "k_inc_debug"
#include "k_inc_tat"

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {
	int nGlobal = GetGlobalNumber("Mis_MissionTalk");
	int int3 = sub1();
	Db_PostString(((("Mis_MissionTalk = " + IntToString(nGlobal)) + " Griff Spawn = ") + IntToString(sub1())), 5, 5, 1.0);
}
