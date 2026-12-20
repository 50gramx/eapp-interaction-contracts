# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Record Deal to work so I can use Portfolio.

  @EALC27191 @EAIV27050.uid @EAIV27175 @EAIV27184 @EAIV27185 @EAIV27172
  Scenario: Record Deal capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27175 (Competitor Id) is set to "test-value"
    And EAIV27184 (Competitor Outcome) is set to "test-value"
    And EAIV27185 (Competitor Deal) is set to "test-value"
    When capability EALC27191 (Record Deal) is invoked
    Then EAIV27172 (Competitor Answer) is not empty
