# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Setup
  # As a user, I want Propose Setting to work so I can use Setup.

  @EALC67112 @EAIV67116 @EAIV67115 @EAIV67118 @EAIV67112
  Scenario: Propose Setting capability executes
    Given EAIV67116 (Setting Gramx Input) is set to "test-value"
    And EAIV67115 (Setting Version Input) is set to "test-value"
    And EAIV67118 (Setting Values Text) is set to "test-value"
    When capability EALC67112 (Propose Setting) is invoked
    Then EAIV67112 (Settings Propose Answer) is not empty
