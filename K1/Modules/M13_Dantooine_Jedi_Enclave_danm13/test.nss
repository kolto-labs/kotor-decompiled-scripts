#include "k_inc_dan"

void main() {
	if ((GetIsPC(GetEnteringObject()) && HasNeverTriggered())) {
		AddMultiClass(3, GetFirstPC());
	}
}
