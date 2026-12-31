# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Decide on the proposal to work so I can use Portfolio.

  @EALC79015 @EAIV27050.uid @EAIV79013 @EAIV79035 @EAIV79005.eamvt79049.eamvt79046.eamvt79009 @EAIV79021 @EAIV79007
  Scenario: Decide on the proposal capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79013 (Open SOP Id) is set to "test-value"
    And EAIV79035 (SOP Decision) is set to "test-value"
    And EAIV79005.eamvt79049.eamvt79046.eamvt79009 (EAIV79005.eamvt79049.eamvt79046.eamvt79009) is set to "test-value"
    And EAIV79021 (SOP Decision Note) is set to "test-value"
    When capability EALC79015 (Decide on the proposal) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
