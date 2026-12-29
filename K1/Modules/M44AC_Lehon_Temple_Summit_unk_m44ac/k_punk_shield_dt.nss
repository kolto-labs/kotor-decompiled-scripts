#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	object oBastila = GetObjectByTag("bastila", 0);
	effect efNext;
	Db_PostString("SHIELD DEACTIVATED", 5, 5, 5.0);
	efNext = GetFirstEffect(oBastila);
	while (GetIsEffectValid(efNext)) {
		if ((GetEffectCreator(efNext) == OBJECT_SELF)) {
			RemoveEffect(oBastila, efNext);
		}
		efNext = GetNextEffect(oBastila);
	}
}
