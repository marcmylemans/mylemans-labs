    # You’re Certified. Now Fix It.

    ## One-line purpose
    Feel the gap between knowing and doing

    ## Scenario
    You’re on-call. Users report weird behavior, but nothing appears “down”.

    ## Starting state
    ✅ This lab starts in a working state.

    ## What you are allowed to know (symptoms)
    - The situation feels 'basic' but you don’t get a clean error.
- Domain operations feel unreliable (sign-in, domain access, joining/trust behaviors).
- There is no documentation and no step-by-step guidance.
- Multiple wrong paths seem plausible.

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
    - What hidden dependency caused the 'basic' task to fail?
- Which wrong paths were tempting, and how did you avoid them?
- What did you check to confirm your hypothesis?
- What fixed it, and how did you validate domain behavior afterwards?
- What would you standardize/monitor to prevent it in a real org?

    ## Safety / Reset
    If you’re stuck, use **Reset**. Getting stuck is part of learning.
