# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick key result to work so I can use Portfolio.

  @EALC27163 @EAIV27154 @EAIV27155 @EAIV27156 @EAIV27157 @EAIV27158 @EAIV27159 @EAIV27160
  Scenario: Pick key result capability executes
    Given the Portfolio eApp is open
    When capability EALC27163 (Pick key result) is invoked
    Then EAIV27154 (Key Result Id) is not empty
    Then EAIV27155 (Key Result Name) is not empty
    Then EAIV27156 (Key Result Target) is not empty
    Then EAIV27157 (Key Result Actual) is not empty
    Then EAIV27158 (Key Result Unit) is not empty
    Then EAIV27159 (Key Result Source) is not empty
    Then EAIV27160 (Key Result Direction) is not empty
