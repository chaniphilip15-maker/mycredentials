defmodule MycredentialsWeb.ContentComponent do
  @moduledoc """
  LiveComponent for long-form content / editorial sections.

  Loads JSON config, merges display-time overrides, injects CSS custom
  properties for accent colour, and dispatches to the correct layout
  template (1–7) via `ContentLayouts`.

  ## Usage

      <%!-- Default (layout 1 — sticky screenshot + article) --%>
      <.live_component module={MyAppWeb.ContentComponent} id="content" />

      <%!-- Named config --%>
      <.live_component module={MyAppWeb.ContentComponent} id="content" config_name="about" />

      <%!-- Display-time overrides --%>
      <.live_component module={MyAppWeb.ContentComponent} id="content"
        overrides={%{
          "layout" => 3,
          "eyebrow" => "About us",
          "title"   => "On a mission to empower remote teams"
        }} />

  ## Layout reference

  | # | Description |
  |---|-------------|
  | 1 | Sticky screenshot right, scrolling long-form article left, SVG grid bg |
  | 2 | Pink blob bg, blockquote sidebar right, article left with SVG grid accent |
  | 3 | Photo mosaic right, mission text left, large stats grid (text-6xl) |
  | 4 | Two-col prose, CTA button, full-width screenshot fading to bg below |
  | 5 | Decorative testimonial card left, prose + compact stats + text-link CTA right |
  | 6 | Full-bleed photo left half (xl: absolute), long-form article + icon list right |
  | 7 | Narrow centred blog/article with check-list, inline blockquote + figure |

  ## Switching stats style

  Layout 3 uses `stats_style: "large"` (text-6xl big numbers).
  Layout 5 uses `stats_style: "compact"` (text-3xl, label above value).
  Pass `"stats_style"` in overrides or use `ContentConfig.defaults_for/1` which
  sets the correct style per layout:

      alias MyApp.ContentConfig
      # layout 5 config with compact stats + text-link CTA pre-set
      overrides = ContentConfig.defaults_for(5)

  ## Feature list icons

  Layouts 1, 2, 6 use `cloud_upload`, `padlock`, `server_stack` icons.
  Layout 7 uses `check_circle` icons (set via `"feature_list"` in config or
  use `ContentConfig.defaults_for(7)` which pre-populates `check_circle` items).

  ## Testimonial card background (layout 5)

  The decorative card in layout 5 shows a background photo if
  `blockquote.bg_photo_url` is set:

      "blockquote" => %{
        "bg_photo_url" => "https://...",
        "logo_url"     => "https://...",
        "quote"        => "...",
        "caption"      => "Name, Title"
      }
  """

  use MycredentialsWeb, :live_component

  alias Mycredentials.ContentConfig
  alias MycredentialsWeb.ContentLayouts

  @valid_layouts 1..7

  @impl true
  def mount(socket) do
    {:ok, assign(socket, :save_result, nil)}
  end

  @impl true
  def update(assigns, socket) do
    config_name = Map.get(assigns, :config_name, "default")
    overrides   = Map.get(assigns, :overrides, %{})
    config      = ContentConfig.load(config_name) |> deep_merge(overrides)

    {:ok,
     socket
     |> assign(:config,              config)
     |> assign(:config_name,         config_name)
     |> assign(:meta,                config["_meta"] || %{})
     |> assign(:layout,              parse_layout(config["layout"]))
     # ── Universal ──────────────────────────────────────────────────────────
     |> assign(:eyebrow,             config["eyebrow"] || "")
     |> assign(:title,               config["title"] || "")
     |> assign(:lead,                config["lead"])
     # ── Long-form article body ──────────────────────────────────────────────
     |> assign(:body_paragraphs,     config["body_paragraphs"] || [])
     |> assign(:feature_list,        config["feature_list"] || [])
     |> assign(:trailing_paragraph,  config["trailing_paragraph"])
     |> assign(:subheading,          config["subheading"])
     # ── Layout-specific ─────────────────────────────────────────────────────
     |> assign(:two_col_prose,       config["two_col_prose"] || [[], []])
     |> assign(:mission,             config["mission"] || %{})
     |> assign(:numbers_heading,     config["numbers_heading"] || "The numbers")
     |> assign(:screenshot_url,      config["screenshot_url"])
     |> assign(:screenshot_alt,      config["screenshot_alt"] || "")
     |> assign(:side_photo_url,      config["side_photo_url"])
     |> assign(:photo_mosaic,        config["photo_mosaic"] || [])
     |> assign(:stats,               config["stats"] || [])
     |> assign(:stats_style,         config["stats_style"] || "large")
     |> assign(:blockquote,          config["blockquote"] || %{})
     |> assign(:article_figure,      config["article_figure"] || %{})
     |> assign(:second_subheading,   config["second_subheading"] || %{})
     |> assign(:cta,                 config["cta"] || %{})
     # ── Theme ───────────────────────────────────────────────────────────────
     |> assign(:vars_style,          css_vars_style(config))}
  end

  @impl true
  def handle_event("save_content", params, socket) do
    overrides = Map.get(params, "overrides", %{})
    new_file? = Map.get(params, "new_file", false)

    case ContentConfig.save(overrides, socket.assigns.config_name, new_file: new_file?) do
      {:ok, %{path: path, config: config}} ->
        {:noreply,
         socket
         |> assign(:config,              config)
         |> assign(:meta,                config["_meta"])
         |> assign(:layout,              parse_layout(config["layout"]))
         |> assign(:eyebrow,             config["eyebrow"] || "")
         |> assign(:title,               config["title"] || "")
         |> assign(:lead,                config["lead"])
         |> assign(:body_paragraphs,     config["body_paragraphs"] || [])
         |> assign(:feature_list,        config["feature_list"] || [])
         |> assign(:trailing_paragraph,  config["trailing_paragraph"])
         |> assign(:subheading,          config["subheading"])
         |> assign(:two_col_prose,       config["two_col_prose"] || [[], []])
         |> assign(:mission,             config["mission"] || %{})
         |> assign(:numbers_heading,     config["numbers_heading"] || "The numbers")
         |> assign(:screenshot_url,      config["screenshot_url"])
         |> assign(:screenshot_alt,      config["screenshot_alt"] || "")
         |> assign(:side_photo_url,      config["side_photo_url"])
         |> assign(:photo_mosaic,        config["photo_mosaic"] || [])
         |> assign(:stats,               config["stats"] || [])
         |> assign(:stats_style,         config["stats_style"] || "large")
         |> assign(:blockquote,          config["blockquote"] || %{})
         |> assign(:article_figure,      config["article_figure"] || %{})
         |> assign(:second_subheading,   config["second_subheading"] || %{})
         |> assign(:cta,                 config["cta"] || %{})
         |> assign(:vars_style,          css_vars_style(config))
         |> assign(:save_result,         {:ok, path})}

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
        class="fixed top-2 left-4 z-[9999] rounded bg-black/80 px-2 py-0.5 text-xs text-white font-mono pointer-events-none"
      >
        content:<%= @layout %> · <%= @meta["name"] %> · v<%= @meta["version"] %>
      </div>

      <%= render_layout(assigns) %>
    </div>
    """
  end

  defp render_layout(%{layout: 1} = a), do: ContentLayouts.layout_1(a)
  defp render_layout(%{layout: 2} = a), do: ContentLayouts.layout_2(a)
  defp render_layout(%{layout: 3} = a), do: ContentLayouts.layout_3(a)
  defp render_layout(%{layout: 4} = a), do: ContentLayouts.layout_4(a)
  defp render_layout(%{layout: 5} = a), do: ContentLayouts.layout_5(a)
  defp render_layout(%{layout: 6} = a), do: ContentLayouts.layout_6(a)
  defp render_layout(%{layout: 7} = a), do: ContentLayouts.layout_7(a)
  defp render_layout(a),                do: ContentLayouts.layout_1(a)

  defp css_vars_style(config) do
    acc = get_in(config, ["theme", "accent"]) || %{}

    """
    --content-accent: #{acc["base"] || "#818cf8"};
    --content-accent-hover: #{acc["hover"] || "#a5b4fc"};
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
