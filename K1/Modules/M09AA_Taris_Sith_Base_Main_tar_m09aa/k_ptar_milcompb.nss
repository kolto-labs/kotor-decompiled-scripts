int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Tar_SithPatrolDroid") == TRUE) && (GetGlobalBoolean("Tar_SithGunTurret") == FALSE));
	return int1;
}
