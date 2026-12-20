# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context label Designed to work so I can use Portfolio.

  @EALC27241 @EAIV27211
  Scenario: Pick context label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27241 (Pick context label Designed) is invoked
    Then EAIV27211 (Solution Context Label) is not empty
