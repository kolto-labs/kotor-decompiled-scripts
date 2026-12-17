#include "k_inc_utility"

void main() {
	object oDrdIth = GetObjectByTag("DrdIth", 0);
	AssignCommand(oDrdIth, ActionForceMoveToObject(GetObjectByTag("WP_DRDITH", 0), 0, 1.0, 30.0));
	DelayCommand(2.5, DestroyObject(oDrdIth, 0.0, 1, 0.0, 0));
}
