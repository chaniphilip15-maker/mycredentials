defmodule MycredentialsWeb.LandingPage do
  use MycredentialsWeb, :live_view

  @impl true
  def render(assigns) do
    ~H"""
      <.live_component module={MycredentialsWeb.HeroComponent} id="hero" config_name="homepage" />
      <.live_component module={MycredentialsWeb.FeatureComponent} id="features" config_name="features" />
      <.live_component module={MycredentialsWeb.ContentComponent} id="content" config_name="about" />
      <.live_component module={MycredentialsWeb.FeatureComponent} id="impact" config_name="impact" />

    """
  end

   @impl true
  def mount(_params, _session, socket) do

    {:ok, socket}
  end

end
