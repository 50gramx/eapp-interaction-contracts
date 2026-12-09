# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Value streams section Improvement items (to the backlog) to work so I can use Portfolio.

  @EALC27470 @EAIV27426
  Scenario: Pick Value streams section Improvement items (to the backlog) capability executes
    Given the Portfolio eApp is open
    When capability EALC27470 (Pick Value streams section Improvement items (to the backlog)) is invoked
    Then EAIV27426 (Value streams Section Key) is not empty
