defmodule MycredentialsWeb.HeroComponent do
  @moduledoc """
  LiveComponent that loads hero config from JSON, applies optional display-time
  overrides, injects theme as CSS custom properties, and dispatches to the
  correct layout template (1–12) via `HeroLayouts`.

  ## Switching layouts

  Set `"layout"` in the JSON config or pass it as an override:

      <.live_component module={HeroComponent} id="hero"
        overrides={%{"layout" => 6}} />

  ## Persisting a layout switch

      HeroConfig.save(%{"layout" => 6}, "homepage", new_file: false)

  ## All options

      <.live_component
        module={MyAppWeb.HeroComponent}
        id="hero"
        config_name="homepage"   # which JSON file to load (default: "default")
        overrides={%{            # deep-merged at render time, NOT persisted
          "layout"  => 11,
          "title"   => "Custom Title",
          "theme"   => %{"accent" => %{"base" => "#10b981"}}
        }}
      />
  """

  use MycredentialsWeb, :live_component

  alias Mycredentials.HeroConfig
  alias MycredentialsWeb.HeroLayouts

  @valid_layouts 1..12

  # ---------------------------------------------------------------------------
  # Lifecycle
  # ---------------------------------------------------------------------------

  @impl true
  def mount(socket) do
    {:ok, assign(socket, :save_result, nil)}
  end

  @impl true
  def update(assigns, socket) do
    config_name = Map.get(assigns, :config_name, "default")
    overrides   = Map.get(assigns, :overrides, %{})
    config      = HeroConfig.load(config_name) |> deep_merge(overrides)

    theme  = config["theme"] || %{}
    layout = parse_layout(config["layout"])

    {:ok,
     socket
     |> assign(:config,           config)
     |> assign(:config_name,      config_name)
     |> assign(:meta,             config["_meta"] || %{})
     |> assign(:layout,           layout)
     # Content slots (passed flat into layout templates)
     |> assign(:nav,              config["nav"] || %{})
     |> assign(:badge,            config["badge"] || %{})
     |> assign(:title,            config["title"] || "")
     |> assign(:subtitle,         config["subtitle"] || "")
     |> assign(:primary_cta,      config["primary_cta"] || %{})
     |> assign(:secondary_cta,    config["secondary_cta"] || %{})
     |> assign(:media,            config["media"] || %{})
     # Theme → pre-built style strings
     |> assign(:vars_style,       css_vars_style(theme))
     |> assign(:blob_top_style,   blob_style(theme, "top"))
     |> assign(:blob_bottom_style, blob_style(theme, "bottom"))}
  end

  # ---------------------------------------------------------------------------
  # Events
  # ---------------------------------------------------------------------------

  @impl true
  def handle_event("save_hero", params, socket) do
    overrides = Map.get(params, "overrides", %{})
    new_file? = Map.get(params, "new_file", false)

    case HeroConfig.save(overrides, socket.assigns.config_name, new_file: new_file?) do
      {:ok, %{path: path, config: config}} ->
        theme  = config["theme"] || %{}
        layout = parse_layout(config["layout"])

        {:noreply,
         socket
         |> assign(:config,            config)
         |> assign(:meta,              config["_meta"])
         |> assign(:layout,            layout)
         |> assign(:nav,               config["nav"] || %{})
         |> assign(:badge,             config["badge"] || %{})
         |> assign(:title,             config["title"] || "")
         |> assign(:subtitle,          config["subtitle"] || "")
         |> assign(:primary_cta,       config["primary_cta"] || %{})
         |> assign(:secondary_cta,     config["secondary_cta"] || %{})
         |> assign(:media,             config["media"] || %{})
         |> assign(:vars_style,        css_vars_style(theme))
         |> assign(:blob_top_style,    blob_style(theme, "top"))
         |> assign(:blob_bottom_style, blob_style(theme, "bottom"))
         |> assign(:save_result,       {:ok, path})}

      {:error, reason} ->
        {:noreply, assign(socket, :save_result, {:error, reason})}
    end
  end

  # ---------------------------------------------------------------------------
  # Render — injects CSS vars on wrapper, dispatches to layout function
  # ---------------------------------------------------------------------------

  @impl true
  def render(assigns) do
    ~H"""
    <div style={@vars_style}>
      <%!-- Dev badge --%>
      <div
        :if={Application.get_env(:my_app, :env) == :dev}
        class="fixed bottom-4 right-4 z-[9999] rounded bg-black/80 px-3 py-1 text-xs text-white font-mono"
      >
        layout:<%= @layout %> · <%= @meta["name"] %> · v<%= @meta["version"] %> · <%= @meta["revision_id"] %>
      </div>

      <%!-- Layout dispatch --%>
      <%= render_layout(assigns) %>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout dispatch
  # ---------------------------------------------------------------------------

  defp render_layout(%{layout: 1}  = a), do: HeroLayouts.layout_1(a)
  defp render_layout(%{layout: 2}  = a), do: HeroLayouts.layout_2(a)
  defp render_layout(%{layout: 3}  = a), do: HeroLayouts.layout_3(a)
  defp render_layout(%{layout: 4}  = a), do: HeroLayouts.layout_4(a)
  defp render_layout(%{layout: 5}  = a), do: HeroLayouts.layout_5(a)
  defp render_layout(%{layout: 6}  = a), do: HeroLayouts.layout_6(a)
  defp render_layout(%{layout: 7}  = a), do: HeroLayouts.layout_7(a)
  defp render_layout(%{layout: 8}  = a), do: HeroLayouts.layout_8(a)
  defp render_layout(%{layout: 9}  = a), do: HeroLayouts.layout_9(a)
  defp render_layout(%{layout: 10} = a), do: HeroLayouts.layout_10(a)
  defp render_layout(%{layout: 11} = a), do: HeroLayouts.layout_11(a)
  defp render_layout(%{layout: 12} = a), do: HeroLayouts.layout_12(a)
  # Fallback to layout 1 for any unexpected value
  defp render_layout(a),                 do: HeroLayouts.layout_1(a)

  # ---------------------------------------------------------------------------
  # Style builders
  # ---------------------------------------------------------------------------

  defp css_vars_style(theme) do
    acc  = theme["accent"]  || %{}
    text = theme["text"]    || %{}
    ring = theme["ring"]    || %{}

    """
    --hero-accent: #{acc["base"]    || "#6366f1"};
    --hero-accent-hover: #{acc["hover"]   || "#818cf8"};
    --hero-accent-outline: #{acc["outline"] || "#6366f1"};
    --hero-text-title: #{text["title"]    || "#ffffff"};
    --hero-text-subtitle: #{text["subtitle"] || "#9ca3af"};
    --hero-text-badge: #{text["badge"]    || "#9ca3af"};
    --hero-text-scta: #{text["secondary_cta"] || "#ffffff"};
    --hero-ring: #{ring["base"]  || "rgba(255,255,255,0.10)"};
    --hero-ring-hover: #{ring["hover"] || "rgba(255,255,255,0.20)"};
    """
  end

  defp blob_style(theme, position) do
    g = get_in(theme, ["gradient", position]) || %{}

    from      = g["from"]      || "#ff80b5"
    to        = g["to"]        || "#9089fc"
    opacity   = g["opacity"]   || "0.30"
    direction = g["direction"] || "to top right"

    clip = "polygon(74.1% 44.1%, 100% 61.6%, 97.5% 26.9%, 85.5% 0.1%, 80.7% 2%, " <>
           "72.5% 32.5%, 60.2% 62.4%, 52.4% 68.1%, 47.5% 58.3%, 45.2% 34.5%, " <>
           "27.5% 76.7%, 0.1% 64.9%, 17.9% 100%, 27.6% 76.8%, 76.1% 97.7%, 74.1% 44.1%)"

    "clip-path: #{clip}; " <>
    "background: linear-gradient(#{direction}, #{from}, #{to}); " <>
    "opacity: #{opacity};"
  end

  # ---------------------------------------------------------------------------
  # Private
  # ---------------------------------------------------------------------------

  defp parse_layout(val) when val in @valid_layouts, do: val
  defp parse_layout(val) when is_binary(val) do
    case Integer.parse(val) do
      {n, ""} when n in @valid_layouts -> n
      _ -> 1
    end
  end
  defp parse_layout(_), do: 1

  defp deep_merge(base, overrides) when is_map(base) and is_map(overrides) do
    Map.merge(base, overrides, fn _k, v1, v2 ->
      if is_map(v1) and is_map(v2), do: deep_merge(v1, v2), else: v2
    end)
  end

  defp deep_merge(_base, overrides), do: overrides
end
