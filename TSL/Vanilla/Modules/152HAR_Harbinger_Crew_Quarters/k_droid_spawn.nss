#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_treas_k2"

void main() {
	DelayCommand(0.1, ClearAllActions());
	DelayCommand(0.4, GN_ResetDroidDeactivationState(OBJECT_SELF));
}
