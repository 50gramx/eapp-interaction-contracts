# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick constraint kind negotiable to work so I can use Portfolio.

  @EALC27250 @EAIV27213
  Scenario: Pick constraint kind negotiable capability executes
    Given the Portfolio eApp is open
    When capability EALC27250 (Pick constraint kind negotiable) is invoked
    Then EAIV27213 (Solution Constraint Kind) is not empty
