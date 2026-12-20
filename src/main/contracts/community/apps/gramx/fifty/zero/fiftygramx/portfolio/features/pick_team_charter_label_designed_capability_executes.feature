# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team charter label Designed to work so I can use Portfolio.

  @EALC27455 @EAIV27412
  Scenario: Pick Team charter label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27455 (Pick Team charter label Designed) is invoked
    Then EAIV27412 (Team charter Label) is not empty
