int TAR_GAMORREAN_RAIDER = 0;
int TAR_GAMORREAN_LEADER = 1;
int TAR_RAKGHOUL = 2;
int TAR_ALPHA_RAKGHOUL = 3;

void TAR_AlphaActions() {
	int nRandom = Random(100);
	object oNearest = GetNearestCreature(3, 0, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	if ((nRandom < 40)) {
		SetFacingPoint(GetPosition(oNearest));
		ActionPlayAnimation(108, 1.0, 0.0);
	}
	else {
		ActionWait(3.0);
	}
}

void TAR_RakghoulActions() {
	vector vDestination;
	vector vPosition = GetPosition(OBJECT_SELF);
	object oNearestRefuse = GetNearestObjectByTag("refuse", OBJECT_SELF, 1);
	int nRandom = Random(100);
	float fRadius = (Random(6) + 7.0);
	object oAlpha = GetNearestObjectByTag("tar04_alphaghoul", OBJECT_SELF, 1);
	float fDistance = GetDistanceBetween(OBJECT_SELF, oAlpha);
	if (((GetIsObjectValid(oAlpha) && (fDistance > 10.0)) && (fDistance < 30.0))) {
		ActionMoveToObject(oAlpha, 0, 1.0);
	}
	else {
		if ((nRandom < 50)) {
			vDestination = Vector(((Random(201) - 100) * 0.01), ((Random(201) - 100) * 0.01), 0.0);
			vDestination = VectorNormalize(vDestination);
			vDestination = Vector(((vDestination.x * fRadius) + vPosition.x), ((vDestination.y * fRadius) + vPosition.y), 0.0);
			ActionRandomWalk();
		}
		else {
			if ((nRandom < 65)) {
				ActionPlayAnimation(108, 1.0, 0.0);
			}
			else {
				if ((nRandom < 80)) {
					ActionPlayAnimation(107, 1.0, 0.0);
				}
				else {
					ActionWait(3.0);
				}
			}
		}
	}
}

void TAR_RaiderLeaderActions() {
	int nRandom = Random(100);
	object oNearest = GetNearestCreature(3, 0, OBJECT_SELF, 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
	if ((nRandom < 30)) {
		SetFacingPoint(GetPosition(oNearest));
		ActionPlayAnimation(108, 1.0, 0.0);
	}
	if ((nRandom < 45)) {
		SetFacingPoint(GetPosition(oNearest));
		ActionPlayAnimation(5, 1.0, 3.0);
	}
	else {
		ActionWait(3.0);
	}
}

void TAR_RaiderActions() {
	vector vDestination;
	vector vPosition = GetPosition(OBJECT_SELF);
	object oLoot = GetNearestObjectByTag("tar05_wploot", OBJECT_SELF, 1);
	int nRandom = Random(100);
	float fRadius = (Random(6) + 7.0);
	object oLeader = GetNearestObjectByTag("tar04_gamraidleader", OBJECT_SELF, 1);
	float fDistance = GetDistanceBetween(OBJECT_SELF, oLeader);
	if (((GetIsObjectValid(oLeader) && (fDistance > 10.0)) && (fDistance < 30.0))) {
		ActionMoveToObject(oLeader, 0, 1.0);
	}
	else {
		if ((nRandom < 0)) {
			vDestination = Vector(((Random(201) - 100) * 0.01), ((Random(201) - 100) * 0.01), 0.0);
			vDestination = VectorNormalize(vDestination);
			vDestination = Vector(((vDestination.x * fRadius) + vPosition.x), ((vDestination.y * fRadius) + vPosition.y), 0.0);
			ActionRandomWalk();
		}
		else {
			if (((nRandom < 70) && (GetDistanceBetween(OBJECT_SELF, oLoot) < 10.0))) {
				SetFacingPoint(GetPosition(oLoot));
				ActionPlayAnimation(107, 1.0, 0.0);
			}
			else {
				ActionWait(3.0);
			}
		}
	}
}

void TAR_CreatureActions(int nCreature) {
	switch (nCreature) {
		case 0:
			TAR_RaiderActions();
			break;
		case 1:
			TAR_RaiderLeaderActions();
			break;
		case 2:
			TAR_RakghoulActions();
			break;
		case 3:
			TAR_AlphaActions();
			break;
	}
	ActionDoCommand(TAR_CreatureActions(nCreature));
}
