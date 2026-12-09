# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Study to work so I can use Portfolio.

  @EALC27359 @EAIV27312
  Scenario: Pick Study capability executes
    Given the Portfolio eApp is open
    When capability EALC27359 (Pick Study) is invoked
    Then EAIV27312 (Research log Id) is not empty
