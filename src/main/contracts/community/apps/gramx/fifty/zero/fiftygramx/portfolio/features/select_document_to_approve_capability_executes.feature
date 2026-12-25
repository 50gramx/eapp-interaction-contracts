# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Select Document To Approve to work so I can use Portfolio.

  @EALC73248 @EAIV73217 @EAIV73218 @EAIV73219
  Scenario: Select Document To Approve capability executes
    Given the Portfolio eApp is open
    When capability EALC73248 (Select Document To Approve) is invoked
    Then EAIV73217 (Selected Document) is not empty
    Then EAIV73218 (Selected Document Title) is not empty
    Then EAIV73219 (Selected Document Can Be Asked) is not empty
