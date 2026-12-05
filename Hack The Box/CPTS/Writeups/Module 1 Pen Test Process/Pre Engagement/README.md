# The Pre-Engagement Process

![Image 1](./images/1.png)

Pre-engagement is the critical planning and preparation phase that occurs before any technical testing begins. It ensures the penetration test is legal, properly scoped, and aligned with the client's objectives.

## 1. Core Principles & Initial Steps

\_ Purpose: To define the scope, goals, and rules of the engagement through a series of meetings and documents.

- Authorization: It is crucial to confirm that the person hiring you has the authority to approve a penetration test (e.g., CISO, CIO, Director of IT). Engaging without proper authority can lead to severe legal consequences.
- Non-Disclosure Agreement (NDA): This is the first document signed to protect confidential information.
- Unilateral NDA: Only one party is obligated to keep information secret.
- Bilateral NDA: Both parties must maintain confidentiality. This is the most common type in pentesting.
- Multilateral NDA: More than two parties agree to confidentiality, used for cooperative networks.

## 2. Key Documents in the Pre-Engagement Phase

These documents are created in a specific order to build a clear and legally binding agreement.
Document Purpose When it's Created

1. Non-Disclosure Agreement (NDA) Legally protects all shared information. After initial contact.
2. Scoping Questionnaire Gathers the client's initial requirements and expectations. Before the pre-engagement meeting.
3. Scoping Document Summarizes the information gathered from the questionnaire. During the pre-engagement meeting.
4. Penetration Testing Proposal (Contract/SoW) The formal contract outlining the work, timeline, and cost. During the pre-engagement meeting.
5. Rules of Engagement (RoE) Defines the specific technical rules, scope, and contact procedures for the test. Before the kick-off meeting.
6. Contractors Agreement A "get out of jail free card" for physical assessments, providing proof of authorization. Before the kick-off meeting.
7. Reports The final deliverables documenting findings, created during and after the test. During and after the test.

## 3. The Three Main Stages of Pre-Engagement

### A. Scoping Questionnaire

This is the first information-gathering step. It helps define the client's needs and provides the data needed to estimate time and cost.

- Assessment Type: Asks the client to choose services like Internal/External Pentest, Web App Assessment, Red Team, Social Engineering, etc.
- Scope Details: Gathers specifics like the number of IPs, domains, applications, physical locations, and user roles to be tested.
- Testing Approach:
  Information Level: Black box (no info provided), Grey box (some info like URLs/IPs), or White box (full details and credentials).
  Evasiveness: Determines if the test should be stealthy (fully evasive) to test detection capabilities, loud (non-evasive), or a mix (hybrid-evasive).

### B. Pre-Engagement Meeting

A detailed discussion with the client to refine the scope and agree on all aspects of the test. The output of this meeting forms the Contract (SoW) and the Rules of Engagement (RoE).

- Key Discussion Points:
- Goals & Scope: Defining what success looks like and what is explicitly in-scope (IPs, domains) and out-of-scope.
- Methodologies: Agreeing on standards to follow (e.g., OSSTMM, OWASP).
  0 Timeline: Setting start/end dates and specifying allowed testing hours.
- Third Parties: Ensuring the client gets written permission from any hosting or cloud providers (e.g., AWS, Azure).
- Risks & Limitations: Informing the client of potential risks (e.g., system instability, user lockouts) and identifying critical systems to avoid.
  -Communication: Establishing primary points of contact, escalation paths, and communication channels (email, phone).

### C. Kick-Off Meeting

The final meeting before testing begins, involving all stakeholders (pentesters, client POCs, technical staff).

- Purpose: To review the RoE, confirm all details, and ensure everyone is ready.
- Key Activities:
  Explain the testing process, especially for non-technical participants.
  Discuss emergency procedures: how to report critical findings and how the client should respond to network issues.
  Remind the client of potential side effects like security alerts and log entries.

## 4. Special Case: Physical Assessments

If the engagement includes physical intrusion testing, a Contractors Agreement is mandatory.
This document serves as legal proof of authorization if the pentester is caught by employees or law enforcement.
It includes specific details like physical addresses, building names, floors, and room numbers that are in scope. It must be notarized.

---

## Q1: How many documents must be prepared in total for a penetration test?

Answer:

```
7
```

---

<table width="100%">
  <tr>
    <td align="right">
      <a href="../Vulnerability Assesment/README.md">Next: Vulnerability Assessment →</a>
    </td>
  </tr>
</table>
