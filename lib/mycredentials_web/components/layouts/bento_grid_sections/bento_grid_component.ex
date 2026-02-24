defmodule MycredentialsWeb.BentoComponent do
  @moduledoc """
  LiveComponent for the bento grid section. Loads JSON config, merges
  display-time overrides, and dispatches to the correct layout (1–3).

  ## Usage

      <%!-- Default (layout 1) --%>
      <.live_component module={MyAppWeb.BentoComponent} id="bento" />

      <%!-- Named config --%>
      <.live_component module={MyAppWeb.BentoComponent} id="bento" config_name="features" />

      <%!-- Switch layout at render time --%>
      <.live_component module={MyAppWeb.BentoComponent} id="bento"
        overrides={%{"layout" => 3}} />

      <%!-- Override heading and accent colour --%>
      <.live_component module={MyAppWeb.BentoComponent} id="bento"
        overrides={%{
          "eyebrow" => "Ship faster",
          "title"   => "Your full-stack toolkit",
          "theme"   => %{"accent" => %{"base" => "#34d399"}}
        }} />

  ## Layout reference

  | # | Grid          | Cells | Heading  | Card style | Tag colour |
  |---|---------------|-------|----------|------------|------------|
  | 1 | 3-col × 2-row | 4     | Centred  | Layered    | None       |
  | 2 | 6-col × 2-row | 4     | Left     | Simple     | Gray       |
  | 3 | 6-col × 2-row | 5     | Left     | Layered    | Accent     |

  ## Switching layouts with correct default cells

  When switching layouts programmatically, you likely want the matching
  default cells for that layout:

      alias MyApp.BentoConfig

      # Load defaults for layout 3 then save:
      BentoConfig.save(BentoConfig.defaults_for(3), "features", new_file: false)

  Or pass them as overrides:

      <.live_component module={MyAppWeb.BentoComponent} id="bento"
        overrides={BentoConfig.defaults_for(2)} />
  """

  use MycredentialsWeb, :live_component

  alias Mycredentials.BentoConfig
  alias MycredentialsWeb.BentoLayouts

  @valid_layouts 1..3

  @impl true
  def mount(socket) do
    {:ok, assign(socket, :save_result, nil)}
  end

  @impl true
  def update(assigns, socket) do
    config_name = Map.get(assigns, :config_name, "default")
    overrides   = Map.get(assigns, :overrides, %{})
    config      = BentoConfig.load(config_name) |> deep_merge(overrides)

    {:ok,
     socket
     |> assign(:config,        config)
     |> assign(:config_name,   config_name)
     |> assign(:meta,          config["_meta"] || %{})
     |> assign(:layout,        parse_layout(config["layout"]))
     |> assign(:eyebrow,       config["eyebrow"] || "")
     |> assign(:title,         config["title"] || "")
     |> assign(:heading_align, config["heading_align"] || "left")
     |> assign(:cells,         config["cells"] || [])
     |> assign(:vars_style,    css_vars_style(config))}
  end

  @impl true
  def handle_event("save_bento", params, socket) do
    overrides = Map.get(params, "overrides", %{})
    new_file? = Map.get(params, "new_file", false)

    case BentoConfig.save(overrides, socket.assigns.config_name, new_file: new_file?) do
      {:ok, %{path: path, config: config}} ->
        {:noreply,
         socket
         |> assign(:config,        config)
         |> assign(:meta,          config["_meta"])
         |> assign(:layout,        parse_layout(config["layout"]))
         |> assign(:eyebrow,       config["eyebrow"] || "")
         |> assign(:title,         config["title"] || "")
         |> assign(:heading_align, config["heading_align"] || "left")
         |> assign(:cells,         config["cells"] || [])
         |> assign(:vars_style,    css_vars_style(config))
         |> assign(:save_result,   {:ok, path})}

      {:error, reason} ->
        {:noreply, assign(socket, :save_result, {:error, reason})}
    end
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div style={@vars_style}>
      <%!-- Dev badge --%>
      <div
        :if={Application.get_env(:my_app, :env) == :dev}
        class="fixed top-2 left-1/2 -translate-x-1/2 z-[9999] rounded bg-black/80 px-2 py-0.5 text-xs text-white font-mono pointer-events-none"
      >
        bento:<%= @layout %> · <%= @meta["name"] %> · v<%= @meta["version"] %>
      </div>

      <%= render_layout(assigns) %>
    </div>
    """
  end

  defp render_layout(%{layout: 1} = a), do: BentoLayouts.layout_1(a)
  defp render_layout(%{layout: 2} = a), do: BentoLayouts.layout_2(a)
  defp render_layout(%{layout: 3} = a), do: BentoLayouts.layout_3(a)
  defp render_layout(a),                do: BentoLayouts.layout_1(a)

  defp css_vars_style(config) do
    acc = get_in(config, ["theme", "accent"]) || %{}

    """
    --bento-accent: #{acc["base"] || "#818cf8"};
    --bento-accent-hover: #{acc["hover"] || "#a5b4fc"};
    """
  end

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
