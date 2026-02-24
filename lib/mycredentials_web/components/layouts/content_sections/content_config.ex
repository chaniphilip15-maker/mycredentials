defmodule Mycredentials.ContentConfig do
  @moduledoc """
  File-based JSON storage for the content section component.

  Supports 7 layouts, revision tracking, and deep-merge overrides.

  ## Layout reference

  | # | Type              | Description |
  |---|-------------------|-------------|
  | 1 | Long-form + image | Sticky screenshot right, scrolling article left, SVG grid bg |
  | 2 | Long-form + quote | Blockquote sidebar right, article left, pink blob bg |
  | 3 | About / mission   | Photo mosaic right, mission text + large stats grid left |
  | 4 | Prose + screenshot| Two-col prose, CTA button, full-width fading screenshot below |
  | 5 | Values + stats    | Testimonial card left, text + compact stats + text-link CTA right |
  | 6 | Photo + article   | Full-bleed photo left half, long-form article + icon list right |
  | 7 | Blog / article    | Narrow centred long-form with inline blockquote + figure |

  ## Config key reference

  ### Universal
      "layout"           — 1–7
      "eyebrow"          — small label above the title (accent colour)
      "title"            — h1 heading
      "lead"             — lead paragraph (larger text below h1)

  ### Long-form article content (layouts 1, 2, 6, 7)
      "body_paragraphs"  — list of prose paragraphs before the feature list
      "feature_list"     — list of icon+title+body items
        Each item: %{"icon" => "cloud_upload"|"padlock"|"server_stack"|"check_circle",
                     "title" => "...", "body" => "..."}
      "trailing_paragraph" — prose after the feature list
      "subheading"       — %{"title" => "...", "body" => "..."}
        Rendered as an h2 inside the prose column

  ### Two-column prose (layout 4)
      "two_col_prose"    — [[col1_para1, col1_para2], [col2_para1, col2_para2]]

  ### Mission section (layout 3)
      "mission"          — %{"heading" => "Our mission", "paragraphs" => ["...", "..."]}
      "numbers_heading"  — label above the stats (default "The numbers")

  ### Screenshot (layouts 1, 4)
      "screenshot_url"   — image src
      "screenshot_alt"   — alt text

  ### Side photo (layout 6)
      "side_photo_url"   — full-bleed photo URL

  ### Photo mosaic (layout 3)
      "photo_mosaic"     — list of 4 image URLs (rendered in a 2×2 staggered grid)

  ### Stats (layouts 3, 5)
      "stats"            — [%{"label" => "Raised", "value" => "$150M"}]
      "stats_style"      — "large" (text-6xl, layout 3) | "compact" (text-3xl, layout 5)

  ### Blockquote (layouts 2, 5, 7)
      "blockquote"       — %{
        "quote"      => "...",
        "logo_url"   => "...",              # layout 5 only
        "caption"    => "Name, Role",       # layout 5 only (plain string under blockquote)
        "author"     => %{
          "name"       => "Brenna Goyette",
          "handle"     => "@brenna",        # layout 2 / layout 7
          "avatar_url" => "https://..."
        }
      }

  ### Article figure (layout 7)
      "article_figure"   — %{"image_url" => "...", "caption" => "..."}
      "second_subheading"— %{"title" => "...", "body_paragraphs" => ["...", "..."]}

  ### CTA (layouts 4, 5)
      "cta"              — %{"label" => "Get started", "href" => "#", "style" => "button"|"link"}
  """

  @config_dir Application.compile_env(:mycredentials, :content_config_dir, "priv/content_configs")

  @screenshot "https://tailwindcss.com/plus-assets/img/component-images/dark-project-app-screenshot.png"

  @default_feature_list [
    %{
      "icon"  => "cloud_upload",
      "title" => "Push to deploy.",
      "body"  => "Lorem ipsum, dolor sit amet consectetur adipisicing elit. Maiores impedit perferendis suscipit eaque, iste dolor cupiditate blanditiis ratione."
    },
    %{
      "icon"  => "padlock",
      "title" => "SSL certificates.",
      "body"  => "Anim aute id magna aliqua ad ad non deserunt sunt. Qui irure qui lorem cupidatat commodo."
    },
    %{
      "icon"  => "server_stack",
      "title" => "Database backups.",
      "body"  => "Ac tincidunt sapien vehicula erat auctor pellentesque rhoncus. Et magna sit morbi lobortis."
    }
  ]

  @default_check_list [
    %{
      "icon"  => "check_circle",
      "title" => "Data types.",
      "body"  => "Lorem ipsum, dolor sit amet consectetur adipisicing elit. Maiores impedit perferendis suscipit eaque, iste dolor cupiditate blanditiis ratione."
    },
    %{
      "icon"  => "check_circle",
      "title" => "Loops.",
      "body"  => "Anim aute id magna aliqua ad ad non deserunt sunt. Qui irure qui lorem cupidatat commodo."
    },
    %{
      "icon"  => "check_circle",
      "title" => "Events.",
      "body"  => "Ac tincidunt sapien vehicula erat auctor pellentesque rhoncus. Et magna sit morbi lobortis."
    }
  ]

  @av1 "https://images.unsplash.com/photo-1502685104226-ee32379fefbe?ixlib=rb-1.2.1&ixid=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80"

  @default_blockquote %{
    "quote"   => "Vel ultricies morbi odio facilisi ultrices accumsan donec lacus purus. Lectus nibh ullamcorper ac dictum justo in euismod. Risus aenean ut elit massa.",
    "logo_url" => "https://tailwindcss.com/plus-assets/img/logos/workcation-logo-white.svg",
    "caption"  => "Judith Rogers, CEO at Workcation",
    "author"   => %{
      "name"       => "Brenna Goyette",
      "handle"     => "@brenna",
      "avatar_url" => @av1
    }
  }

  @default_stats_large [
    %{"label" => "Raised",           "value" => "$150M"},
    %{"label" => "Companies",        "value" => "30K"},
    %{"label" => "Deals Closed",     "value" => "1.5M"},
    %{"label" => "Leads Generated",  "value" => "200M"}
  ]

  @default_stats_compact [
    %{"label" => "Founded",    "value" => "2021"},
    %{"label" => "Employees",  "value" => "37"},
    %{"label" => "Countries",  "value" => "12"},
    %{"label" => "Raised",     "value" => "$25M"}
  ]

  @mosaic_images [
    "https://images.unsplash.com/photo-1590650516494-0c8e4a4dd67e?auto=format&fit=crop&crop=center&w=560&h=560&q=90",
    "https://images.unsplash.com/photo-1557804506-669a67965ba0?auto=format&fit=crop&crop=left&w=560&h=560&q=90",
    "https://images.unsplash.com/photo-1559136555-9303baea8ebd?auto=format&fit=crop&crop=left&w=560&h=560&q=90",
    "https://images.unsplash.com/photo-1598257006458-087169a1f08d?auto=format&fit=crop&crop=center&w=560&h=560&q=90"
  ]

  @body_paragraphs [
    "Faucibus commodo massa rhoncus, volutpat. Dignissim sed eget risus enim. Mattis mauris semper sed amet vitae sed turpis id. Id dolor praesent donec est. Odio penatibus risus viverra tellus varius sit neque erat velit.",
    "Et vitae blandit facilisi magna lacus commodo. Vitae sapien duis odio id et. Id blandit molestie auctor fermentum dignissim. Lacus diam tincidunt ac cursus in vel. Mauris varius vulputate et ultrices hac adipiscing egestas."
  ]

  @default_config %{
    "layout"  => 1,
    "eyebrow" => "Deploy faster",
    "title"   => "A better workflow",
    "lead"    => "Aliquet nec orci mattis amet quisque ullamcorper neque, nibh sem. At arcu, sit dui mi, nibh dui, diam eget aliquam. Quisque id at vitae feugiat egestas.",

    # ── Long-form article body (layouts 1, 2, 6, 7) ──────────────────────────
    "body_paragraphs"   => @body_paragraphs,
    "feature_list"      => @default_feature_list,
    "trailing_paragraph" => "Et vitae blandit facilisi magna lacus commodo. Vitae sapien duis odio id et. Id blandit molestie auctor fermentum dignissim. Lacus diam tincidunt ac cursus in vel.",
    "subheading" => %{
      "title" => "No server? No problem.",
      "body"  => "Id orci tellus laoreet id ac. Dolor, aenean leo, ac etiam consequat in. Convallis arcu ipsum urna nibh. Pharetra, euismod vitae interdum mauris enim, consequat vulputate nibh."
    },

    # ── Two-col prose (layout 4) ──────────────────────────────────────────────
    "two_col_prose" => [
      [
        "Faucibus commodo massa rhoncus, volutpat. Dignissim sed eget risus enim. Mattis mauris semper sed amet vitae sed turpis id. Id dolor praesent donec est. Odio penatibus risus viverra tellus varius sit neque erat velit.",
        "Et vitae blandit facilisi magna lacus commodo. Vitae sapien duis odio id et. Id blandit molestie auctor fermentum dignissim."
      ],
      [
        "Erat pellentesque dictumst ligula porttitor risus eget et eget. Ultricies tellus felis id dignissim eget. Est augue maecenas risus nulla ultrices congue nunc tortor.",
        "Et vitae blandit facilisi magna lacus commodo. Vitae sapien duis odio id et. Id blandit molestie auctor fermentum dignissim. Lacus diam tincidunt ac cursus in vel."
      ]
    ],

    # ── Mission section (layout 3) ────────────────────────────────────────────
    "mission" => %{
      "heading"    => "Our mission",
      "paragraphs" => [
        "Faucibus commodo massa rhoncus, volutpat. Dignissim sed eget risus enim. Mattis mauris semper sed amet vitae sed turpis id. Id dolor praesent donec est.",
        "Et vitae blandit facilisi magna lacus commodo. Vitae sapien duis odio id et. Id blandit molestie auctor fermentum dignissim."
      ]
    },
    "numbers_heading" => "The numbers",

    # ── Screenshot (layouts 1, 4) ─────────────────────────────────────────────
    "screenshot_url" => @screenshot,
    "screenshot_alt" => "",

    # ── Side photo (layout 6) ─────────────────────────────────────────────────
    "side_photo_url" => "https://images.unsplash.com/photo-1559136555-9303baea8ebd?ixlib=rb-4.0.3&auto=format&fit=crop&crop=focalpoint&fp-x=.4&w=2560&h=3413&q=80",

    # ── Photo mosaic (layout 3) ───────────────────────────────────────────────
    "photo_mosaic" => @mosaic_images,

    # ── Stats (layouts 3, 5) ──────────────────────────────────────────────────
    "stats"       => @default_stats_large,
    "stats_style" => "large",

    # ── Blockquote (layouts 2, 5, 7) ─────────────────────────────────────────
    "blockquote" => @default_blockquote,

    # ── Article figure (layout 7) ─────────────────────────────────────────────
    "article_figure" => %{
      "image_url" => "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-1.2.1&auto=format&fit=facearea&w=1310&h=873&q=80&facepad=3",
      "caption"   => "Faucibus commodo massa rhoncus, volutpat."
    },
    "second_subheading" => %{
      "title"           => "Everything you need to get up and running",
      "body_paragraphs" => [
        "Purus morbi dignissim senectus mattis adipiscing. Amet, massa quam varius orci dapibus volutpat cras. In amet eu ridiculus leo sodales cursus tristique.",
        "Faucibus commodo massa rhoncus, volutpat. Dignissim sed eget risus enim. Mattis mauris semper sed amet vitae sed turpis id."
      ]
    },
    # Layout 7 check-list overrides feature_list with check_circle icons
    "check_list" => @default_check_list,

    # ── CTA (layouts 4, 5) ────────────────────────────────────────────────────
    "cta" => %{
      "label" => "Get started",
      "href"  => "#",
      "style" => "button"
    },

    # ── Theme ─────────────────────────────────────────────────────────────────
    "theme" => %{
      "accent" => %{
        "base"  => "#818cf8",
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

  def defaults, do: @default_config

  # Pre-built configs for specific layout use-cases
  def defaults_for(3), do: Map.merge(@default_config, %{"layout" => 3, "stats" => @default_stats_large, "stats_style" => "large"})
  def defaults_for(5), do: Map.merge(@default_config, %{"layout" => 5, "stats" => @default_stats_compact, "stats_style" => "compact", "cta" => %{"label" => "Learn more about our company", "href" => "#", "style" => "link"}})
  def defaults_for(7), do: Map.merge(@default_config, %{"layout" => 7, "feature_list" => @default_check_list})
  def defaults_for(n), do: Map.put(@default_config, "layout", n)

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
