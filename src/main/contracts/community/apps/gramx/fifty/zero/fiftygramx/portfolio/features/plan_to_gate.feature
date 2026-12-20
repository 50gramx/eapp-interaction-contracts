Feature: From a theme to a story that may start
  The release-1 walk through the app. The same rules are proven against the
  operator itself in epn-operators-private operators/portfolio/v1/features
  (02_ladder, 03_pi_planning, 04_gate); this feature proves the pages drive them.

  Background:
    Given the Portfolio eApp is open on the Themes page
    And the gramx has no themes

  Scenario: an empty company is told where to start
    Then the themes list says "No themes yet. Start with one: what is the company trying to achieve?"

  Scenario: the ladder is built from the pages
    When I tap "New theme" and enter the title "Online booking" and tap "Create a theme"
    And I open "Online booking" and tap "Add inside" and create a product "Clinic app"
    And I open "Clinic app" and create an epic "Patients book themselves"
    And I open the epic and create a PI "PI 1", in it a sprint "Sprint 1", in it a story "Patient books an open slot"
    Then the epic's page shows 1 story, 0 done

  Scenario: a story in an uncommitted sprint may not start
    Given the ladder above
    When I open the story "Patient books an open slot" and tap "Can work start?"
    Then "Work may start" reads false
    And the reason names the sprint and says to plan the epic and commit the sprint

  Scenario: planning lists what still needs an owner
    Given the ladder above
    When I open the epic and tap "Plan this epic"
    Then "Still to plan" lists the story "Patient books an open slot"

  Scenario: a sprint with an unowned story cannot be committed
    Given the ladder above
    When I open the sprint and tap "Commit this sprint" and confirm
    Then the sprint page shows why: no operator has committed to the story
