int StartingConditional() {
	int int1 = ((GetGlobalNumber("Tar_RakSerum") == 1) && (GetGlobalBoolean("Tar_Gurney_Talk") == TRUE));
	return int1;
}
