// Disqus comments, one thread per script. Disqus handles login (Google,
// Facebook, X, Disqus accounts), ratings (thread likes) and moderation.
// The embed loads trackers, so it only loads after an explicit click, and
// that choice is remembered in localStorage.

const CONSENT_KEY = "kolto:comments";
let loadedShortname = "";

function remembered() {
  try {
    return localStorage.getItem(CONSENT_KEY) === "1";
  } catch {
    return false;
  }
}

function remember() {
  try {
    localStorage.setItem(CONSENT_KEY, "1");
  } catch {
    /* storage blocked, the click still works for this visit */
  }
}

function threadConfig({ identifier, url, title }) {
  return function () {
    this.page.identifier = identifier;
    this.page.url = url;
    this.page.title = title;
  };
}

function startThread(shortname, thread) {
  if (window.DISQUS && loadedShortname === shortname) {
    window.DISQUS.reset({ reload: true, config: threadConfig(thread) });
    return;
  }
  window.disqus_config = threadConfig(thread);
  loadedShortname = shortname;
  const s = document.createElement("script");
  s.src = `https://${shortname}.disqus.com/embed.js`;
  s.async = true;
  s.setAttribute("data-timestamp", String(Date.now()));
  document.head.appendChild(s);
}

// Renders a comments section into `container` for one script.
// thread = { identifier, url, title }
export function mountComments(container, shortname, thread) {
  container.innerHTML = "";
  const section = document.createElement("section");
  section.className = "comments";
  section.setAttribute("aria-label", "Comments and ratings");

  const head = document.createElement("h2");
  head.className = "comments-head";
  head.textContent = "Comments & ratings";
  section.appendChild(head);

  if (!shortname) {
    const note = document.createElement("p");
    note.className = "comments-note";
    note.textContent = "Comments aren't set up on this deployment yet. Set disqusShortname in site/config.js.";
    section.appendChild(note);
    container.appendChild(section);
    return;
  }

  const mount = document.createElement("div");
  mount.id = "disqus_thread";

  const begin = () => {
    section.querySelector(".comments-gate")?.remove();
    section.appendChild(mount);
    startThread(shortname, thread);
  };

  if (remembered()) {
    container.appendChild(section);
    begin();
    return;
  }

  const gate = document.createElement("div");
  gate.className = "comments-gate";
  const text = document.createElement("p");
  text.className = "comments-note";
  text.textContent =
    "Sign in with Disqus (Google, Facebook, X or a Disqus account) to rate and comment on this script. Loading Disqus runs their scripts and trackers, so it only loads when you ask.";
  const btn = document.createElement("button");
  btn.type = "button";
  btn.className = "btn comments-load";
  btn.textContent = "Load comments";
  btn.addEventListener("click", () => {
    remember();
    begin();
  });
  gate.append(text, btn);
  section.appendChild(gate);
  container.appendChild(section);
}
