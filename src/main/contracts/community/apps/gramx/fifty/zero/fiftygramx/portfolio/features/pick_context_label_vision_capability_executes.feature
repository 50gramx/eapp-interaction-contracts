# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context label Vision to work so I can use Portfolio.

  @EALC27240 @EAIV27211
  Scenario: Pick context label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27240 (Pick context label Vision) is invoked
    Then EAIV27211 (Solution Context Label) is not empty
