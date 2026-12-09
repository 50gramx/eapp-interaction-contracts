# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision label Designed to work so I can use Portfolio.

  @EALC27133 @EAIV27141
  Scenario: Pick vision label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27133 (Pick vision label Designed) is invoked
    Then EAIV27141 (Vision Label) is not empty
