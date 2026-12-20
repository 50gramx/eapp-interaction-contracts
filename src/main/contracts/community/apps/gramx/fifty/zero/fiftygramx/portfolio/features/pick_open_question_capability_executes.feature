# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick open question to work so I can use Portfolio.

  @EALC27255 @EAIV27221
  Scenario: Pick open question capability executes
    Given the Portfolio eApp is open
    When capability EALC27255 (Pick open question) is invoked
    Then EAIV27221 (Solution Question Id) is not empty
