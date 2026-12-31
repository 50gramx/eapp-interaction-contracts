# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move the run to the new version to work so I can use Portfolio.

  @EALC79037 @EAIV27050.uid @EAIV79014 @EAIV79007
  Scenario: Move the run to the new version capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79014 (Open Run Id) is set to "test-value"
    When capability EALC79037 (Move the run to the new version) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
