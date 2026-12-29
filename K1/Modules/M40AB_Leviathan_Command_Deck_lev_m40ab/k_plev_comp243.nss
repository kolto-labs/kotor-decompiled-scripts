int StartingConditional() {
	int int1 = ((GetGlobalBoolean("Lev_secDroidInact") == TRUE) && (GetGlobalBoolean("Lev_secTurretInact") == TRUE));
	return int1;
}
