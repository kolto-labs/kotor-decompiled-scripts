#include "k_inc_utility"
#include "k_inc_generic"

int sub1(object objectParam1);

int sub1(object objectParam1) {
	return UT_GetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_03);
}

void main() {
	object oEntering = GetEnteringObject();
	if ((sub1(GetArea(OBJECT_SELF)) == 1) && (((GetTag(oEntering) == "kas24_pgener_01") || (GetTag(oEntering) == "kas24_poffice_01")) || (GetTag(oEntering) == "kas24_wraid"))) {
		DestroyObject(oEntering, 0.0, 1, 0.0);
	}
}
