#include "k_inc_switch"

void main() {
	if (GetLocalBoolean(OBJECT_SELF, 45)) {
	}
	else {
		ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DAMAGE);
	}
}
