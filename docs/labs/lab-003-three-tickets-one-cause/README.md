    # Three Tickets. One Cause.

    ## One-line purpose
    Learn how seniors think under pressure

    ## Scenario
    You’re on-call. Users report weird behavior, but nothing appears “down”.

    ## Starting state
    ✅ This lab starts in a working state.

    ## What you are allowed to know (symptoms)
    - Multiple 'urgent' tickets arrive at once.
- Some users report login failures; others report no internet; others report very slow authentication.
- Fixing one symptom seems to make another worse.
- The pressure makes guessing/rebooting feel tempting.

    ## Constraints
    - No step-by-step checklist
    - No forced path
    - Avoid “reboot-first” thinking
    - Reset is always allowed

    ## Environment (recommended)
    - **DC1** — Windows Server (AD DS) for `corp.local` (IP `10.0.0.10`)
    - **WS1** — Windows 11 domain-joined client
    - Optional: **FS1** — file server (or share on DC1 for simplicity)

    ## Your task
    1. Observe and write down what you see.
    2. Form a hypothesis (what dependency could explain the symptoms?).
    3. Isolate the cause (one change should explain everything).
    4. Apply the minimal fix.
    5. Verify stability (repeat tests; don’t accept one successful attempt).

    ## Deliverables (write these down)
    - What single dependency linked all three tickets?
- How did you isolate the cause without chasing symptoms?
- What evidence confirmed your root cause before fixing it?
- What was your minimal fix, and what changed immediately after?
- What would you add to prevent recurrence and speed diagnosis?

    ## Safety / Reset
    If you’re stuck, use **Reset**. Getting stuck is part of learning.
