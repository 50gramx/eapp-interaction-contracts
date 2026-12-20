# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick TOWS strategies label Designed to work so I can use Portfolio.

  @EALC27518 @EAIV27486
  Scenario: Pick TOWS strategies label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27518 (Pick TOWS strategies label Designed) is invoked
    Then EAIV27486 (TOWS strategies Label) is not empty
