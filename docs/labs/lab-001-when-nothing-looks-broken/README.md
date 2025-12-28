    # When Nothing Looks Broken

    ## One-line purpose
    Learn why fundamentals matter before tools

    ## Scenario
    You’re on-call. Users report weird behavior, but nothing appears “down”.

    ## Starting state
    ✅ This lab starts in a working state.

    ## What you are allowed to know (symptoms)
    - Login still works **sometimes**, but feels slow or inconsistent.
- File shares exist but intermittently fail or take a long time to open.
- Tools/health checks suggest everything is running.
- Rebooting does not fix it.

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
    - What basic dependency was wrong?
- What evidence proved it (before you fixed it)?
- What exact change fixed it?
- How did you verify it stayed stable (not just 'worked once')?
- What would you do in a real environment to prevent this class of issue?

    ## Safety / Reset
    If you’re stuck, use **Reset**. Getting stuck is part of learning.
