void main() {
	int nParam1 = GetScriptParameter(1);
	int nParam2 = GetScriptParameter(2);
	object oTarget = GetObjectByTag(GetScriptStringParameter(), 0);
	if (GetIsObjectValid(oTarget) && (nParam2 == 1)) {
		AdjustCreatureAttributes(oTarget, 0, nParam1);
	}
	if (GetIsObjectValid(oTarget) && (nParam2 == 2)) {
		AdjustCreatureAttributes(oTarget, 3, nParam1);
	}
	if (GetIsObjectValid(oTarget) && (nParam2 == 3)) {
		AdjustCreatureAttributes(oTarget, 4, nParam1);
	}
	if (GetIsObjectValid(oTarget) && (nParam2 == 4)) {
		AdjustCreatureAttributes(oTarget, 1, nParam1);
	}
	if (GetIsObjectValid(oTarget) && (nParam2 == 5)) {
		AdjustCreatureAttributes(oTarget, 2, nParam1);
	}
	if (GetIsObjectValid(oTarget) && (nParam2 == 6)) {
		AdjustCreatureAttributes(oTarget, 5, nParam1);
	}
}
