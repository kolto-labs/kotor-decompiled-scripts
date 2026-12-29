#include "k_inc_end"

void main() {
	if (HasNeverTriggered()) {
		SetGlobalNumber("END_TRASK_DLG", 20);
		TalkTrask();
	}
}
