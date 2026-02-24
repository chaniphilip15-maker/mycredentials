defmodule Mycredentials.HeroConfig do
  @moduledoc """
  File-based JSON storage for hero section configuration.

  Supports:
  - Auto-creation of JSON file if none exists
  - Named config files (one per hero variant)
  - Layout switching (1–12) stored in the config
  - Deep-merge overrides — pass only the keys you want to change
  - Unique revision tracking: {unix_ts}_{8 hex chars}
  - new_file: true  → snapshot revision, original untouched
  - new_file: false → overwrite in place (default)
  """

  @config_dir Application.compile_env(:my_app, :hero_config_dir, "priv/hero_configs")

  # The Tailwind logo URL used as the default across all layouts
  @logo "https://tailwindcss.com/plus-assets/img/logos/mark.svg?color=indigo&shade=500"

  # Default media assets (Tailwind Plus / Unsplash demos)
  @screenshot "https://tailwindcss.com/plus-assets/img/component-images/dark-project-app-screenshot.png"
  @mobile_screenshot "https://tailwindcss.com/plus-assets/img/component-images/mobile-app-screenshot.png"
  @bg_photo "https://images.unsplash.com/photo-1521737604893-d14cc237f11d?ixlib=rb-4.0.3&auto=format&fit=crop&w=2830&q=80&blend=111827&sat=-100&exp=15&blend-mode=multiply"
  @split_photo_9 "https://images.unsplash.com/photo-1487017159836-4e23ece2e4cf?ixlib=rb-4.0.3&auto=format&fit=crop&w=2102&q=80"
  @split_photo_10 "https://images.unsplash.com/photo-1483389127117-b6a2102724ae?ixlib=rb-4.0.3&auto=format&fit=crop&w=1587&q=80"
  @split_photo_12 "https://images.unsplash.com/photo-1567532900872-f4e906cbf06a?ixlib=rb-4.0.3&auto=format&fit=crop&w=1280&q=80"

  @photo_grid [
    "https://images.unsplash.com/photo-1557804506-669a67965ba0?ixlib=rb-4.0.3&auto=format&fit=crop&h=528&q=80",
    "https://images.unsplash.com/photo-1485217988980-11786ced9454?ixlib=rb-4.0.3&auto=format&fit=crop&h=528&q=80",
    "https://images.unsplash.com/photo-1559136555-9303baea8ebd?ixlib=rb-4.0.3&auto=format&fit=crop&h=528&q=80",
    "https://images.unsplash.com/photo-1670272504528-790c24957dda?ixlib=rb-4.0.3&auto=format&fit=crop&h=528&q=80",
    "https://images.unsplash.com/photo-1670272505284-8faba1c31f7d?ixlib=rb-4.0.3&auto=format&fit=crop&h=528&q=80"
  ]

  @default_config %{
    # ── Layout selector ───────────────────────────────────────────────────────
    # Integer 1–12 selecting which hero template to render.
    "layout" => 1,

    # ── Navigation ────────────────────────────────────────────────────────────
    # show_nav: layouts 1,5,6,7,8,10,11,12 have a sticky header nav.
    # Layouts 2,3,4,9 have no nav (logo only or none).
    "nav" => %{
      "show" => false,
      "logo_url" => @logo,
      "logo_alt" => "Your Company",
      "links" => [
        %{"label" => "Product", "href" => "#"},
        %{"label" => "Features", "href" => "#"},
        %{"label" => "Marketplace", "href" => "#"},
        %{"label" => "Company", "href" => "#"}
      ],
      "login" => %{"label" => "Log in", "href" => "#"}
    },

    # ── Badge / announcement pill ─────────────────────────────────────────────
    # Used by layouts 1,2,3,4,5,6,7,8,9,10,11,12 (all of them in various styles)
    "badge" => %{
      "text" => "Announcing our next round of funding.",
      "link_text" => "Read more",
      "link_href" => "#"
    },

    # ── Main content ──────────────────────────────────────────────────────────
    "title" => "Data to enrich your online business",
    "subtitle" =>
      "Anim aute id magna aliqua ad ad non deserunt sunt. Qui irure qui lorem cupidatat commodo. Elit sunt amet fugiat veniam occaecat.",
    "primary_cta" => %{"text" => "Get started", "href" => "#"},
    "secondary_cta" => %{"text" => "Learn more", "href" => "#"},

    # ── Media ─────────────────────────────────────────────────────────────────
    # Each layout uses a different media slot; unused slots are ignored.
    "media" => %{
      # Layouts 2, 3, 6, 7 — app screenshot
      "screenshot_url" => @screenshot,
      "screenshot_alt" => "App screenshot",
      # Layout 8 — mobile phone screenshot (rendered inside SVG frame)
      "mobile_screenshot_url" => @mobile_screenshot,
      # Layout 5 — full-bleed background image behind text
      "bg_image_url" => @bg_photo,
      # Layout 9 — right-side full bleed photo
      "photo_9_url" => @split_photo_9,
      # Layout 10 — right-side full bleed photo
      "photo_10_url" => @split_photo_10,
      # Layout 12 — right grid photo
      "photo_12_url" => @split_photo_12,
      # Layout 11 — staggered photo grid (list of 5 URLs)
      "photo_grid" => @photo_grid
    },

    # ── Theme ─────────────────────────────────────────────────────────────────
    # All values are plain CSS colour strings injected as custom properties.
    # Nothing goes through Tailwind dynamic class generation.
    "theme" => %{
      "accent" => %{
        "base" => "#6366f1",    # button bg, badge link, hiring label
        "hover" => "#818cf8",   # button hover
        "outline" => "#6366f1"  # focus ring
      },
      "text" => %{
        "title" => "#ffffff",
        "subtitle" => "#9ca3af",
        "badge" => "#9ca3af",
        "secondary_cta" => "#ffffff"
      },
      "ring" => %{
        "base" => "rgba(255,255,255,0.10)",
        "hover" => "rgba(255,255,255,0.20)"
      },
      # Gradient blobs (layouts 1,2,5,6,7,11)
      "gradient" => %{
        "top" => %{
          "from" => "#ff80b5",
          "to" => "#9089fc",
          "opacity" => "0.30",
          "direction" => "to top right"
        },
        "bottom" => %{
          "from" => "#ff80b5",
          "to" => "#9089fc",
          "opacity" => "0.30",
          "direction" => "to top right"
        }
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
      write_file!(path, initial)
      initial
    end
  end

  def save(overrides, name \\ "default", opts \\ []) do
    new_file? = Keyword.get(opts, :new_file, false)
    current = load(name)

    merged =
      current
      |> deep_merge(overrides)
      |> bump_revision()

    target_path =
      if new_file? do
        revision_path(name, merged["_meta"]["revision_id"])
      else
        config_path(name)
      end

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

      {:error, _} ->
        []
    end
  end

  def defaults, do: @default_config

  # ---------------------------------------------------------------------------
  # Private
  # ---------------------------------------------------------------------------

  defp config_path(name), do: Path.join(config_dir(), "#{name}.json")
  defp revision_path(name, rev), do: Path.join(config_dir(), "#{name}_#{rev}.json")

  defp config_dir do
    File.mkdir_p!(@config_dir)
    @config_dir
  end

  defp ensure_dir!(path), do: path |> Path.dirname() |> File.mkdir_p!()
  defp write_file!(path, cfg), do: File.write!(path, Jason.encode!(cfg, pretty: true))

  defp build_config(data, name) do
    Map.put(data, "_meta", %{
      "name" => name,
      "revision_id" => generate_revision_id(),
      "created_at" => utc_now(),
      "updated_at" => utc_now(),
      "version" => 1
    })
  end

  defp bump_revision(config) do
    current_version = get_in(config, ["_meta", "version"]) || 1

    put_in(config, ["_meta"], %{
      "name" => get_in(config, ["_meta", "name"]),
      "revision_id" => generate_revision_id(),
      "created_at" => get_in(config, ["_meta", "created_at"]) || utc_now(),
      "updated_at" => utc_now(),
      "version" => current_version + 1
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
