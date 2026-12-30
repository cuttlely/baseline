# User experience

The next step should be **painfully obvious to a first-time user**. Give each page one clear purpose. Show what will happen before a user acts and confirm what changed afterward. Use the user's words for actions and outcomes.

Every screen, flow and dialog must have a clear exit or cancel path. Make Back, Close or Cancel visible and reachable by keyboard. Let Escape dismiss a dialog, return focus to its trigger and protect unsaved work. Explain what will be lost before an irreversible action and offer a safe alternative.

## Accessibility Checklist

Use WCAG 2.2 AA as the acceptance standard. Run automated checks and manually complete each critical task.

- [ ] **Keyboard access** — Reach and operate every control without a pointer. Test Tab, Shift+Tab, Enter, Space, arrow keys and Escape. Check logical order, skip links, shortcuts and a way out of every widget.
- [ ] **Focus states** — Keep a visible focus indicator with adequate contrast. Sticky content must leave the focused element visible. Keep focus inside an open modal and restore it on close.
- [ ] **Color contrast** — Check at least 4.5:1 for ordinary text and 3:1 for large text. Check 3:1 for essential icons, control boundaries and state indicators. Pair color with symbols or text.
- [ ] **Screen-reader labels** — Check page titles, language, headings, landmarks and reading order. Give controls meaningful names, roles and states. Match visible labels to accessible names. Supply useful image alternatives and hide decorative graphics.
- [ ] **Form errors** — Associate persistent labels, hints and error text with inputs. Identify required fields in advance. Explain the problem and correction in text, link an error summary to invalid fields and retain valid entries.
- [ ] **Status** — Announce loading, success and failure without stealing focus. Offer retries and warn before timeouts. Check that duplicate submissions are prevented.
- [ ] **Reduced motion** — Respect `prefers-reduced-motion`, eliminate unnecessary transitions, allow pausing moving content and avoid flashes. Provide captions and transcripts for relevant media.
- [ ] **Size and input** — Check 200% text zoom, layout at 320 CSS pixels wide and both orientations. Aim for at least 24 by 24 CSS pixel touch targets, allow adequate spacing and provide single-pointer alternatives to dragging.
- [ ] **Authentication** — Permit paste and password managers. Avoid memory puzzles and unnecessary repeated entry.
- [ ] **Evidence** — Test an empty state, a successful task, an error with recovery and cancellation using a keyboard and at least one screen reader. Record device, browser, assistive technology, results and any remaining barriers.

## First-use review

Give a new participant a goal without step-by-step hints. Observe where they hesitate, what they expect the primary action to do and how they abandon or reverse it. Address trouble spots and repeat the task before release.
