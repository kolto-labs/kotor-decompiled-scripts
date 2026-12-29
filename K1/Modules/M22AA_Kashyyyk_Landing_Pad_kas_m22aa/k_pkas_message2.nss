#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	if (GetIsPC(GetEnteringObject())) {
		UT_SpawnMessenger();
	}
}
