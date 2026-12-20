# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Competitor Profile to work so I can use Portfolio.

  @EALC27190 @EAIV27050.uid @EAIV27175 @EAIV27178 @EAIV27179 @EAIV27180 @EAIV27181 @EAIV27172
  Scenario: Save Competitor Profile capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27175 (Competitor Id) is set to "test-value"
    And EAIV27178 (Competitor Price) is set to "test-value"
    And EAIV27179 (Competitor Strength) is set to "test-value"
    And EAIV27180 (Competitor Weakness) is set to "test-value"
    And EAIV27181 (Competitor Momentum) is set to "test-value"
    When capability EALC27190 (Save Competitor Profile) is invoked
    Then EAIV27172 (Competitor Answer) is not empty
