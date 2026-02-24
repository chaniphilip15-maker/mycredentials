defmodule Mycredentials.BentoConfig do
  @moduledoc """
  File-based JSON storage for the bento grid component.

  Supports 3 layouts, revision tracking, and deep-merge overrides.

  ## Layout reference

  | # | Grid            | Cells | Heading  | Card style | Tag colour |
  |---|-----------------|-------|----------|------------|------------|
  | 1 | 3-col × 2-row   | 4     | Centred  | Layered    | None       |
  | 2 | 6-col × 2-row   | 4     | Left     | Simple     | Gray       |
  | 3 | 6-col × 2-row   | 5     | Left     | Layered    | Accent     |

  ## Cell object schema

  All layouts share the same cell shape; unused fields are ignored
  by the layout template.

      %{
        "label"          => "Mobile friendly",   # card title
        "body"           => "...",               # description paragraph
        "tag"            => "Performance",       # small eyebrow label (layouts 2, 3)
        "image_url"      => "https://...",       # top image src
        "image_class"    => "h-80 object-cover object-left",   # extra classes on <img>
        "col_span"       => 4,                   # grid col-span for layouts 2/3 (2,3,4)
        "corner"         => "tl",                # rounded corner: "tl"|"tr"|"bl"|"br"|"l"|"r"|nil
        "custom_content" => "phone_mockup"       # layout 1 special cells: "phone_mockup"|"code_editor"|nil
      }

  ### `corner` values

  Controls which corner(s) of the card get the large `rounded-4xl` treatment:
  - `"tl"` — top-left (used on first cell in grid)
  - `"tr"` — top-right
  - `"bl"` — bottom-left
  - `"br"` — bottom-right
  - `"l"`  — left side (layout 1 tall-left cell: rounded-l-4xl)
  - `"r"`  — right side (layout 1 tall-right cell: rounded-r-4xl)
  - `"t"`  — top (layout 1 top-centre on mobile)
  - `"b"`  — bottom (layout 1 bottom on mobile)
  - `nil`  — no special corner rounding

  ### `custom_content` values (layout 1 only)

  - `"phone_mockup"` — renders the absolute-positioned phone frame with image
  - `"code_editor"`  — renders the code editor tab chrome mock
  - `nil`            — renders a standard image using `image_url` + `image_class`
  """

  @config_dir Application.compile_env(:unityzm, :bento_config_dir, "priv/bento_configs")

  @base "https://tailwindcss.com/plus-assets/img/component-images"

  @default_cells_1 [
    %{
      "label"          => "Mobile friendly",
      "body"           => "Anim aute id magna aliqua ad ad non deserunt sunt. Qui irure qui lorem cupidatat commodo.",
      "tag"            => nil,
      "image_url"      => "#{@base}/bento-03-mobile-friendly.png",
      "image_class"    => "size-full object-cover object-top",
      "col_span"       => nil,
      "corner"         => "l",
      "custom_content" => "phone_mockup"
    },
    %{
      "label"          => "Performance",
      "body"           => "Lorem ipsum, dolor sit amet consectetur adipisicing elit maiores impedit.",
      "tag"            => nil,
      "image_url"      => "#{@base}/dark-bento-03-performance.png",
      "image_class"    => "w-full max-lg:max-w-xs",
      "col_span"       => nil,
      "corner"         => "t",
      "custom_content" => nil
    },
    %{
      "label"          => "Security",
      "body"           => "Morbi viverra dui mi arcu sed. Tellus semper adipiscing suspendisse semper morbi.",
      "tag"            => nil,
      "image_url"      => "#{@base}/dark-bento-03-security.png",
      "image_class"    => "h-[min(152px,40cqw)] object-cover",
      "col_span"       => nil,
      "corner"         => nil,
      "custom_content" => nil
    },
    %{
      "label"          => "Powerful APIs",
      "body"           => "Sit quis amet rutrum tellus ullamcorper ultricies libero dolor eget sem sodales gravida.",
      "tag"            => nil,
      "image_url"      => nil,
      "image_class"    => nil,
      "col_span"       => nil,
      "corner"         => "r",
      "custom_content" => "code_editor"
    }
  ]

  @default_cells_2 [
    %{
      "label"          => "Push to deploy",
      "body"           => "Lorem ipsum dolor sit amet, consectetur adipiscing elit. In gravida justo et nulla efficitur, maximus egestas sem pellentesque.",
      "tag"            => "Releases",
      "image_url"      => "#{@base}/dark-bento-02-releases.png",
      "image_class"    => "h-80 object-cover object-left",
      "col_span"       => 4,
      "corner"         => "tl",
      "custom_content" => nil
    },
    %{
      "label"          => "Connect your favorite tools",
      "body"           => "Curabitur auctor, ex quis auctor venenatis, eros arcu rhoncus massa.",
      "tag"            => "Integrations",
      "image_url"      => "#{@base}/dark-bento-02-integrations.png",
      "image_class"    => "h-80 object-cover",
      "col_span"       => 2,
      "corner"         => "tr",
      "custom_content" => nil
    },
    %{
      "label"          => "Advanced access control",
      "body"           => "Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia.",
      "tag"            => "Security",
      "image_url"      => "#{@base}/dark-bento-02-security.png",
      "image_class"    => "h-80 object-cover",
      "col_span"       => 2,
      "corner"         => "bl",
      "custom_content" => nil
    },
    %{
      "label"          => "Lightning-fast builds",
      "body"           => "Sed congue eros non finibus molestie. Vestibulum euismod augue vel commodo vulputate. Maecenas at augue sed elit dictum vulputate.",
      "tag"            => "Performance",
      "image_url"      => "#{@base}/dark-bento-02-performance.png",
      "image_class"    => "h-80 object-cover object-left",
      "col_span"       => 4,
      "corner"         => "br",
      "custom_content" => nil
    }
  ]

  @default_cells_3 [
    %{
      "label"          => "Lightning-fast builds",
      "body"           => "Lorem ipsum dolor sit amet, consectetur adipiscing elit. In gravida justo et nulla efficitur, maximus egestas sem pellentesque.",
      "tag"            => "Performance",
      "image_url"      => "#{@base}/dark-bento-01-performance.png",
      "image_class"    => "h-80 object-cover object-left",
      "col_span"       => 3,
      "corner"         => "tl",
      "custom_content" => nil
    },
    %{
      "label"          => "Push to deploy",
      "body"           => "Curabitur auctor, ex quis auctor venenatis, eros arcu rhoncus massa, laoreet dapibus ex elit vitae odio.",
      "tag"            => "Releases",
      "image_url"      => "#{@base}/dark-bento-01-releases.png",
      "image_class"    => "h-80 object-cover object-left lg:object-right",
      "col_span"       => 3,
      "corner"         => "tr",
      "custom_content" => nil
    },
    %{
      "label"          => "Built for power users",
      "body"           => "Sed congue eros non finibus molestie. Vestibulum euismod augue.",
      "tag"            => "Speed",
      "image_url"      => "#{@base}/dark-bento-01-speed.png",
      "image_class"    => "h-80 object-cover object-left",
      "col_span"       => 2,
      "corner"         => "bl",
      "custom_content" => nil
    },
    %{
      "label"          => "Connect your favorite tools",
      "body"           => "Maecenas at augue sed elit dictum vulputate, in nisi aliquam maximus arcu.",
      "tag"            => "Integrations",
      "image_url"      => "#{@base}/dark-bento-01-integrations.png",
      "image_class"    => "h-80 object-cover",
      "col_span"       => 2,
      "corner"         => nil,
      "custom_content" => nil
    },
    %{
      "label"          => "Globally distributed CDN",
      "body"           => "Aenean vulputate justo commodo auctor vehicula in malesuada semper.",
      "tag"            => "Network",
      "image_url"      => "#{@base}/dark-bento-01-network.png",
      "image_class"    => "h-80 object-cover",
      "col_span"       => 2,
      "corner"         => "br",
      "custom_content" => nil
    }
  ]

  @default_config %{
    "layout"        => 1,
    "eyebrow"       => "Deploy faster",
    "title"         => "Everything you need to deploy your app",
    "heading_align" => "center",   # "center" | "left"
    "cells"         => @default_cells_1,

    "theme" => %{
      "accent" => %{
        "base"  => "#818cf8",   # indigo-400
        "hover" => "#a5b4fc"
      }
    }
  }

  # ---------------------------------------------------------------------------
  # Public API
  # ---------------------------------------------------------------------------

  def load(name \\ "default") do
    path = config_path(name)

    if File.exists?(path) do
      path |> File.read!() |> Jason.decode!()
    else
      initial = build_config(@default_config, name)
      ensure_dir!(path)
      write_file!(path, initial)
      initial
    end
  end

  def save(overrides, name \\ "default", opts \\ []) do
    new_file? = Keyword.get(opts, :new_file, false)
    current   = load(name)

    merged =
      current
      |> deep_merge(overrides)
      |> bump_revision()

    target_path =
      if new_file?,
        do:   revision_path(name, merged["_meta"]["revision_id"]),
        else: config_path(name)

    ensure_dir!(target_path)
    write_file!(target_path, merged)
    {:ok, %{path: target_path, config: merged}}
  rescue
    e -> {:error, Exception.message(e)}
  end

  def list_revisions(name \\ "default") do
    case File.ls(config_dir()) do
      {:ok, files} ->
        files
        |> Enum.filter(&String.starts_with?(&1, name))
        |> Enum.filter(&String.ends_with?(&1, ".json"))
        |> Enum.sort()

      {:error, _} -> []
    end
  end

  def defaults_for(1), do: %{@default_config | "cells" => @default_cells_1, "heading_align" => "center"}
  def defaults_for(2), do: %{@default_config | "cells" => @default_cells_2, "heading_align" => "left", "layout" => 2}
  def defaults_for(3), do: %{@default_config | "cells" => @default_cells_3, "heading_align" => "left", "layout" => 3}
  def defaults_for(_), do: @default_config

  def defaults, do: @default_config

  # ---------------------------------------------------------------------------
  # Private
  # ---------------------------------------------------------------------------

  defp config_path(name),        do: Path.join(config_dir(), "#{name}.json")
  defp revision_path(name, rev), do: Path.join(config_dir(), "#{name}_#{rev}.json")

  defp config_dir do
    File.mkdir_p!(@config_dir)
    @config_dir
  end

  defp ensure_dir!(path), do: path |> Path.dirname() |> File.mkdir_p!()
  defp write_file!(path, cfg), do: File.write!(path, Jason.encode!(cfg, pretty: true))

  defp build_config(data, name) do
    Map.put(data, "_meta", %{
      "name"        => name,
      "revision_id" => generate_revision_id(),
      "created_at"  => utc_now(),
      "updated_at"  => utc_now(),
      "version"     => 1
    })
  end

  defp bump_revision(config) do
    version = get_in(config, ["_meta", "version"]) || 1

    put_in(config, ["_meta"], %{
      "name"        => get_in(config, ["_meta", "name"]),
      "revision_id" => generate_revision_id(),
      "created_at"  => get_in(config, ["_meta", "created_at"]) || utc_now(),
      "updated_at"  => utc_now(),
      "version"     => version + 1
    })
  end

  defp generate_revision_id do
    suffix = :crypto.strong_rand_bytes(4) |> Base.encode16(case: :lower)
    "#{System.os_time(:second)}_#{suffix}"
  end

  defp utc_now, do: DateTime.utc_now() |> DateTime.to_iso8601()

  defp deep_merge(base, overrides) when is_map(base) and is_map(overrides) do
    Map.merge(base, overrides, fn _k, v1, v2 ->
      if is_map(v1) and is_map(v2), do: deep_merge(v1, v2), else: v2
    end)
  end
  defp deep_merge(_base, overrides), do: overrides
end
