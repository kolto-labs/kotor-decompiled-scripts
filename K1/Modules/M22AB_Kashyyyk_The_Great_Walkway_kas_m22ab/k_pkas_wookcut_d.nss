#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	object oKas22_kinrath_01 = GetObjectByTag("kas22_kinrath_01", 0);
	object oKas22_kinrath_02 = GetObjectByTag("kas22_kinrath_02", 0);
	object oKas22_kinrath_03 = GetObjectByTag("kas22_kinrath_03", 0);
	SetPlotFlag(oKas22_kinrath_01, 0);
	SetPlotFlag(oKas22_kinrath_02, 0);
	SetPlotFlag(oKas22_kinrath_03, 0);
	ChangeToStandardFaction(oKas22_kinrath_01, 1);
	ChangeToStandardFaction(oKas22_kinrath_02, 1);
	ChangeToStandardFaction(oKas22_kinrath_03, 1);
	SetChorrawlFightLocal(1, OBJECT_SELF);
	DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
}
