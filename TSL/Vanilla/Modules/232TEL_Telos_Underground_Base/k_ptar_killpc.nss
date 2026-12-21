#include "k_inc_utility"

void main()
{
	int nTurret;
	object oTurret;
	ChangeToStandardFaction(OBJECT_SELF, STANDARD_FACTION_HOSTILE_1);
	oTurret = OBJECT_SELF;
	DelayCommand(1.0, ExecuteScript("a_force_combat", oTurret));
	nTurret = 0;
	while (GetIsObjectValid(oTurret = GetObjectByTag("tar03_turret", nTurret)))
	{
		ChangeToStandardFaction(oTurret, STANDARD_FACTION_HOSTILE_1);
		DelayCommand(1.0, ExecuteScript("a_force_combat", oTurret));
		nTurret++;
	}
	DelayCommand(6.0, ApplyEffectToObject(DURATION_TYPE_INSTANT, EffectDeath(FALSE, TRUE), GetFirstPC()));
}
