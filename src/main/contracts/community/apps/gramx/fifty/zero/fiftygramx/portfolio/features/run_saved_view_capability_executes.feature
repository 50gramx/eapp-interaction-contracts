# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Run saved view to work so I can use Portfolio.

  @EALC27535 @EAIV27515 @EAIV27513
  Scenario: Run saved view capability executes
    Given the Portfolio eApp is open
    When capability EALC27535 (Run saved view) is invoked
    Then EAIV27515 (Selected saved view id) is not empty
    Then EAIV27513 (Search query) is not empty
