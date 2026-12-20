# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Elastic
  # As a user, I want Check Admission to work so I can use Elastic.

  @EALC72005 @EAIV72009 @EAIV72010 @EAIV72011 @EAIV72012 @EAIV72013 @EAIV72015
  Scenario: Check Admission capability executes
    Given EAIV72009 (Admission Box) is set to "test-value"
    And EAIV72010 (Admission Buying Only) is set to "test-value"
    And EAIV72011 (Admission Covered) is set to "test-value"
    And EAIV72012 (Admission Budget Allows) is set to "test-value"
    And EAIV72013 (Admission Countries) is set to "test-value"
    When capability EALC72005 (Check Admission) is invoked
    Then EAIV72015 (Admission Answer) is not empty
