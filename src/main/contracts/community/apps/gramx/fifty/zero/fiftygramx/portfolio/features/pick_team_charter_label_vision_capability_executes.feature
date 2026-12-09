# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team charter label Vision to work so I can use Portfolio.

  @EALC27454 @EAIV27412
  Scenario: Pick Team charter label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27454 (Pick Team charter label Vision) is invoked
    Then EAIV27412 (Team charter Label) is not empty
