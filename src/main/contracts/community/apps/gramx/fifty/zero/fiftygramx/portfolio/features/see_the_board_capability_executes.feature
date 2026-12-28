# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want See The Board to work so I can use Portfolio.

  @EALC76007 @EAIV76004
  Scenario: See The Board capability executes
    Given the Portfolio eApp is open
    When capability EALC76007 (See The Board) is invoked
    Then EAIV76004 (Board View) is not empty
