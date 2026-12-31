# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Put an SOP away to work so I can use Portfolio.

  @EALC79021 @EAIV27050.uid @EAIV79013 @EAIV79005.eamvt79049.eamvt79025 @EAIV79007
  Scenario: Put an SOP away capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79013 (Open SOP Id) is set to "test-value"
    And EAIV79005.eamvt79049.eamvt79025 (EAIV79005.eamvt79049.eamvt79025) is set to "test-value"
    When capability EALC79021 (Put an SOP away) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
