#include "k_inc_dan"

// Globals

	string stringGLOB_8 = "dan_train_store";

void sub1();

void sub1() {
}

void main() {
	SetGlobalBoolean("DAN_CORT_START", 1);
	SignalEvent(GetObjectByTag("dan13_zhar", 0), EventUserDefined(50));
	sub1();
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
}
