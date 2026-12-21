#include "k_inc_debug"

void main() {
	SetGlobalFadeOut(0.1, 1.0, 0.0, 0.0, 0.0);
	object oNearestSta_bastila = GetNearestObjectByTag("sta_bastila", OBJECT_SELF, 1);
	if (GetIsObjectValid(oNearestSta_bastila)) {
		DestroyObject(oNearestSta_bastila, 0.0, 1, 0.0);
	}
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(0.5, StartNewModule("STUNT_56a", "", "56", "", "", "", "", ""));
	Db_PostString("GAME OVER", 10, 10, 5.0);
	DelayCommand(1.0, DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
}
