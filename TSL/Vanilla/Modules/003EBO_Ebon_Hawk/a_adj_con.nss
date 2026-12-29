void main() {
	int nParam1 = GetScriptParameter(1);
	object oTarget = GetObjectByTag(GetScriptStringParameter(), 0);
	if (GetIsObjectValid(oTarget)) {
		AdjustCreatureAttributes(oTarget, 2, nParam1);
	}
}
