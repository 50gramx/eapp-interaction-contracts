# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept Proposal to work so I can use Portfolio.

  @EALC27086 @EAIV27050.uid @EAIV27072 @EAIV27074
  Scenario: Accept Proposal capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27086 (Accept Proposal) is invoked
    Then EAIV27072 (Re-plan Answer) is not empty
    Then EAIV27074 (Proposals) is not empty
