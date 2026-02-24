defmodule Mycredentials.FeatureConfig do
  @moduledoc """
  File-based JSON storage for the feature section component.

  Supports 15 layouts, revision tracking, and deep-merge overrides.

  ## Layout reference

  | #  | Structure                          | Screenshot          | Item style       |
  |----|------------------------------------|---------------------|------------------|
  | 1  | Text left + screenshot right       | right               | inline icon list |
  | 2  | Centred head + fading shot + grid  | fading top          | inline 3-col     |
  | 3  | Same as 2 (identical structure)    | fading top          | inline 3-col     |
  | 4  | Large title + framed screenshot    | framed              | none             |
  | 5  | Centred head + 3-col cards+links   | none                | card + link      |
  | 6  | Screenshot left + text right       | left (mirror of 1)  | inline icon list |
  | 7  | Left head + 3-col tile cards+links | none                | tile + link      |
  | 8  | Dark card, shot centre, list below | card spanning rows  | inline icon list |
  | 9  | Text left + indigo panel+shot right| indigo card panel   | inline icon list |
  | 10 | Text+CTA+quote left, shot right    | right               | none (no dl)     |
  | 11 | 2/5 head + 3/5 tile card 2×2 grid | none                | tile, no link    |
  | 12 | Text left + indigo panel+code right| indigo code panel   | inline icon list |
  | 13 | 2/5 eyebrow+head + 3/5 checklist   | none                | checklist        |
  | 14 | Left head + 3-col plain text grid  | none                | plain (no icon)  |
  | 15 | Centred head + 2-col tile grid     | none                | tile abs, no link|

  ## Config key reference

  ### Universal
      "layout"         — 1–15
      "eyebrow"        — small accent label (nil in layouts 4, 7, 8, 11, 14)
      "title"          — main heading
      "lead"           — paragraph below title (nil in layout 4)
      "screenshot_url" — image src (used in layouts 1–3, 6, 8–10, 12)
      "screenshot_alt" — alt text

  ### Feature items (the dl list — all layouts except 4 and 10)
      "features" — list of maps:
        %{
          "icon"  => string key (see Icon keys below),
          "title" => "Push to deploy.",
          "body"  => "Lorem ipsum...",
          "link"  => %{"label" => "Learn more", "href" => "#"}  # nil unless layouts 5/7
        }

  ### Layout 10 extras
      "cta"        — %{"label" => "Get started", "href" => "#"}
      "blockquote" — %{
          "quote"  => "Vel ultricies...",
          "author" => %{"name" => "Maria Hill", "role" => "Marketing Manager",
                        "avatar_url" => "https://..."}
        }

  ### Layout 12 extras
      "code_tabs" — list of %{"filename" => "...", "active" => true|false}
                    Controls the mock editor tab bar. First tab should have "active": true.

  ## Icon keys (20px filled — layouts 1, 2, 3, 5, 6, 8, 9, 12, 13)
      "cloud_upload"   "padlock"        "server_stack"
      "arrows_rotate"  "fingerprint"    "cog"
      "check"          (layout 13 — checkmark only)

  ## Icon keys (24px outline tile — layouts 7, 11, 15)
      "inbox"    "users"    "trash"
      "pencil"   "chat"     "heart"
      "upload"   "lock"     "arrows_rotate_24"
      "security" "check_24"
  """

  @config_dir Application.compile_env(:mycredentials, :feature_config_dir, "priv/feature_configs")

  @screenshot "https://tailwindcss.com/plus-assets/img/component-images/dark-project-app-screenshot.png"

  @default_inline_features [
    %{"icon" => "cloud_upload", "title" => "Push to deploy.",
      "body" => "Lorem ipsum, dolor sit amet consectetur adipisicing elit. Maiores impedit perferendis suscipit eaque, iste dolor cupiditate blanditiis ratione."},
    %{"icon" => "padlock", "title" => "SSL certificates.",
      "body" => "Anim aute id magna aliqua ad ad non deserunt sunt. Qui irure qui lorem cupidatat commodo."},
    %{"icon" => "server_stack", "title" => "Database backups.",
      "body" => "Ac tincidunt sapien vehicula erat auctor pellentesque rhoncus. Et magna sit morbi lobortis."}
  ]

  @default_card_features [
    %{"icon" => "cloud_upload", "title" => "Push to deploy",
      "body" => "Commodo nec sagittis tortor mauris sed. Turpis tortor quis scelerisque diam id accumsan nullam tempus.",
      "link" => %{"label" => "Learn more", "href" => "#"}},
    %{"icon" => "padlock", "title" => "SSL certificates",
      "body" => "Pellentesque enim a commodo malesuada turpis eleifend risus. Facilisis donec placerat sapien consequat.",
      "link" => %{"label" => "Learn more", "href" => "#"}},
    %{"icon" => "arrows_rotate", "title" => "Simple queues",
      "body" => "Pellentesque sit elit congue ante nec amet. Dolor aenean curabitur viverra suspendisse iaculis eget.",
      "link" => %{"label" => "Learn more", "href" => "#"}}
  ]

  @default_tile_features [
    %{"icon" => "inbox", "title" => "Unlimited inboxes",
      "body" => "Non quo aperiam repellendus quas est est. Eos aut dolore aut ut sit nesciunt.",
      "link" => %{"label" => "Learn more", "href" => "#"}},
    %{"icon" => "users", "title" => "Manage team members",
      "body" => "Vero eum voluptatem aliquid nostrum voluptatem. Vitae esse natus. Earum nihil deserunt.",
      "link" => %{"label" => "Learn more", "href" => "#"}},
    %{"icon" => "trash", "title" => "Spam report",
      "body" => "Et quod quaerat dolorem quaerat architecto aliquam accusantium. Ex adipisci et doloremque.",
      "link" => %{"label" => "Learn more", "href" => "#"}}
  ]

  @default_checklist_features [
    %{"icon" => "check", "title" => "Invite team members",
      "body" => "Rerum repellat labore necessitatibus reprehenderit molestiae praesentium."},
    %{"icon" => "check", "title" => "List view",
      "body" => "Corporis asperiores ea nulla temporibus asperiores non tempore assumenda aut."},
    %{"icon" => "check", "title" => "Keyboard shortcuts",
      "body" => "In sit qui aliquid deleniti et. Ad nobis sunt omnis. Quo sapiente dicta."},
    %{"icon" => "check", "title" => "Calendars",
      "body" => "Sed rerum sunt dignissimos ullam. Iusto iure occaecati voluptate eligendi."},
    %{"icon" => "check", "title" => "Notifications",
      "body" => "Quos inventore harum enim nesciunt. Aut repellat rerum omnis adipisci."},
    %{"icon" => "check", "title" => "Boards",
      "body" => "Quae sit sunt excepturi fugit veniam voluptatem ipsum commodi."},
    %{"icon" => "check", "title" => "Reporting",
      "body" => "Eos laudantium repellat sed architecto earum unde incidunt."},
    %{"icon" => "check", "title" => "Mobile app",
      "body" => "Nulla est saepe accusamus nostrum est est fugit omnis."}
  ]

  @default_plain_features [
    %{"icon" => nil, "title" => "Push to deploy",
      "body" => "Aut illo quae. Ut et harum ea animi natus. Culpa maiores et sed sint et magnam exercitationem."},
    %{"icon" => nil, "title" => "SSL certificates",
      "body" => "Mollitia delectus a omnis. Quae velit aliquid. Qui nulla maxime adipisci illo id molestiae."},
    %{"icon" => nil, "title" => "Simple queues",
      "body" => "Aut repellendus et officiis dolor possimus. Deserunt velit quasi sunt fuga error."},
    %{"icon" => nil, "title" => "Advanced security",
      "body" => "Magnam provident veritatis odit. Vitae eligendi repellat non. Eum fugit impedit veritatis."},
    %{"icon" => nil, "title" => "Powerful API",
      "body" => "Sit minus expedita quam in ullam molestiae dignissimos in harum. Tenetur dolorem iure."},
    %{"icon" => nil, "title" => "Database backups",
      "body" => "Ipsa in earum deserunt aut. Quos minus aut animi et soluta. Ipsum dicta ut quia eius."}
  ]

  @default_tile_abs_features [
    %{"icon" => "upload", "title" => "Push to deploy",
      "body" => "Morbi viverra dui mi arcu sed. Tellus semper adipiscing suspendisse semper morbi."},
    %{"icon" => "lock", "title" => "SSL certificates",
      "body" => "Sit quis amet rutrum tellus ullamcorper ultricies libero dolor eget."},
    %{"icon" => "arrows_rotate_24", "title" => "Simple queues",
      "body" => "Quisque est vel vulputate cursus. Risus proin diam nunc commodo."},
    %{"icon" => "security", "title" => "Advanced security",
      "body" => "Arcu egestas dolor vel iaculis in ipsum mauris. Tincidunt mattis aliquet hac quis."}
  ]

  @default_six_inline [
    %{"icon" => "cloud_upload",  "title" => "Push to deploy.",   "body" => "Lorem ipsum, dolor sit amet consectetur adipisicing elit aute id magna."},
    %{"icon" => "padlock",       "title" => "SSL certificates.", "body" => "Anim aute id magna aliqua ad ad non deserunt sunt. Qui irure qui lorem cupidatat commodo."},
    %{"icon" => "arrows_rotate", "title" => "Simple queues.",    "body" => "Ac tincidunt sapien vehicula erat auctor pellentesque rhoncus."},
    %{"icon" => "fingerprint",   "title" => "Advanced security.","body" => "Lorem ipsum, dolor sit amet consectetur adipisicing elit aute id magna."},
    %{"icon" => "cog",           "title" => "Powerful API.",     "body" => "Anim aute id magna aliqua ad ad non deserunt sunt. Qui irure qui lorem cupidatat commodo."},
    %{"icon" => "server_stack",  "title" => "Database backups.", "body" => "Ac tincidunt sapien vehicula erat auctor pellentesque rhoncus."}
  ]

  @av "https://images.unsplash.com/photo-1509783236416-c9ad59bae472?ixlib=rb-=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=facearea&facepad=8&w=1024&h=1024&q=80"

  @default_config %{
    "layout"         => 1,
    "eyebrow"        => "Deploy faster",
    "title"          => "A better workflow",
    "lead"           => "Lorem ipsum, dolor sit amet consectetur adipisicing elit. Maiores impedit perferendis suscipit eaque, iste dolor cupiditate blanditiis ratione.",
    "screenshot_url" => @screenshot,
    "screenshot_alt" => "Product screenshot",
    "features"       => @default_inline_features,
    "cta"            => %{"label" => "Get started", "href" => "#"},
    "blockquote"     => %{
      "quote"  => "Vel ultricies morbi odio facilisi ultrices accumsan donec lacus purus. Lectus nibh ullamcorper ac dictum justo in euismod. Risus aenean ut elit massa.",
      "author" => %{
        "name"       => "Maria Hill",
        "role"       => "Marketing Manager",
        "avatar_url" => @av
      }
    },
    "code_tabs" => [
      %{"filename" => "NotificationSetting.jsx", "active" => true},
      %{"filename" => "App.jsx",                 "active" => false}
    ],
    "theme" => %{
      "accent" => %{"base" => "#818cf8", "hover" => "#a5b4fc"}
    }
  }

  @layout_feature_defaults %{
    1  => @default_inline_features,
    2  => @default_six_inline,
    3  => @default_six_inline,
    4  => [],
    5  => @default_card_features,
    6  => @default_inline_features,
    7  => @default_tile_features,
    8  => @default_inline_features,
    9  => @default_inline_features,
    10 => [],
    11 => [
      %{"icon" => "trash",  "title" => "Spam report",         "body" => "Autem reprehenderit aut debitis ut. Officiis harum omnis placeat blanditiis delectus sint."},
      %{"icon" => "pencil", "title" => "Compose in markdown", "body" => "Illum et aut inventore. Ut et dignissimos quasi. Omnis saepe dolorum."},
      %{"icon" => "chat",   "title" => "Email commenting",    "body" => "Commodi quam quo. In quasi mollitia optio voluptate et est reiciendis."},
      %{"icon" => "heart",  "title" => "Customer connections","body" => "Deserunt corrupti praesentium quo vel cupiditate est occaecati ad."}
    ],
    12 => @default_inline_features,
    13 => @default_checklist_features,
    14 => @default_plain_features,
    15 => @default_tile_abs_features
  }

  @layout_heading_defaults %{
    4  => %{"eyebrow" => nil, "title" => "Everything you need to deploy your app", "lead" => nil},
    7  => %{"eyebrow" => nil, "title" => "Stay on top of customer support",
             "lead" => "Lorem ipsum dolor sit amet consect adipisicing elit. Possimus magnam voluptatum cupiditate veritatis."},
    8  => %{"eyebrow" => nil, "title" => "Boost your productivity. Start using our app today.",
             "lead" => "Ac euismod vel sit maecenas id pellentesque eu sed consectetur. Malesuada adipiscing sagittis vel nulla."},
    11 => %{"eyebrow" => nil, "title" => "Stay on top of customer support",
             "lead" => "Lorem ipsum dolor sit amet consect adipisicing elit."},
    13 => %{"eyebrow" => "Everything you need", "title" => "All-in-one platform",
             "lead" => "Lorem ipsum, dolor sit amet consectetur adipisicing elit. Maiores impedit perferendis suscipit eaque."},
    14 => %{"eyebrow" => nil, "title" => "All-in-one platform",
             "lead" => "Lorem ipsum dolor sit amet consect adipisicing elit. Possimus magnam voluptatum cupiditate veritatis."},
    15 => %{"eyebrow" => "Deploy faster", "title" => "Everything you need to deploy your app",
             "lead" => "Quis tellus eget adipiscing convallis sit sit eget aliquet quis. Suspendisse eget egestas a elementum pulvinar."}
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

  @doc """
  Returns a config pre-tuned for a specific layout number.
  Sets correct features list, heading, and eyebrow per layout.
  """
  def defaults_for(n) when is_integer(n) and n in 1..15 do
    heading_overrides = Map.get(@layout_heading_defaults, n, %{})
    feature_overrides = %{"features" => Map.get(@layout_feature_defaults, n, @default_inline_features)}

    @default_config
    |> deep_merge(heading_overrides)
    |> deep_merge(feature_overrides)
    |> Map.put("layout", n)
  end
  def defaults_for(_), do: @default_config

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
