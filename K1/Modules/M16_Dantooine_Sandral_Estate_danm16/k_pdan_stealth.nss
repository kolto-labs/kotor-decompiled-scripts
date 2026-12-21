#include "k_inc_dan"

void main() {
	if (HasNeverTriggered()) {
		AwardStealthXP(GetFirstPC());
	}
}
