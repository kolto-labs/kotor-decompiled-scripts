#include "k_inc_utility"

void main() {
	SetGlobalFadeOut(0.0, 6.0, 0.0, 0.0, 0.0);
	BarkString(OBJECT_INVALID, 36844);
	DelayCommand(4.0, StartNewModule("tar_m03af", "", "", "", "", "", "", ""));
}
