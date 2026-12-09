# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Propose Competitor Change to work so I can use Portfolio.

  @EALC27192 @EAIV27175 @EAIV27186 @EAIV27187 @EAIV27188 @EAIV27172
  Scenario: Propose Competitor Change capability executes
    Given EAIV27175 (Competitor Id) is set to "test-value"
    And EAIV27186 (Competitor Field) is set to "test-value"
    And EAIV27187 (Competitor Value) is set to "test-value"
    And EAIV27188 (Competitor Proposal Source) is set to "test-value"
    When capability EALC27192 (Propose Competitor Change) is invoked
    Then EAIV27172 (Competitor Answer) is not empty
