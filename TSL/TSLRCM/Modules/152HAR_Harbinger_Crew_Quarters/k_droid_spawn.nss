#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_treasure"

void main() {
	DelayCommand(0.1, ClearAllActions());
	DelayCommand(0.4, GN_ResetDroidDeactivationState(OBJECT_SELF));
}
