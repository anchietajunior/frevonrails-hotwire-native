class ConfigurationsController < ApplicationController
  # skip_before_action :authenticate_user!

  def ios
    render json: {
      settings: {},
      rules: [
        {
          patterns: [
            "/new$",
            "/edit$"
          ],
          properties: {
            context: "modal"
          }
        },
        {
          patterns: [
            "^/posts$"
          ],
          properties: {
            context: "default",
            presentation: "replace_root",
            pull_to_refresh_enabled: true
          }
        },
        {
          patterns: [
            "^/posts/\\d+$"
          ],
          properties: {
            context: "default",
            presentation: "push"
          }
        }
      ]
    }
  end
end
