void main() {
	SetGlobalNumber("Tar_VulkarComputer", GetGlobalNumber("Tar_VulkarComputer") | 2);
	int nTurret;
	object oTurret;
	nTurret = 0;
	while (GetIsObjectValid(oTurret = GetObjectByTag("tar10_lockturret", nTurret))) {
		ChangeToStandardFaction(oTurret, STANDARD_FACTION_NEUTRAL);
		nTurret++;
	}
}
