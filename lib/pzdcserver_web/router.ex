defmodule PzdcserverWeb.Router do
  use PzdcserverWeb, :router
  import Phoenix.LiveDashboard.Router

  # *** pipelines ***

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {PzdcserverWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  # *** scopes ***

  scope "/", PzdcserverWeb do
    pipe_through :browser
  end

  scope "/dev" do
    pipe_through :browser
    live_dashboard "/dashboard", metrics: PzdcserverWeb.Telemetry
  end
end
