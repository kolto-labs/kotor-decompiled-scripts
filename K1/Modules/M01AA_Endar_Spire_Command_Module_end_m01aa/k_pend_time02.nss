#include "k_inc_end"

void main() {
	object object1 = OBJECT_SELF;
	SetTraskState(TRASK_TARGET_DONE);
	if ((GetTraskWillInitiate() == 0)) {
		SetTraskWillInitiate(1);
		DelayCommand(20.0, SignalEvent(object1, EventUserDefined(110)));
	}
}
