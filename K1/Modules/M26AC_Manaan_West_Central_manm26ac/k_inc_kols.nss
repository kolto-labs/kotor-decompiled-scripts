// Shared waypoint getters recovered from the kolto worker scripts.

object GetKoltoEnd();
object GetKoltoStart();

object GetKoltoEnd() {
	return GetObjectByTag("wp_sithkol_end", 0);
}

object GetKoltoStart() {
	return GetObjectByTag("wp_sithkol_start", 0);
}
