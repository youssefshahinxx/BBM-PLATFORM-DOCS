# Aura — Location-Based Commerce & Discovery Platform

## Phase 8 — Social & Entertainment Layer (Map-First)

**Document Type:** Product & UX Specification
**Status:** Specification — Version 1
**Companion Documents:** Phase 3 — Business Model & Economics; Phase 3.3 — Strategic Differentiation & Radical Transparency; Phase 6 — User Experience (UX); Phase 5.1 — Technical Product Rules

---

# 8.1 Overview — Entertainment-First, Map-First, People-First

Aura is an **entertainment-first, map-driven social layer** for everyone: **people** (users) and **businesses** alike. There is no scrolling; the primary input is moving around the map and tapping people.

---

# 8.2 Post-to-Map Entry Rules (People)

| Rule | Content |
|---|---|
| **Appears via posts** | A person is on the map when they have **active posts** (24-hour active — Phase 3 §33.2). No post → no presence (unless followed). |
| **Posting limits** | Unlimited posting per day; posts can be made anytime (subject to behavioral anti-spam caps — see §8.7). |
| **One-time labeled content** | At least one content type is guaranteed to be **one-time** and **labeled** (e.g., "One-time — single view"). |
| **Follow-persistence** | People can "follow" another person. If a followed person has no active posts, they remain **persistently visible on the map**. Followed state is visible to the entity. |
| **Unfollow** | Unfollowing removes the person's persistent presence. |
| **Live location** | The shown location updates **only when the person has the app open** (see §8.2.2). |

### 8.2.2 Live Location Rule

While a person has the app open and visible, the map point **streams with them** (e.g., while walking). When the app is not open, the location does not update — the map shows the last known point. This keeps privacy reasonable while matching user expectations.

---

# 8.3 Content Model

- Content units are **stories** (Stories by Instagram): short, media-rich items with a 24-hour active window (Phase 3 §33.2).
- Content is **time-capped** (e.g., ~30–60 s of engagement window per person — configurable).
- One-time content: marked and viewable once per session.

---

# 8.4 Circle UI (People on the Map)

Each visible person on the map is shown as a **circle**:

- **Face:** profile picture (if set) or an emoji/letter avatar similar to them.
- **Border:** split by the number of available active posts (story items) on the profile — the border shows the "available posts" count in segments, like a Stories ring.
- **Overflow rule:** if the post count exceeds what the circle can fit, the border becomes a **dots border**.

Constants to pin in Phase 8.4.1 (draft, defaults):
- `MAX_BORDER_SEGMENTS`: ~3
- `DOTS_THRESHOLD`: > 3

---

# 8.5 Medium View (Tap a Person Circle)

Tapping a person circle on the map opens a **medium view above the circle** ("a story window"):

- Content plays **Instagram-Stories style**: tap **left / tap right** to skip to the next item.
- A person profile circle + name appear (like Instagram); tapping the profile opens the person's **personal profile** (with their full story feed).
- **Prev/Next arrows at both sides of the person circle** (below the content view) — allow fast-forwarding to the previous/next person ("see their content automatically").

---

# 8.6 Map Zoom — Engagement Filtering

- **Zoomed out** (whole map visible): the user sees only people with **high engagement** (e.g., sorted by likes/following).
- **Zoomed in more:** the user can see more people but with **lower-likes thresholds**.
- Configurable threshold table in Phase 8.6.1 (suggest: zoom levels vs. min likes).

---

# 8.7 People Rules & Safety

- Behavioral caps for posting (thresholds to pin in Phase 8.7.1).
- Unfollow rule (§8.2) — the escape hatch.
- One-time-label requirement (§8.2).

---

# 8.8 Cross-References

- **Phase 3 §32–33:** no-scrolling contract & map presence rules (24h-active + follow persistence).
- **Phase 6 / 6.1:** new "Show Content" view, "Map Explore" view, circles on map, arrows.
- **Phase 5.1:** location streaming, user-content entity schema (story items).
- **Phase 7:** map engine data tables (users-on-map, circles, story feed).
- **Phase 3 Appendix I:** visibility accounting (account deletion).

---

# 8.9 Money Surfaces

Money surfaces introduced by the social layer — designed in **Phase 3.1 / 3.3**:

- **Chat-as-Payment (Gift Model):** paying a user to start/reply to a chat; price derived from profile metrics (followers — see Phase 3.1 §37).
- **Streaming + Donations:** people can live-stream (Phase 8.1); donations from other users (user-chosen amounts — see Phase 3.1 §38).

---

**End of Phase 8 — Social & Entertainment Layer (Map-First)**
