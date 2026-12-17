#include "k_inc_debug"

void main() {
	Db_PostString("ADDING T3M4", 5, 5, 5.0);
	SetGlobalFadeIn(0.0, 0.5, 0.0, 0.0, 0.0);
	DestroyObject(GetObjectByTag("storet3m4", 0), 0.0, 1, 0.0);
}
