#include "k_inc_utility"

void main() {
	int nParam1 = GetScriptParameter(1);
	int nIndex;
	int nMaxTraps = 50;
	if ((nParam1 == 0)) {
		DelayCommand(0.2, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_01", 0)), 0, 0, OBJECT_INVALID));
		DelayCommand(0.5, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_02", 0)), 0, 0, OBJECT_INVALID));
		DelayCommand(0.8, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_03", 0)), 0, 0, OBJECT_INVALID));
		DelayCommand(1.1, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_04", 0)), 0, 0, OBJECT_INVALID));
		DelayCommand(1.4, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_05", 0)), 0, 0, OBJECT_INVALID));
	}
	else {
		if ((nParam1 == 1)) {
			DelayCommand(0.2, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_11", 0)), 0, 0, OBJECT_INVALID));
			DelayCommand(0.5, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_12", 0)), 0, 0, OBJECT_INVALID));
			DelayCommand(0.8, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_13", 0)), 0, 0, OBJECT_INVALID));
			DelayCommand(1.1, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_14", 0)), 0, 0, OBJECT_INVALID));
			DelayCommand(1.4, SpawnMine(5, GetLocation(GetObjectByTag("WP_mine_15", 0)), 0, 0, OBJECT_INVALID));
		}
	}
	SetGlobalNumber("800DRO_Console_56", 0);
	nIndex = 0;
	while ((nIndex <= nMaxTraps)) {
		{
			object oTrap = GetObjectByTag("G_T_TRAP006", nIndex);
			if (GetIsObjectValid(oTrap)) {
				SetTrapDetectedBy(oTrap, GetPartyLeader());
			}
			return;
		}
		(nIndex++);
	}
}
