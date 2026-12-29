#include "k_inc_dan"

void main() {
	SetElisePlot(DROID_FINISHED);
	SignalEvent(GetObjectByTag("dan13_elise", 0), EventUserDefined(100));
	SignalEvent(GetObjectByTag("dan13_samnt", 0), EventUserDefined(100));
	SignalEvent(GetObjectByTag("dan13_c869", 0), EventUserDefined(100));
}
