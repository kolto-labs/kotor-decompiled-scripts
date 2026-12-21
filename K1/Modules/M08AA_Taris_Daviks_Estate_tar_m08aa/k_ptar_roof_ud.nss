#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 2000:
			Db_PostString("ROOF SOUND", 5, 5, 5.0);
			ClearAllActions();
			PlaySound("pl_metalrooffall");
			ActionPlayAnimation(201, 1.0, 0.0);
			break;
	}
}
