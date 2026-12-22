object oTrap = GetObjectByTag("tr_gas_trap");

void ActivateGasTrap(string sWaypoint, float fRadius, float fInterval, int nTrap, int bReverse)
{
	object oWaypoint = GetWaypointByTag(sWaypoint);
	object oPC = GetFirstPC();
	if (!GetLocalBoolean(oTrap, 41))
	{
		if (nTrap == 7)
			bReverse = TRUE;
		else if (!nTrap)
			bReverse = FALSE;
		if (bReverse)
			nTrap--;
		else
			nTrap++;
		DelayCommand(fInterval, ActivateGasTrap("gas_trap_" + IntToString(nTrap), 4.0, fInterval, nTrap, bReverse));
	}

	if (GetIsObjectValid(oWaypoint))
	{
		effect eGas = EffectVisualEffect(3006);
		ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eGas, GetLocation(oWaypoint));
		object oTarget = GetNearestCreature(0, 6, oWaypoint);
		int nTarget = 1;
		while (GetIsObjectValid(oTarget) && GetDistanceBetween(oTarget, oWaypoint) <= fRadius)
		{
			float fChoke = 1.0;
			float fPoison = fChoke + IntToFloat(d20()) / 10.0;
			DelayCommand(fChoke, ApplyEffectToObject(DURATION_TYPE_TEMPORARY, EffectChoke(), oTarget, 3.0));
			DelayCommand(fPoison, ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectPoison(5), oTarget));
			DelayCommand(fPoison, ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectPoison(0), oTarget));
			nTarget++;
			oTarget = GetNearestCreature(0, 6, oWaypoint, nTarget);
		}
	}
}

void main()
{
	if (!GetIsPartyLeader(GetEnteringObject()))
		return;
	if (!GetLocalBoolean(oTrap, 40))
	{
		SetLocalBoolean(oTrap, 40, TRUE);
		SetLocalBoolean(oTrap, 41, FALSE);
		float fInterval = 5.0;
		int nTrap = 0;
		int bReverse = FALSE;
		ActivateGasTrap("gas_trap_0", 4.0, fInterval, nTrap, bReverse);
	}
}
