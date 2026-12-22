#include "k_inc_kor35"

void main() {

	Patrol();

	SetGlobalNumber("KOR_START_FINAL", 1);
	SetGlobalFadeIn(1.0, 1.0);
	StartNewModule("korr_m39aa");
}
