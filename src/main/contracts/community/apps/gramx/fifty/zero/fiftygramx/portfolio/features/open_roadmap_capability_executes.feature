# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Roadmap to work so I can use Portfolio.

  @EALC27336 @EAIV27295
  Scenario: Open Roadmap capability executes
    Given the Portfolio eApp is open
    When capability EALC27336 (Open Roadmap) is invoked
    Then EAIV27295 (Roadmap Solution List) is not empty
