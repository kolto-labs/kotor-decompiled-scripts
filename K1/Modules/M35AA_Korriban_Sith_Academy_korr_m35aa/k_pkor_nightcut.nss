#include "k_inc_kor35"
#include "k_inc_debug"

void main() {

	Patrol();

	SetGlobalFadeOut(2.0, 2.0);
	SetGlobalBoolean("KOR_PRESTIGE_END", TRUE);

	object oPC = GetPartyMemberByIndex(0);
	object oPM1 = GetPartyMemberByIndex(1);
	object oPM2 = GetPartyMemberByIndex(2);
	object oWP_PC = GetObjectByTag("k35_way_pcroom", 0);
	object oWP_PM1 = GetObjectByTag("k35_way_pcroom1", 0);
	object oWP_PM2 = GetObjectByTag("k35_way_pcroom2", 0);

	if ((GetIsObjectValid(oPM1) && GetIsObjectValid(oWP_PM1)))
		{
			location lWP_PM1 = GetLocation(oWP_PM1);

			AssignCommand(oPM1, ClearAllActions());
			DelayCommand(0.5, UT_TeleportPartyMember(oPM1, lWP_PM1));
			Db_PostString("PC1 Valid", 10, 10, 5.0);
		}
		else
			{
				Db_PostString("PC1 Not Valid", 10, 10, 5.0);
			}

	if ((GetIsObjectValid(oPM2) && GetIsObjectValid(oWP_PM2)))
		{
			location lWP_PM2 = GetLocation(oWP_PM2);

			AssignCommand(oPM2, ClearAllActions());
			DelayCommand(0.5, UT_TeleportPartyMember(oPM2, lWP_PM2));
			Db_PostString("PC2 Valid", 5, 5, 5.0);
		}
		else
			{
				Db_PostString("PC2 Not Valid", 5, 5, 5.0);
			}

	AssignCommand(oPC, ClearAllActions());
	AssignCommand(oPC, JumpToObject(oWP_PC));

	SetGlobalFadeIn(2.0, 2.0);

	ActionDoCommand(UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, FALSE));

	AssignCommand(oPM1, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, FALSE));
	AssignCommand(oPM2, GN_SetSpawnInCondition(SW_FLAG_AI_OFF, FALSE));
}
