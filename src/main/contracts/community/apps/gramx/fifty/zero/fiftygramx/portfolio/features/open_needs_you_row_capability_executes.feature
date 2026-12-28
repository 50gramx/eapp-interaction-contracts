# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Needs You Row to work so I can use Portfolio.

  @EALC76001 @EAIV76000
  Scenario: Open Needs You Row capability executes
    Given the Portfolio eApp is open
    When capability EALC76001 (Open Needs You Row) is invoked
    Then EAIV76000 (Needs You Row Goes To) is not empty
