# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team charter label Operational to work so I can use Portfolio.

  @EALC27461 @EAIV27412
  Scenario: Pick Team charter label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27461 (Pick Team charter label Operational) is invoked
    Then EAIV27412 (Team charter Label) is not empty
