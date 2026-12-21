#include "k_inc_dan_train"

void StartTraining()
{
}

void main() {
	SetGlobalBoolean("DAN_CORT_START", TRUE);
	SignalEvent(GetObjectByTag("dan13_zhar", 0), EventUserDefined(50));
	StartTraining();
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
}
