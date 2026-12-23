# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose ceremony kind PI planning to work so I can use Portfolio.

  @EALC73074 @EAIV27616
  Scenario: Choose ceremony kind PI planning capability executes
    Given the Portfolio eApp is open
    When capability EALC73074 (Choose ceremony kind PI planning) is invoked
    Then EAIV27616 (Ceremony Kind) is not empty
