void main()
{
	int nOption = GetScriptParameter(1);
	int nTurret;
	int nLastTurret = 80;
	object oConsole = GetObjectByTag("M478Console");
	switch (nOption)
	{
		case 41:
			AurPostString("Droid gains Weapon Focus -- Rifles if it doesn't have it already.", 10, 10, 5.0);
			break;
		case 42:
			if (GetGlobalNumber("800DRO_Console_57") == 2)
				SetGlobalNumber("800DRO_Console_57", 3);
			else
				SetGlobalNumber("800DRO_Console_57", 1);
			for (nTurret = 0; nTurret <= nLastTurret; nTurret++)
			{
				object oTurret = GetObjectByTag("g0t0turret", nTurret);
				if (GetIsObjectValid(oTurret))
				{
					effect eDamage = EffectDamageIncrease(10, 0);
					ApplyEffectToObject(DURATION_TYPE_PERMANENT, eDamage, oTurret);
				}
			}
			break;
		case 43:
			if (!GetGlobalNumber("351NAR_Turret01"))
				GivePlotXP("Nar_Shaddaa_Plot_Base_XP", 50);
			SetGlobalNumber("351NAR_Turret01", 1);
			if (GetGlobalNumber("800DRO_Console_57") == 1)
				SetGlobalNumber("800DRO_Console_57", 3);
			else
				SetGlobalNumber("800DRO_Console_57", 2);
			for (nTurret = 0; nTurret <= nLastTurret; nTurret++)
			{
				object oTurret = GetObjectByTag("g0t0turret", nTurret);
				if (GetIsObjectValid(oTurret))
					ChangeToStandardFaction(oTurret, STANDARD_FACTION_HOSTILE_2);
			}
			break;
		case 44:
		{
			if (!GetGlobalNumber("351NAR_Turret02"))
				GivePlotXP("Nar_Shaddaa_Plot_Base_XP", 50);
			SetGlobalNumber("351NAR_Turret02", 1);
			SetGlobalNumber("800DRO_Console_57", 4);

			effect eAttack = EffectAttackDecrease(50, 0);
			for (nTurret = 0; nTurret <= nLastTurret; nTurret++)
			{
				object oTurret = GetObjectByTag("g0t0turret", nTurret);
				if (GetIsObjectValid(oTurret))
					ApplyEffectToObject(DURATION_TYPE_PERMANENT, eAttack, oTurret);
			}
			break;
		}
	}
}
