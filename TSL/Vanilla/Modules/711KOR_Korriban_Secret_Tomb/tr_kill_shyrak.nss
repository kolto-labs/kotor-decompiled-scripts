void main() {
	object oEntering = GetEnteringObject();
	string sTag = GetTag(oEntering);
	string string3 = "shyrack";
	string string4 = "hssiss";
	if (((GetStringLeft(sTag, GetStringLength(string3)) == string3) || (GetStringLeft(sTag, GetStringLength(string4)) == string4))) {
		DestroyObject(oEntering, 0.0, 0, 0.0, 0);
	}
}
