# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Roadmap to work so I can use Portfolio.

  @EALC27336 @EAIV27050.uid @EAIV27295
  Scenario: Open Roadmap capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27336 (Open Roadmap) is invoked
    Then EAIV27295 (Product List) is not empty
