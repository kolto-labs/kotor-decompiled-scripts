#include "k_inc_switch"

void main() {
	SetKeepStealthInDialog(1);
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DIALOGUE);
}
