Feature: Open Portfolio
  As a person planning software in my gramx
  I want the Portfolio eApp to open
  So that I can see the company's themes and where each stands

  # Universal smoke scenario. Graded by the host instrumentation at visual and
  # structural (page-level) levels.
  Scenario: open the app
    Given the Portfolio eApp is installed
    When I open the app from the library
    Then the Themes page renders
    And a screenshot is captured as visual evidence
