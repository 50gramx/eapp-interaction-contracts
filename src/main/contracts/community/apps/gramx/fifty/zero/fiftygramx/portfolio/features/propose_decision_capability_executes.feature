# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Propose Decision to work so I can use Portfolio.

  @EALC27623 @EAIV27050.uid @EAIV27599 @EAIV27600 @EAIV27601 @EAIV27602 @EAIV27597
  Scenario: Propose Decision capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27599 (Decision Title) is set to "test-value"
    And EAIV27600 (Decision Context) is set to "hello from scenario test"
    And EAIV27601 (Decision Text) is set to "hello from scenario test"
    And EAIV27602 (Decision Consequences) is set to "test-value"
    When capability EALC27623 (Propose Decision) is invoked
    Then EAIV27597 (Runway Answer) is not empty
