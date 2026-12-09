# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team charter label Customer validated to work so I can use Portfolio.

  @EALC27459 @EAIV27412
  Scenario: Pick Team charter label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27459 (Pick Team charter label Customer validated) is invoked
    Then EAIV27412 (Team charter Label) is not empty
