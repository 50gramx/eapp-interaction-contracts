# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team charter label Human tested to work so I can use Portfolio.

  @EALC27458 @EAIV27412
  Scenario: Pick Team charter label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27458 (Pick Team charter label Human tested) is invoked
    Then EAIV27412 (Team charter Label) is not empty
