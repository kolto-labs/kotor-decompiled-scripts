#include "k_inc_disguise"

// Prototypes
void sub2();

void sub2() {
	StartNewModule("303NAR", "FROM_VISQUIS_304NAR", "", "", "", "", "", "");
}

void main() {
	SetPlayerRestrictMode(0);
	SetGlobalBoolean("G_PER_In_Space_Suit", 0);
	NoClicksFor(1.5);
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(1.0, RemoveDisguises());
	SwitchPlayerCharacter((-1));
	SetGlobalNumber("304NAR_Visquis_Meet", 1);
	DelayCommand(2.0, sub2());
}
