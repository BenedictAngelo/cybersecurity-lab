# Post-Engagement Phase

This phase includes all activities performed after the active testing (exploitation, lateral movement, etc.) is complete. These steps are crucial for delivering value to the client and formally closing the project.

![Image 1](./images/1.png)

## 1. Cleanup

The first step after testing is to return the client's environment to its original state.

- Objective: Remove all traces of the penetration test to avoid leaving the client's systems in an altered or vulnerable state.
- Key Actions:
- Delete any tools, scripts, or payloads uploaded to target systems.
- Revert any configuration changes made (e.g., remove newly created user accounts, restore modified registry keys).
- Consult detailed engagement notes to ensure all actions are tracked and reversed.
- Reporting:
- All cleanup activities, successful or not, must be documented in the report's appendices.
- If an artifact cannot be removed (e.g., lost access to a system), the client must be notified immediately and it must be noted in the report.

## 2. Documentation and Reporting

This is one of the most critical deliverables of the engagement. All findings must be thoroughly documented before disconnecting from the client's network.

- Data Collection:
- Gather all evidence: screenshots, command output, scan results, and logs.
- Do not retain any Personally Identifiable Information (PII) or other sensitive data not essential for the report.
- Report Components:
- Executive Summary: A high-level, non-technical overview for management, focusing on business risk.
- Attack Chain: A narrative detailing how a compromise was achieved, from initial access to final objective.
- Detailed Findings: Each vulnerability should include:
- Risk Rating: (e.g., Critical, High, Medium, Low).
- Impact: What is the business impact of this vulnerability?
- Remediation: Actionable recommendations to fix the issue.
- Steps to Reproduce: Clear instructions for the client's team to validate the finding.
- References: Links to high-quality external resources (OWASP, CVEs, vendor advisories).
- Appendices: Contains supplementary data like the testing scope, compromised hosts/accounts, discovered ports, and system modifications.
- Deliverable Process: The first report sent to the client is a DRAFT version to allow for review and feedback.

## 3. Report Review Meeting

A meeting to discuss the draft report with the client.

- Purpose: Walk the client through the findings, answer questions, and clarify technical details.
- Attendees: Key stakeholders from both the client and the pentesting firm.
- Focus: Typically highlights the most critical findings and addresses specific client questions rather than reading the entire report.

## 4. Deliverable Acceptance

The formal process of finalizing the report.

- After the review meeting, feedback is incorporated into the report.
- A FINAL version is issued to the client.
- A FINAL report is often a requirement for compliance and audit purposes.

## 5. Post-Remediation Testing

Validating that the client has successfully fixed the reported vulnerabilities.

![Image 2](./images/2.png)

- Process: The pentester re-tests the specific findings that the client has marked as remediated.
- Deliverable: A post-remediation report is created, showing the status of each finding (e.g., Remediated, Not Remediated).
- Evidence: The report should include proof that the fix is effective (e.g., showing the original exploit no longer works).

## 6. Role of the Pentester in Remediation

A pentester must maintain independence and impartiality.

### DO

- Act as a trusted advisor.
- Provide general guidance on how to fix a class of vulnerability (e.g., "Implement input sanitization to prevent SQL Injection").
- Help the client's team understand the vulnerability.

### DO NOT

- Write or fix code for the client.
- Patch systems or apply configuration changes.
- Performing remediation creates a conflict of interest, as you would essentially be auditing your own work.

## 7. Data Retention

Handling the sensitive data collected during the test.

- Policy: Data retention and destruction procedures should be defined in the contract (Scope of Work).
- Best Practice: Retain evidence for a set period to answer future questions or assist with re-testing.
- Security:
- All retained data must be stored securely and encrypted at rest.
- All data must be wiped from the individual tester's machine.

## 8. Close Out

The final steps to conclude the project.

- Final Actions:
  Ensure all data is securely stored or destroyed per the policy.
  Handle final invoicing and payment.
- Follow-Up:
  Send a client satisfaction survey to gather feedback and improve future engagements.
- Key Takeaway: A client's positive experience with communication and professionalism is often more memorable than the technical complexity of the exploits used. Continuous improvement of soft skills is essential for a professional pentester.

---

## Q1. What designation do we typically give a report when it is first delivered to a client for a chance to review and comment? (One word)

Answer:

```
Draft
```

---

<table width="100%">
  <tr>
    <td align="left">
      <a href="../post-exploitation/README.md">← Previous: Post Exploitation</a>
    </td>
  </tr>
</table>
