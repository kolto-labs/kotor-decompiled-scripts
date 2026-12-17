void main() {
	object oEntering = GetEnteringObject();
	string sTag = GetTag(oEntering);
	AurPostString((sTag + " entered trigger"), 5, 6, 5.0);
	string string3 = "Journalist";
	string string4 = "vaklu_troop_cs";
	string string5 = "vaklu_troop_cs2";
	if ((((sTag == string3) || (sTag == string4)) || (sTag == string5))) {
		SetCommandable(1, oEntering);
		DelayCommand(1.0, DestroyObject(oEntering, 0.0, 0, 0.0, 0));
		AurPostString(("Destroying " + sTag), 5, 7, 5.0);
	}
}
