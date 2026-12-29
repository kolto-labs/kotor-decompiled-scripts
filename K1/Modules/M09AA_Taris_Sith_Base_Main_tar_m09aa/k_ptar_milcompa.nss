int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Tar_SithPatrolDroid") == FALSE) && (GetGlobalBoolean("Tar_SithGunTurret") == FALSE));
	return int1;
}
