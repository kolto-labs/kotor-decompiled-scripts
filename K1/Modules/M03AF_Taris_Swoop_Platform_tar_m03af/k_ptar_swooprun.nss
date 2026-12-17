#include "k_inc_utility"

void main() {
	SetGlobalNumber("TAR_SWOOP_ACCEL", (GetGlobalNumber("TAR_SWOOP_ACCEL") + 1));
	DelayCommand(0.1, StartNewModule("tar_m03mg", "", "", "", "", "", "", ""));
}
