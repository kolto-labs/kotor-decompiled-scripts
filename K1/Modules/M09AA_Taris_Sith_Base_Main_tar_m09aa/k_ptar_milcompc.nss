int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Tar_SithPatrolDroid") == FALSE) && (GetGlobalBoolean("Tar_SithGunTurret") == TRUE));
	return int1;
}
