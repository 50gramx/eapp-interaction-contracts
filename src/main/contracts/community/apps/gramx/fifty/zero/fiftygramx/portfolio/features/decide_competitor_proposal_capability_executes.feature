# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Decide Competitor Proposal to work so I can use Portfolio.

  @EALC27193 @EAIV27050.uid @EAIV27175 @EAIV27189 @EAIV27190 @EAIV27172
  Scenario: Decide Competitor Proposal capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27175 (Competitor Id) is set to "test-value"
    And EAIV27189 (Competitor Proposal Id) is set to "test-value"
    And EAIV27190 (Competitor Decision) is set to "test-value"
    When capability EALC27193 (Decide Competitor Proposal) is invoked
    Then EAIV27172 (Competitor Answer) is not empty
