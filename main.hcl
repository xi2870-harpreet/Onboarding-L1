resource "lab" "main" {
  title       = "support-onboarding"
  description = "Outline the lab's learning objectives, topics, and prerequisites."

  layout = resource.layout.single_panel

  settings {
    theme = "modern-dark"

    timelimit {
      duration   = "15m"
      show_timer = true
    }

    idle {
      enabled      = true
      timeout      = "5m"
      show_warning = true
    }

    controls {
      show_stop = true
    }
  }
  content {
    chapter "__default" {
      title = "Default"
      page "introduction-to-support" {
        title     = "Introduction to Support"
        reference = resource.page.introduction-to-support
      }
      page "notifications" {
        title     = "Notifications"
        reference = resource.page.notifications
      }
    }
  }
}
