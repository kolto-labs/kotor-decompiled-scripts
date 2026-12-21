void main() {
	string sTag = GetTag(GetEnteringObject());
	object oTr_star = GetObjectByTag("tr_star", 0);
	if ((sTag == "T3M4")) {
		SetLocalBoolean(oTr_star, 60, 0);
		AurPostString("T3M4 exit tr_star", 5, 5, 5.0);
	}
	else {
		if ((sTag == "3CFD")) {
			SetLocalBoolean(oTr_star, 61, 0);
			AurPostString("3CFD exit tr_star", 5, 5, 5.0);
		}
	}
}
