int intGLOB_1 = 0;
int intGLOB_2 = 1;
int intGLOB_3 = 2;
int intGLOB_4 = 3;
#include "k_inc_generic_v1"

void sub83() {
	int nRandom = Random(100);
	object oNearest = GetNearestCreature(3, 0, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	if (nRandom < 40) {
		SetFacingPoint(GetPosition(oNearest));
		ActionPlayAnimation(108, 1.0, 0.0);
	}
	else {
		ActionWait(3.0);
	}
}

void sub82() {
	vector struct4;
	vector vPosition = GetPosition(OBJECT_SELF);
	object oNearestRefuse = GetNearestObjectByTag("refuse", OBJECT_SELF, 1);
	int nRandom = Random(100);
	float float7 = (Random(6) + 7.0);
	object oNearestTar04_alphaghoul = GetNearestObjectByTag("tar04_alphaghoul", OBJECT_SELF, 1);
	float fDistance = GetDistanceBetween(OBJECT_SELF, oNearestTar04_alphaghoul);
	if ((GetIsObjectValid(oNearestTar04_alphaghoul) && (fDistance > 20.0)) && (fDistance < 40.0)) {
		ActionMoveToObject(oNearestTar04_alphaghoul, 0, 1.0);
	}
	else {
		if (nRandom < 50) {
			struct4 = Vector(((Random(201) - 100) * 0.01), ((Random(201) - 100) * 0.01), 0.0);
			struct4 = VectorNormalize(struct4);
			struct4 = Vector(((struct4.x * float7) + vPosition.x), ((struct4.y * float7) + vPosition.y), 0.0);
			ActionRandomWalk();
		}
		else {
			if (nRandom < 65) {
				ActionPlayAnimation(108, 1.0, 0.0);
			}
			else {
				if (nRandom < 80) {
					ActionPlayAnimation(107, 1.0, 0.0);
				}
				else {
					ActionWait(3.0);
				}
			}
		}
	}
}

void sub81() {
	int nRandom = Random(100);
	object oNearest = GetNearestCreature(3, 0, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	if (nRandom < 30) {
		SetFacingPoint(GetPosition(oNearest));
		ActionPlayAnimation(108, 1.0, 0.0);
	}
	if (nRandom < 45) {
		SetFacingPoint(GetPosition(oNearest));
		ActionPlayAnimation(5, 1.0, 3.0);
	}
	else {
		ActionWait(3.0);
	}
}

void sub80() {
	vector struct4;
	vector vPosition = GetPosition(OBJECT_SELF);
	object oNearestRefuse = GetNearestObjectByTag("refuse", OBJECT_SELF, 1);
	int nRandom = Random(100);
	float float7 = (Random(6) + 7.0);
	object oNearestTar04_vulkarenf = GetNearestObjectByTag("tar04_vulkarenf", OBJECT_SELF, 1);
	float fDistance = GetDistanceBetween(OBJECT_SELF, oNearestTar04_vulkarenf);
	if ((GetIsObjectValid(oNearestTar04_vulkarenf) && (fDistance > 20.0)) && (fDistance < 40.0)) {
		ActionMoveToObject(oNearestTar04_vulkarenf, 0, 1.0);
	}
	else {
		if (nRandom < 60) {
			struct4 = Vector(((Random(201) - 100) * 0.01), ((Random(201) - 100) * 0.01), 0.0);
			struct4 = VectorNormalize(struct4);
			struct4 = Vector(((struct4.x * float7) + vPosition.x), ((struct4.y * float7) + vPosition.y), 0.0);
			ActionRandomWalk();
		}
		else {
			if (nRandom < 80) {
				ActionMoveToObject(oNearestRefuse, 0, 1.0);
				ActionPlayAnimation(107, 1.0, 0.0);
			}
			else {
				ActionWait(3.0);
			}
		}
	}
}

void sub79(int intParam1) {
	switch (intParam1) {
		case 0:
			sub80();
			break;
		case 1:
			sub81();
			break;
		case 2:
			sub82();
			break;
		case 3:
			sub83();
			break;
	}
	ActionDoCommand(sub79(intParam1));
}


void main() {
	object oNearest = GetNearestCreature(3, 1, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	if (GetIsObjectValid(oNearest)) {
		DelayCommand(0.1, GN_DetermineCombatRound(OBJECT_INVALID));
		return;
	}
	DelayCommand(0.1, sub79(intGLOB_1));
}
