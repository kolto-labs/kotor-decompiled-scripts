#include "k_inc_kor39"

void Get_Token(int nToken) {

	int nGlobal;
	string sTokenValue;

	if (nToken == 10)
		{
			nGlobal = GetLeftPillar();
		}
		else if (nToken == 11)
				{
					nGlobal = GetMiddlePillar();
				}
				else if (nToken == 12)
					{
						nGlobal = GetRightPillar();
					}

	switch (nGlobal) {
		case 0:
			sTokenValue = "No systems active";
			break;
		case 1:
			sTokenValue = "Top System";
			break;
		case 3:
			sTokenValue = "Mid-Upper System";
			break;
		case 4:
			sTokenValue = "Mid-Upper System, Top System";
			break;
		case 7:
			sTokenValue = "Mid-Lower System";
			break;
		case 8:
			sTokenValue = "Mid-Lower System, Top System";
			break;
		case 10:
			sTokenValue = "Mid-Lower System, Mid-Upper System";
			break;
		case 11:
			sTokenValue = "Mid-Lower System, Mid-Upper System, Top System";
			break;
		case 13:
			sTokenValue = "Base System";
			break;
		case 14:
			sTokenValue = "Base System, Top System";
			break;
		case 16:
			sTokenValue = "Base System, Mid-Upper System";
			break;
		case 17:
			sTokenValue = "Base System, Mid-Upper System, Top System";
			break;
		case 20:
			sTokenValue = "Base System, Mid-Lower System";
			break;
		case 21:
			sTokenValue = "Base System, Mid-Lower System, Top System";
			break;
		case 23:
			sTokenValue = "Base System, Mid-Lower System, Mid-Upper System";
			break;
		case 24:
			sTokenValue = "Base System, Mid-Lower System, Mid-Upper System, Top System";
			break;
	}

	SetCustomToken(nToken, sTokenValue);
}

int GetPillarStarted() {
	return GetGlobalBoolean("KOR_PILLAR_START");
}

void main() {

	int nUnused;

	if (GetPillarStarted() == FALSE)
		{
			SetLeftPillar(24);
			SetMiddlePillar(0);
			SetRightPillar(0);
			SetPillarStarted(TRUE);
		}

	Get_Token(10);
	Get_Token(11);
	Get_Token(12);
}
