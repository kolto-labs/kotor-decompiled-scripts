#include "k_inc_debug"

void main() {
	SetGlobalFadeOut(0.1, 1.0, 0.0, 0.0, 0.0);
	SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(0.5, StartNewModule("STUNT_54a", "", "54", "", "", "", "", ""));
	Db_PostString("GAME OVER", 10, 10, 5.0);
	DelayCommand(1.0, DestroyObject(OBJECT_SELF, 0.0, 1, 0.0));
}
