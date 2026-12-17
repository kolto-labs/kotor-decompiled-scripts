void main() {
	string sTag = GetTag(OBJECT_SELF);
	string string3;
	if ((sTag == "MilitiaWoundedA")) {
		string3 = "602DAN_Wounded1_State";
	}
	else {
		if ((sTag == "MilitiaWoundedB")) {
			string3 = "602DAN_Wounded2_State";
		}
		else {
			if ((sTag == "MilitiaWoundedC")) {
				string3 = "602DAN_Wounded3_State";
			}
			else {
				if ((sTag == "MilitiaWoundedD")) {
					string3 = "602DAN_Wounded4_State";
				}
			}
		}
	}
	SetGlobalNumber(string3, 2);
	SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
}
