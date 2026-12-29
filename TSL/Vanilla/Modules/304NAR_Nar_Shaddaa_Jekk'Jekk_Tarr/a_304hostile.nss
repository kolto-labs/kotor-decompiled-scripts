// Prototypes
void sub1(string stringParam1);

void sub1(string stringParam1) {
	int int1 = 0;
	object oTarget = GetObjectByTag(stringParam1, int1);
	while (GetIsObjectValid(oTarget)) {
		ChangeToStandardFaction(oTarget, 1);
		oTarget = GetObjectByTag(stringParam1, (int1++));
	}
}

void main() {
	sub1("devthug");
	sub1("barpatronrod");
	sub1("twilekdomo");
	sub1("barpatronthug");
	sub1("aquathug");
	sub1("weeqthug");
	sub1("tranthug");
	sub1("gandthug");
}
