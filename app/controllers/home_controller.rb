# frozen_string_literal: true

class HomeController < InertiaController
  skip_before_action :authenticate
  before_action :perform_authentication

  def index
    fresh_when etag: "home-v1", last_modified: Time.utc(2026, 1, 1)
  end
end

