#include "k_inc_tat"

void main() {
	object oTat17_03narka_01 = GetObjectByTag("tat17_03narka_01", 0);
	object oTat17_03ugzak_01 = GetObjectByTag("tat17_03ugzak_01", 0);
	SetGlobalFadeIn(0.0, 3.0, 0.0, 0.0, 0.0);
	DestroyObject(oTat17_03narka_01, 0.0, 1, 0.0);
	DestroyObject(oTat17_03ugzak_01, 0.0, 1, 0.0);
	DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
}
