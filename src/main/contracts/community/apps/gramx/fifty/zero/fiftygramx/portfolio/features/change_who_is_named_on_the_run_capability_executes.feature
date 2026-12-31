# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change who is named on the run to work so I can use Portfolio.

  @EALC79040 @EAIV27050.uid @EAIV79014 @EAIV79032 @EAIV79033 @EAIV79007
  Scenario: Change who is named on the run capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79014 (Open Run Id) is set to "test-value"
    And EAIV79032 (Named Person) is set to "test-value"
    And EAIV79033 (Named Person Action) is set to "test-value"
    When capability EALC79040 (Change who is named on the run) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
