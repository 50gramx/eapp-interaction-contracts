# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save general settings to work so I can use Portfolio.

  @EALC73050 @EAIV27050.uid @EAIV27128 @EAIV72040 @EAIV72041 @EAIV72042 @EAIV72043 @EAIV72044 @EAIV72045 @EAIV72046 @EAIV72049
  Scenario: Save general settings capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27128 (Settings Name) is set to "test-value"
    And EAIV72040 (Settings Item Key) is set to "test-value"
    And EAIV72041 (Settings Country) is set to "test-value"
    And EAIV72042 (Settings Time Zone) is set to "test-value"
    And EAIV72043 (Settings Working Days) is set to "test-value"
    And EAIV72044 (Settings Estimate Unit) is set to "test-value"
    And EAIV72045 (Settings Sprint Length) is set to "test-value"
    And EAIV72046 (Settings Languages) is set to "test-value"
    When capability EALC73050 (Save general settings) is invoked
    Then EAIV72049 (Settings General Answer) is not empty
