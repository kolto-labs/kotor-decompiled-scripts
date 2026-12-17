#include "k_inc_generic"

void main() {
	object oKor33a_protocol;
	object oKorr_citizenfwlk;
	object oKorr_citizenmwlk;
	oKor33a_protocol = GetObjectByTag("kor33a_protocol", 0);
	oKorr_citizenfwlk = GetObjectByTag("korr_citizenfwlk", 0);
	oKorr_citizenmwlk = GetObjectByTag("korr_citizenmwlk", 0);
	AssignCommand(oKor33a_protocol, GN_WalkWayPoints());
	AssignCommand(oKorr_citizenfwlk, GN_WalkWayPoints());
	AssignCommand(oKorr_citizenmwlk, GN_WalkWayPoints());
}
