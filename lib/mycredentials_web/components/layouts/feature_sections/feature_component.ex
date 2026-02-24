defmodule MycredentialsWeb.FeatureComponent do
  @moduledoc """
  LiveComponent for feature sections.

  Loads JSON config, merges display-time overrides, injects CSS custom
  properties for accent colour, and dispatches to the correct layout (1–15).

  ## Usage

      <%!-- Default (layout 1 — text + inline list left, screenshot right) --%>
      <.live_component module={MyAppWeb.FeatureComponent} id="features" />

      <%!-- Named config --%>
      <.live_component module={MyAppWeb.FeatureComponent}
        id="features" config_name="homepage_features" />

      <%!-- Display-time overrides --%>
      <.live_component module={MyAppWeb.FeatureComponent}
        id="features"
        overrides={%{
          "layout"  => 7,
          "title"   => "Everything in one place",
          "features" => [
            %{"icon" => "inbox",  "title" => "Unified inbox",    "body" => "...", "link" => %{"label" => "Learn more", "href" => "/inbox"}},
            %{"icon" => "users",  "title" => "Team management",  "body" => "...", "link" => %{"label" => "Learn more", "href" => "/team"}},
            %{"icon" => "pencil", "title" => "Rich text editor", "body" => "...", "link" => %{"label" => "Learn more", "href" => "/editor"}}
          ]
        }} />

  ## Layout quick reference

  | #  | Structure                                   | Screenshot      | Items        |
  |----|---------------------------------------------|-----------------|--------------|
  | 1  | Text+list left, screenshot right            | right           | inline icon  |
  | 2  | Centred head + fading screenshot + 3-col    | fading top      | inline icon  |
  | 3  | Same as layout 2                            | fading top      | inline icon  |
  | 4  | Large title + framed screenshot only        | framed          | none         |
  | 5  | Centred head + 3-col cards with links       | none            | card+link    |
  | 6  | Screenshot left + text+list right           | left            | inline icon  |
  | 7  | Left head + 3-col tile cards with links     | none            | tile+link    |
  | 8  | Dark rounded card, shot spanning rows       | card rows       | inline icon  |
  | 9  | Text+list left + indigo panel+shot right    | indigo panel    | inline icon  |
  | 10 | Text+CTA+quote left, screenshot right       | right           | none         |
  | 11 | 2/5 heading + 3/5 tile 2×2 card grid       | none            | tile, no link|
  | 12 | Text+list left + indigo panel+code right    | indigo code     | inline icon  |
  | 13 | 2/5 eyebrow+head + 3/5 checklist grid      | none            | checklist    |
  | 14 | Left heading + 3-col plain text grid        | none            | plain        |
  | 15 | Centred head + 2-col absolute tile grid     | none            | tile abs     |

  ## Icon keys

  **20px filled** (inline layouts 1, 2, 3, 6, 8, 9, 12):
  `cloud_upload`, `padlock`, `server_stack`, `arrows_rotate`, `fingerprint`, `cog`

  **Checkmark only** (layout 13 — set icon to anything, checkmark always shown):
  All items in layout 13 show a checkmark regardless of icon value.

  **24px outline tiles** (tile layouts 7, 11, 15):
  `inbox`, `users`, `trash`, `pencil`, `chat`, `heart`,
  `upload`, `lock`, `arrows_rotate_24`, `security`

  ## Layout 12 — code panel

  Layout 12 shows a mock code editor in the right column. Configure the tab bar
  via `code_tabs`:

      "code_tabs" => [
        %{"filename" => "MyComponent.jsx", "active" => true},
        %{"filename" => "App.jsx",         "active" => false}
      ]

  The code editor body is an empty slot — add syntax-highlighted markup via the
  component's inner_block when embedding in a parent template.

  ## Layout 10 — CTA + blockquote

  Layout 10 adds a CTA button and pull-quote below the heading:

      "cta" => %{"label" => "Get started", "href" => "/signup"}
      "blockquote" => %{
        "quote"  => "Vel ultricies morbi odio facilisi...",
        "author" => %{
          "name"       => "Maria Hill",
          "role"       => "Marketing Manager",
          "avatar_url" => "https://..."
        }
      }

  ## CSS custom properties

      --feat-accent        eyebrow / icon / link / CTA button colour
      --feat-accent-hover  link hover colour (used on "Learn more" links)
  """

  use MycredentialsWeb, :live_component

  alias Mycredentials.FeatureConfig
  alias MycredentialsWeb.FeatureLayouts

  @valid_layouts 1..15

  @impl true
  def mount(socket) do
    {:ok, assign(socket, :save_result, nil)}
  end

  @impl true
  def update(assigns, socket) do
    config_name = Map.get(assigns, :config_name, "default")
    overrides   = Map.get(assigns, :overrides, %{})
    config      = FeatureConfig.load(config_name) |> deep_merge(overrides)

    {:ok,
     socket
     |> assign(:config,          config)
     |> assign(:config_name,     config_name)
     |> assign(:meta,            config["_meta"] || %{})
     |> assign(:layout,          parse_layout(config["layout"]))
     |> assign(:eyebrow,         config["eyebrow"])
     |> assign(:title,           config["title"] || "")
     |> assign(:lead,            config["lead"])
     |> assign(:screenshot_url,  config["screenshot_url"])
     |> assign(:screenshot_alt,  config["screenshot_alt"] || "")
     |> assign(:features,        config["features"] || [])
     |> assign(:cta,             config["cta"])
     |> assign(:blockquote,      config["blockquote"])
     |> assign(:code_tabs,       config["code_tabs"] || [])
     |> assign(:vars_style,      css_vars_style(config))}
  end

  @impl true
  def handle_event("save_feature", params, socket) do
    overrides = Map.get(params, "overrides", %{})
    new_file? = Map.get(params, "new_file", false)

    case FeatureConfig.save(overrides, socket.assigns.config_name, new_file: new_file?) do
      {:ok, %{path: path, config: config}} ->
        {:noreply,
         socket
         |> assign(:config,         config)
         |> assign(:meta,           config["_meta"])
         |> assign(:layout,         parse_layout(config["layout"]))
         |> assign(:eyebrow,        config["eyebrow"])
         |> assign(:title,          config["title"] || "")
         |> assign(:lead,           config["lead"])
         |> assign(:screenshot_url, config["screenshot_url"])
         |> assign(:screenshot_alt, config["screenshot_alt"] || "")
         |> assign(:features,       config["features"] || [])
         |> assign(:cta,            config["cta"])
         |> assign(:blockquote,     config["blockquote"])
         |> assign(:code_tabs,      config["code_tabs"] || [])
         |> assign(:vars_style,     css_vars_style(config))
         |> assign(:save_result,    {:ok, path})}

      {:error, reason} ->
        {:noreply, assign(socket, :save_result, {:error, reason})}
    end
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div style={@vars_style}>
      <%!-- Dev badge (only in :dev) --%>
      <div
        :if={Application.get_env(:my_app, :env) == :dev}
        class="fixed top-2 left-4 z-[9999] rounded bg-black/80 px-2 py-0.5 text-xs text-white font-mono pointer-events-none"
      >
        feat:<%= @layout %> · <%= @meta["name"] %> · v<%= @meta["version"] %>
      </div>

      <%= render_layout(assigns) %>
    </div>
    """
  end

  defp render_layout(%{layout: 1}  = a), do: FeatureLayouts.layout_1(a)
  defp render_layout(%{layout: 2}  = a), do: FeatureLayouts.layout_2(a)
  defp render_layout(%{layout: 3}  = a), do: FeatureLayouts.layout_3(a)
  defp render_layout(%{layout: 4}  = a), do: FeatureLayouts.layout_4(a)
  defp render_layout(%{layout: 5}  = a), do: FeatureLayouts.layout_5(a)
  defp render_layout(%{layout: 6}  = a), do: FeatureLayouts.layout_6(a)
  defp render_layout(%{layout: 7}  = a), do: FeatureLayouts.layout_7(a)
  defp render_layout(%{layout: 8}  = a), do: FeatureLayouts.layout_8(a)
  defp render_layout(%{layout: 9}  = a), do: FeatureLayouts.layout_9(a)
  defp render_layout(%{layout: 10} = a), do: FeatureLayouts.layout_10(a)
  defp render_layout(%{layout: 11} = a), do: FeatureLayouts.layout_11(a)
  defp render_layout(%{layout: 12} = a), do: FeatureLayouts.layout_12(a)
  defp render_layout(%{layout: 13} = a), do: FeatureLayouts.layout_13(a)
  defp render_layout(%{layout: 14} = a), do: FeatureLayouts.layout_14(a)
  defp render_layout(%{layout: 15} = a), do: FeatureLayouts.layout_15(a)
  defp render_layout(a),                 do: FeatureLayouts.layout_1(a)

  defp css_vars_style(config) do
    acc = get_in(config, ["theme", "accent"]) || %{}
    """
    --feat-accent: #{acc["base"] || "#818cf8"};
    --feat-accent-hover: #{acc["hover"] || "#a5b4fc"};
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
