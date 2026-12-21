#include "k_inc_dan"

void main() {
	if ((GetUserDefinedEventNumber() == 1007)) {
		if (HasNeverTriggered()) {
			GiveXPToCreature(GetFirstPC(), 400);
		}
	}
}
