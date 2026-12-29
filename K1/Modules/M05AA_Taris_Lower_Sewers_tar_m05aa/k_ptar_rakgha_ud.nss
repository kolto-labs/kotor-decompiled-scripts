#include "k_inc_generic"
#include "k_inc_utility"

	int intGLOB_145 = 0;
	int intGLOB_146 = 1;
	int intGLOB_147 = 2;
	int intGLOB_148 = 3;

void sub8();
void sub7();
void sub6();
void sub5();
void sub4(int intParam1);
void sub3(string stringParam1, int intParam2, int intParam3, float floatParam4);

void sub8() {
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

void sub7() {
	vector struct4;
	vector vPosition = GetPosition(OBJECT_SELF);
	object oNearestRefuse = GetNearestObjectByTag("refuse", OBJECT_SELF, 1);
	int nRandom = Random(100);
	float float7 = (Random(6) + 7.0);
	object oNearestTar04_alphaghoul = GetNearestObjectByTag("tar04_alphaghoul", OBJECT_SELF, 1);
	float fDistance = GetDistanceBetween(OBJECT_SELF, oNearestTar04_alphaghoul);
	if ((GetIsObjectValid(oNearestTar04_alphaghoul) && (fDistance > 10.0)) && (fDistance < 30.0)) {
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

void sub6() {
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

void sub5() {
	vector struct4;
	vector vPosition = GetPosition(OBJECT_SELF);
	object oNearestTar05_wploot = GetNearestObjectByTag("tar05_wploot", OBJECT_SELF, 1);
	int nRandom = Random(100);
	float float7 = (Random(6) + 7.0);
	object oNearestTar04_gamraidleader = GetNearestObjectByTag("tar04_gamraidleader", OBJECT_SELF, 1);
	float fDistance = GetDistanceBetween(OBJECT_SELF, oNearestTar04_gamraidleader);
	if ((GetIsObjectValid(oNearestTar04_gamraidleader) && (fDistance > 10.0)) && (fDistance < 30.0)) {
		ActionMoveToObject(oNearestTar04_gamraidleader, 0, 1.0);
	}
	else {
		if (nRandom < 0) {
			struct4 = Vector(((Random(201) - 100) * 0.01), ((Random(201) - 100) * 0.01), 0.0);
			struct4 = VectorNormalize(struct4);
			struct4 = Vector(((struct4.x * float7) + vPosition.x), ((struct4.y * float7) + vPosition.y), 0.0);
			ActionRandomWalk();
		}
		else {
			if ((nRandom < 70) && (GetDistanceBetween(OBJECT_SELF, oNearestTar05_wploot) < 10.0)) {
				SetFacingPoint(GetPosition(oNearestTar05_wploot));
				ActionPlayAnimation(107, 1.0, 0.0);
			}
			else {
				ActionWait(3.0);
			}
		}
	}
}

void sub4(int intParam1) {
	switch (intParam1) {
		case 0:
			sub5();
			break;
		case 1:
			sub6();
			break;
		case 2:
			sub7();
			break;
		case 3:
			sub8();
			break;
	}
	ActionDoCommand(sub4(intParam1));
}

void sub3(string stringParam1, int intParam2, int intParam3, float floatParam4) {
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
				if (!GN_GetIsFighting(OBJECT_SELF)) {
					sub4(intGLOB_148);
				}
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == HOSTILE_RETREAT) {
												UT_ReturnToBase("wp_homebase");
												SetCommandable(1, OBJECT_SELF);
												ActionDoCommand(sub4(intGLOB_148));
												SetCommandable(0, OBJECT_SELF);
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
