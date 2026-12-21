#include "k_inc_generic"

void main() {
	int nRandom = d8(1);
	if ((nRandom <= 4)) {
		object oTargetDummy = GetObjectByTag("TargetDummy", 0);
		vector vPosition = GetPosition(oTargetDummy);
		ClearAllActions();
		SetFacingPoint(vPosition);
		ActionAttack(oTargetDummy, 0);
		DelayCommand(1.5, ClearAllActions());
		DelayCommand(1.6, GN_WalkWayPoints());
	}
}
