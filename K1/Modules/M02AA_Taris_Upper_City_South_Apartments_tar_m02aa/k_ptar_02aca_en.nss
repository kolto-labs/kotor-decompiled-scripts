#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if (GetIsPC(oEntering)) {
		StartNewModule("tar_m02ac", "tar02_sw02aca", "", "", "", "", "", "");
	}
}
