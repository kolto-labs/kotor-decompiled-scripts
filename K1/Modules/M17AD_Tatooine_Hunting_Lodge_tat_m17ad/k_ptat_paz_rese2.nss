#include "k_inc_tat"

void main() {
	int int1 = GetFazzaPazzakStateGlobal();
	SetFazzaPazzakPlayedLocal(0);
	SetFazzaLostLastGameLocal(0);
	SetFazzaPazzakStateGlobal((int1 + 1));
}
