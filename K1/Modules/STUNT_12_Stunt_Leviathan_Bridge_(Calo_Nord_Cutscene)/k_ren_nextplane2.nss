#include "k_inc_stunt"

// Prototypes
string sub4();
void sub1();

string sub4() {
	int nGlobal = GetGlobalNumber("K_FUTURE_PLANET");
	if (nGlobal == 15) {
		return "05_2a";
	}
	else {
		if (nGlobal == 20) {
			return "05_4a";
		}
		else {
			if (nGlobal == 25) {
				return "05_5a";
			}
			else {
				if (nGlobal == 30) {
					return "05_7a";
				}
				else {
					if (nGlobal == 35) {
						return "05_3a";
					}
					else {
						if (nGlobal == 40) {
							return "NULL";
						}
						else {
							if (nGlobal == 45) {
								return "05_8a";
							}
						}
					}
				}
			}
		}
	}
	return "NULL";
}

void sub1() {
	ST_MyPrintString(" Start: ST_PlayGenericLanding()");
	if (ST_VisionPlayed() == 1) {
		StartNewModule("ebo_m12aa", "", sub4(), "", "", "", "", "");
		SetGlobalNumber("K_CURRENT_PLANET", GetGlobalNumber("K_FUTURE_PLANET"));
	}
	else {
		ST_PlayVisionStunt();
	}
}

void main() {
	SetGlobalFadeOut(0.0, 2.0, 0.0, 0.0, 0.0);
	DelayCommand(2.0, sub1());
}
