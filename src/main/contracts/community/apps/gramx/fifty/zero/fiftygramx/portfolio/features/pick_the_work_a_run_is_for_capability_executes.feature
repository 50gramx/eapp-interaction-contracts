# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick the work a run is for to work so I can use Portfolio.

  @EALC79025 @EAIV79025
  Scenario: Pick the work a run is for capability executes
    Given the Portfolio eApp is open
    When capability EALC79025 (Pick the work a run is for) is invoked
    Then EAIV79025 (Run Work Id) is not empty
