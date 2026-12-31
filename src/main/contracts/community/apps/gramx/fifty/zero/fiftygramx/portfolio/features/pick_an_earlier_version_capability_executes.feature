# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick an earlier version to work so I can use Portfolio.

  @EALC79016 @EAIV79022
  Scenario: Pick an earlier version capability executes
    Given the Portfolio eApp is open
    When capability EALC79016 (Pick an earlier version) is invoked
    Then EAIV79022 (Version To Go Back To) is not empty
