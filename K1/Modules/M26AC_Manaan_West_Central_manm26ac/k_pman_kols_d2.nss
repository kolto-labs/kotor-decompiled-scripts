#include "k_inc_kols"

void main() {
	if ((GetUserDefinedEventNumber() == 100)) {
		ClearAllActions();
		ActionMoveToObject(GetKoltoStart(), 0, 1.0);
		ActionPlayAnimation(10, 1.0, 10.0);
		ActionMoveToObject(GetKoltoEnd(), 0, 1.0);
		ActionPlayAnimation(10, 1.0, 10.0);
		ActionDoCommand(SignalEvent(GetObjectByTag("man26_sithkol1", 0), EventUserDefined(100)));
		ActionMoveToObject(GetKoltoStart(), 0, 1.0);
	}
}
