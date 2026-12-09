# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Commit the selected sprint to work so I can use Portfolio.

  @EALC27541 @EAIV27516 @EAIV27519
  Scenario: Commit the selected sprint capability executes
    Given EAIV27516 (Selected item id) is set to "test-value"
    When capability EALC27541 (Commit the selected sprint) is invoked
    Then EAIV27519 (Sprint commit answer) is not empty
