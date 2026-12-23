# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move Story On Board to work so I can use Portfolio.

  @EALC28930 @EAIV29131.key @EAIV29131.to @EAIV27050.uid @EAIV29131.base_revision @EAIV31101
  Scenario: Move Story On Board capability executes
    Given EAIV29131.key (EAIV29131.key) is set to "test-value"
    And EAIV29131.to (EAIV29131.to) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV29131.base_revision (EAIV29131.base_revision) is set to "test-value"
    When capability EALC28930 (Move Story On Board) is invoked
    Then EAIV31101 (Move Story Answer) is not empty
