# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start from an example to work so I can use Portfolio.

  @EALC79010 @EAIV27050.uid @EAIV79015 @EAIV79015 @EAIV79007
  Scenario: Start from an example capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79015 (Example Chosen) is set to "test-value"
    When capability EALC79010 (Start from an example) is invoked
    Then EAIV79015 (Example Chosen) is not empty
    Then EAIV79007 (How We Work Action Answer) is not empty
