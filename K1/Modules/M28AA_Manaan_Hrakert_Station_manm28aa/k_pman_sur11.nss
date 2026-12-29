// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	UT_DarkSml(GetFirstPC());
 	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
 	CreateObject(64, "g_tresmilhig006", GetLocation(GetObjectByTag("man28_wimp", 0)), 0);
 	CreateObject(64, "man28_deadsur", GetLocation(GetObjectByTag("wp_body01", 0)), 0);
 	DelayCommand(0.1, SetGlobalFadeIn(0.0, 4.0, 0.0, 0.0, 0.0));
 	DestroyObject(GetObjectByTag("man28_wimp", 0), 0.0, 1, 0.0);
 	DelayCommand(0.1, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
 }
