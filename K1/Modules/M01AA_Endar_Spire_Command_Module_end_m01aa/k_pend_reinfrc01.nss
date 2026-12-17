#include "k_inc_generic"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	DelayCommand(0.1, SignalEvent(OBJECT_SELF, EventUserDefined(10)));
}
