defmodule MycredentialsWeb.ContentLayouts do
  @moduledoc """
  All 7 content section layout templates.

  Do not call these directly — always go through `ContentComponent`.

  CSS custom properties:
    --content-accent        eyebrow + icon + border colour
    --content-accent-hover  hover state for links
  """

  use MycredentialsWeb, :html

  # ---------------------------------------------------------------------------
  # Shared decorative backgrounds
  # ---------------------------------------------------------------------------

  # Layout 1 — SVG grid radiating from top-centre
  defp svg_grid_top(assigns) do
    ~H"""
    <div class="absolute inset-0 -z-10 overflow-hidden">
      <svg aria-hidden="true"
        class="absolute top-0 left-[max(50%,25rem)] h-256 w-512 -translate-x-1/2 mask-[radial-gradient(64rem_64rem_at_top,white,transparent)] stroke-gray-800">
        <defs>
          <pattern id="content-grid-1" width="200" height="200" x="50%" y="-1" patternUnits="userSpaceOnUse">
            <path d="M100 200V.5M.5 .5H200" fill="none" />
          </pattern>
        </defs>
        <svg x="50%" y="-1" class="overflow-visible fill-gray-800/50">
          <path d="M-100.5 0h201v201h-201Z M699.5 0h201v201h-201Z M499.5 400h201v201h-201Z M-300.5 600h201v201h-201Z" stroke-width="0" />
        </svg>
        <rect width="100%" height="100%" fill="url(#content-grid-1)" stroke-width="0" />
      </svg>
    </div>
    """
  end

  # Layout 2 — pink/purple blob top-left
  defp gradient_blob_pink(assigns) do
    ~H"""
    <div aria-hidden="true"
      class="absolute -top-80 left-[max(6rem,33%)] -z-10 transform-gpu blur-3xl sm:left-1/2 md:top-20 lg:ml-20 xl:top-3 xl:ml-56">
      <div
        style="clip-path: polygon(63.1% 29.6%, 100% 17.2%, 76.7% 3.1%, 48.4% 0.1%, 44.6% 4.8%, 54.5% 25.4%, 59.8% 49.1%, 55.3% 57.9%, 44.5% 57.3%, 27.8% 48%, 35.1% 81.6%, 0% 97.8%, 39.3% 100%, 35.3% 81.5%, 97.2% 52.8%, 63.1% 29.6%)"
        class="aspect-801/1036 w-200.25 bg-linear-to-tr from-[#ff80b5] to-[#9089fc] opacity-20">
      </div>
    </div>
    """
  end

  # Layout 2 — SVG grid behind right sidebar column
  defp svg_grid_sidebar(assigns) do
    ~H"""
    <svg aria-hidden="true"
      class="absolute -top-160 left-1 -z-10 h-256 w-702 -translate-x-1/2 mask-[radial-gradient(64rem_64rem_at_111.5rem_0%,white,transparent)] stroke-white/10">
      <defs>
        <pattern id="content-grid-2" width="200" height="200" patternUnits="userSpaceOnUse">
          <path d="M0.5 0V200M200 0.5L0 0.499983" />
        </pattern>
      </defs>
      <rect width="100%" height="100%" fill="url(#content-grid-2)" stroke-width="0" />
    </svg>
    """
  end

  # ---------------------------------------------------------------------------
  # Shared content partials
  # ---------------------------------------------------------------------------

  # Eyebrow + h1 + optional lead paragraph
  defp content_heading(assigns) do
    ~H"""
    <p class="text-base/7 font-semibold" style="color: var(--content-accent);">
      <%= @eyebrow %>
    </p>
    <h1 class="mt-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl">
      <%= @title %>
    </h1>
    <p :if={@lead} class="mt-6 text-xl/8 text-gray-300"><%= @lead %></p>
    """
  end

  # Feature / check list — icon + bold title + body
  defp feature_list(assigns) do
    ~H"""
    <ul role="list" class="mt-8 space-y-8 text-gray-400">
      <li :for={item <- @items} class="flex gap-x-3">
        <.feature_icon name={item["icon"]} />
        <span>
          <strong class="font-semibold text-white"><%= item["title"] %></strong>
          <%= " " <> item["body"] %>
        </span>
      </li>
    </ul>
    """
  end

  # Feature icons (filled 20px)
  defp feature_icon(%{name: "cloud_upload"} = assigns) do
    ~H"""
    <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
      class="mt-1 size-5 flex-none" style="color: var(--content-accent);">
      <path d="M5.5 17a4.5 4.5 0 0 1-1.44-8.765 4.5 4.5 0 0 1 8.302-3.046 3.5 3.5 0 0 1 4.504 4.272A4 4 0 0 1 15 17H5.5Zm3.75-2.75a.75.75 0 0 0 1.5 0V9.66l1.95 2.1a.75.75 0 1 0 1.1-1.02l-3.25-3.5a.75.75 0 0 0-1.1 0l-3.25 3.5a.75.75 0 1 0 1.1 1.02l1.95-2.1v4.59Z"
        clip-rule="evenodd" fill-rule="evenodd" />
    </svg>
    """
  end

  defp feature_icon(%{name: "padlock"} = assigns) do
    ~H"""
    <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
      class="mt-1 size-5 flex-none" style="color: var(--content-accent);">
      <path d="M10 1a4.5 4.5 0 0 0-4.5 4.5V9H5a2 2 0 0 0-2 2v6a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-6a2 2 0 0 0-2-2h-.5V5.5A4.5 4.5 0 0 0 10 1Zm3 8V5.5a3 3 0 1 0-6 0V9h6Z"
        clip-rule="evenodd" fill-rule="evenodd" />
    </svg>
    """
  end

  defp feature_icon(%{name: "server_stack"} = assigns) do
    ~H"""
    <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
      class="mt-1 size-5 flex-none" style="color: var(--content-accent);">
      <path d="M4.632 3.533A2 2 0 0 1 6.577 2h6.846a2 2 0 0 1 1.945 1.533l1.976 8.234A3.489 3.489 0 0 0 16 11.5H4c-.476 0-.93.095-1.344.267l1.976-8.234Z" />
      <path d="M4 13a2 2 0 1 0 0 4h12a2 2 0 1 0 0-4H4Zm11.24 2a.75.75 0 0 1 .75-.75H16a.75.75 0 0 1 .75.75v.01a.75.75 0 0 1-.75.75h-.01a.75.75 0 0 1-.75-.75V15Zm-2.25-.75a.75.75 0 0 0-.75.75v.01c0 .414.336.75.75.75H13a.75.75 0 0 0 .75-.75V15a.75.75 0 0 0-.75-.75h-.01Z"
        clip-rule="evenodd" fill-rule="evenodd" />
    </svg>
    """
  end

  defp feature_icon(assigns) do
    # check_circle — used in layout 7
    ~H"""
    <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
      class="mt-1 size-5 flex-none" style="color: var(--content-accent);">
      <path d="M10 18a8 8 0 1 0 0-16 8 8 0 0 0 0 16Zm3.857-9.809a.75.75 0 0 0-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 1 0-1.06 1.061l2.5 2.5a.75.75 0 0 0 1.137-.089l4-5.5Z"
        clip-rule="evenodd" fill-rule="evenodd" />
    </svg>
    """
  end

  # H2 subheading + body paragraph inside prose column
  defp subheading_block(assigns) do
    ~H"""
    <h2 class={@class || "mt-16 text-2xl font-bold tracking-tight text-white"}>
      <%= @title %>
    </h2>
    <p class="mt-6"><%= @body %></p>
    """
  end

  # Inline blockquote with border-l (layouts 2, 7)
  defp blockquote_inline(assigns) do
    ~H"""
    <figure class="border-l pl-8" style="border-color: var(--content-accent);">
      <blockquote class="text-xl/8 font-semibold tracking-tight text-white">
        <p>"<%= @quote %>"</p>
      </blockquote>
      <figcaption class="mt-8 flex gap-x-4">
        <img :if={@author["avatar_url"]} src={@author["avatar_url"]} alt=""
          class="mt-1 size-10 flex-none rounded-full bg-gray-800" />
        <div class="text-sm/6">
          <div class="font-semibold text-white"><%= @author["name"] %></div>
          <div :if={@author["handle"]} class="text-gray-400"><%= @author["handle"] %></div>
        </div>
      </figcaption>
    </figure>
    """
  end

  # Stats grid — "large" style (layout 3, text-6xl)
  defp stats_large(assigns) do
    ~H"""
    <dl class="mt-6 grid grid-cols-1 gap-x-8 gap-y-4 sm:grid-cols-2">
      <div :for={{stat, i} <- Enum.with_index(@stats)}
        class={[
          "flex flex-col gap-y-2 pb-4",
          if(i < length(@stats) - 2,
            do: "border-b border-dotted border-gray-700",
            else: "max-sm:border-b max-sm:border-dotted max-sm:border-gray-700 max-sm:pb-4"
          )
        ]}>
        <dt class="text-sm/6 text-gray-400"><%= stat["label"] %></dt>
        <dd class="order-first text-6xl font-semibold tracking-tight text-white">
          <%= stat["value"] %>
        </dd>
      </div>
    </dl>
    """
  end

  # Stats grid — "compact" style (layout 5, text-3xl)
  defp stats_compact(assigns) do
    ~H"""
    <dl class="mt-10 grid grid-cols-2 gap-8 border-t border-gray-800 pt-10 sm:grid-cols-4">
      <div :for={stat <- @stats}>
        <dt class="text-sm/6 font-semibold text-gray-400"><%= stat["label"] %></dt>
        <dd class="mt-2 text-3xl/10 font-bold tracking-tight text-white"><%= stat["value"] %></dd>
      </div>
    </dl>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 1 — Sticky screenshot right, scrolling long-form article left
  # ---------------------------------------------------------------------------
  def layout_1(assigns) do
    ~H"""
    <div class="relative isolate overflow-hidden bg-gray-900 px-6 py-24 sm:py-32 lg:overflow-visible lg:px-0">
      <.svg_grid_top />
      <div class="mx-auto grid max-w-2xl grid-cols-1 gap-x-8 gap-y-16 lg:mx-0 lg:max-w-none lg:grid-cols-2 lg:items-start lg:gap-y-10">

        <%!-- Row 1: heading (left col, row 1) --%>
        <div class="lg:col-span-2 lg:col-start-1 lg:row-start-1 lg:mx-auto lg:grid lg:w-full lg:max-w-7xl lg:grid-cols-2 lg:gap-x-8 lg:px-8">
          <div class="lg:pr-4">
            <div class="lg:max-w-lg">
              <.content_heading eyebrow={@eyebrow} title={@title} lead={@lead} />
            </div>
          </div>
        </div>

        <%!-- Right col: sticky screenshot (spans 2 rows) --%>
        <div class="-mt-12 -ml-12 p-12 lg:sticky lg:top-4 lg:col-start-2 lg:row-span-2 lg:row-start-1 lg:overflow-hidden">
          <img src={@screenshot_url} alt={@screenshot_alt || ""}
            class="w-3xl max-w-none rounded-xl bg-gray-800 shadow-xl ring-1 ring-white/10 sm:w-228" />
        </div>

        <%!-- Row 2: body content (left col, row 2) --%>
        <div class="lg:col-span-2 lg:col-start-1 lg:row-start-2 lg:mx-auto lg:grid lg:w-full lg:max-w-7xl lg:grid-cols-2 lg:gap-x-8 lg:px-8">
          <div class="lg:pr-4">
            <div class="max-w-xl text-base/7 text-gray-400 lg:max-w-lg">
              <p :for={para <- (@body_paragraphs || [])}><%= para %></p>
              <.feature_list :if={@feature_list != []} items={@feature_list} />
              <p :if={@trailing_paragraph} class="mt-8"><%= @trailing_paragraph %></p>
              <.subheading_block :if={@subheading}
                title={@subheading["title"]}
                body={@subheading["body"]}
                class="mt-16 text-2xl font-bold tracking-tight text-white" />
            </div>
          </div>
        </div>

      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 2 — Blockquote sidebar right, long-form article left, pink blob bg
  # ---------------------------------------------------------------------------
  def layout_2(assigns) do
    bq = assigns.blockquote || %{}
    assigns = assign(assigns, :bq, bq)

    ~H"""
    <div class="relative isolate overflow-hidden bg-gray-900 py-24 sm:py-32">
      <.gradient_blob_pink />
      <div class="mx-auto max-w-7xl px-6 lg:px-8">

        <%!-- Heading — left aligned --%>
        <div class="mx-auto max-w-2xl lg:mx-0">
          <.content_heading eyebrow={@eyebrow} title={@title} lead={@lead} />
        </div>

        <div class="mx-auto mt-16 grid max-w-2xl grid-cols-1 gap-x-8 gap-y-16 lg:mx-0 lg:mt-10 lg:max-w-none lg:grid-cols-12">

          <%!-- Right: blockquote sidebar (order-last on lg) --%>
          <div class="relative lg:order-last lg:col-span-5">
            <.svg_grid_sidebar />
            <.blockquote_inline
              quote={@bq["quote"]}
              author={@bq["author"] || %{}} />
          </div>

          <%!-- Left: article body --%>
          <div class="max-w-xl text-base/7 text-gray-400 lg:col-span-7">
            <p :for={para <- (@body_paragraphs || [])}><%= para %></p>
            <.feature_list :if={@feature_list != []} items={@feature_list} />
            <p :if={@trailing_paragraph} class="mt-8"><%= @trailing_paragraph %></p>
            <.subheading_block :if={@subheading}
              title={@subheading["title"]}
              body={@subheading["body"]}
              class="mt-16 text-2xl font-bold tracking-tight text-white" />
          </div>

        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 3 — About page: photo mosaic right, mission + large stats left
  # ---------------------------------------------------------------------------
  def layout_3(assigns) do
    mosaic = assigns.photo_mosaic || []
    stats  = assigns.stats || []
    mission = assigns.mission || %{}

    assigns =
      assigns
      |> assign(:mosaic, mosaic)
      |> assign(:stats, stats)
      |> assign(:mission, mission)

    ~H"""
    <div class="overflow-hidden bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-2xl px-6 lg:max-w-7xl lg:px-8">

        <%!-- Heading band — max-w-4xl --%>
        <div class="max-w-4xl">
          <.content_heading eyebrow={@eyebrow} title={@title} lead={@lead} />
        </div>

        <section class="mt-20 grid grid-cols-1 lg:grid-cols-2 lg:gap-x-8 lg:gap-y-16">

          <%!-- Mission text — top-left --%>
          <div class="lg:pr-8">
            <h2 class="text-2xl font-semibold tracking-tight text-pretty text-white">
              <%= @mission["heading"] %>
            </h2>
            <p :for={para <- (@mission["paragraphs"] || [])}
              class="mt-6 text-base/7 text-gray-400">
              <%= para %>
            </p>
          </div>

          <%!-- Photo mosaic — right, spans 2 rows --%>
          <div class="pt-16 lg:row-span-2 lg:-mr-16 xl:mr-auto">
            <div class="-mx-8 grid grid-cols-2 gap-4 sm:-mx-16 sm:grid-cols-4 lg:mx-0 lg:grid-cols-2 xl:gap-8">
              <div :for={{url, i} <- Enum.with_index(@mosaic)}
                class={[
                  "aspect-square overflow-hidden rounded-xl outline-1 -outline-offset-1 outline-white/10",
                  if(rem(i, 2) == 1, do: "-mt-8 lg:-mt-40", else: "")
                ]}>
                <img src={url} alt="" class="block size-full object-cover" />
              </div>
            </div>
          </div>

          <%!-- Stats — bottom-left --%>
          <div class="max-lg:mt-16 lg:col-span-1">
            <p class="text-base/7 font-semibold text-gray-400">
              <%= @numbers_heading || "The numbers" %>
            </p>
            <hr class="mt-6 border-t border-gray-700" />
            <.stats_large stats={@stats} />
          </div>

        </section>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 4 — Two-col prose + CTA button + full-width fading screenshot
  # ---------------------------------------------------------------------------
  def layout_4(assigns) do
    two_col = assigns.two_col_prose || [[], []]
    col_left  = Enum.at(two_col, 0, [])
    col_right = Enum.at(two_col, 1, [])
    cta = assigns.cta || %{}

    assigns =
      assigns
      |> assign(:col_left, col_left)
      |> assign(:col_right, col_right)
      |> assign(:cta, cta)

    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto max-w-2xl lg:mx-0 lg:max-w-none">
          <.content_heading eyebrow={@eyebrow} title={@title} lead={nil} />

          <%!-- Two-col prose --%>
          <div class="mt-10 grid max-w-xl grid-cols-1 gap-8 text-base/7 text-gray-300 lg:max-w-none lg:grid-cols-2">
            <div>
              <p :for={{para, i} <- Enum.with_index(@col_left)}
                class={if(i > 0, do: "mt-8", else: "")}>
                <%= para %>
              </p>
            </div>
            <div>
              <p :for={{para, i} <- Enum.with_index(@col_right)}
                class={if(i > 0, do: "mt-8", else: "")}>
                <%= para %>
              </p>
            </div>
          </div>

          <%!-- CTA --%>
          <div :if={@cta["label"]} class="mt-10 flex">
            <a href={@cta["href"] || "#"}
              class={if @cta["style"] == "link",
                do: "text-base/7 font-semibold hover:opacity-80",
                else: "rounded-md px-3.5 py-2.5 text-sm font-semibold text-white shadow-xs focus-visible:outline-2 focus-visible:outline-offset-2"}
              style={if @cta["style"] != "link",
                do: "background-color: var(--content-accent);",
                else: "color: var(--content-accent);"}>
              <%= @cta["label"] %>
              <span :if={@cta["style"] == "link"} aria-hidden="true"> &rarr;</span>
            </a>
          </div>
        </div>
      </div>

      <%!-- Full-width screenshot with bottom fade --%>
      <div :if={@screenshot_url} class="relative overflow-hidden pt-16 lg:pt-20">
        <div class="mx-auto max-w-7xl px-6 lg:px-8">
          <img src={@screenshot_url} alt={@screenshot_alt || ""}
            class="mb-[-12%] rounded-xl shadow-xl ring-1 ring-white/10" />
          <div aria-hidden="true" class="relative">
            <div class="absolute -inset-x-20 bottom-0 bg-linear-to-t from-gray-900 pt-[7%]"></div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 5 — Testimonial card left + text + compact stats + text-link CTA
  # ---------------------------------------------------------------------------
  def layout_5(assigns) do
    bq  = assigns.blockquote || %{}
    cta = assigns.cta || %{}

    assigns =
      assigns
      |> assign(:bq, bq)
      |> assign(:cta, cta)

    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto grid max-w-2xl grid-cols-1 items-start gap-x-8 gap-y-16 sm:gap-y-24 lg:mx-0 lg:max-w-none lg:grid-cols-2">

          <%!-- Left: decorative testimonial card --%>
          <div class="lg:pr-4">
            <div class="relative overflow-hidden rounded-3xl bg-gray-800 px-6 pt-64 pb-9 after:pointer-events-none after:absolute after:inset-0 after:rounded-3xl after:inset-ring after:inset-ring-white/10 sm:px-12 lg:max-w-lg lg:px-8 lg:pb-8 xl:px-10 xl:pb-10">
              <%!-- Background photo with overlay --%>
              <img :if={@bq["bg_photo_url"]} src={@bq["bg_photo_url"]} alt=""
                class="absolute inset-0 size-full rounded-3xl object-cover brightness-125 saturate-0" />
              <div class="absolute inset-0 bg-gray-900 mix-blend-multiply"></div>
              <%!-- Blur blob --%>
              <div aria-hidden="true"
                class="absolute top-1/2 left-1/2 -ml-16 -translate-x-1/2 -translate-y-1/2 transform-gpu blur-3xl">
                <div
                  style="clip-path: polygon(74.1% 44.1%, 100% 61.6%, 97.5% 26.9%, 85.5% 0.1%, 80.7% 2%, 72.5% 32.5%, 60.2% 62.4%, 52.4% 68.1%, 47.5% 58.3%, 45.2% 34.5%, 27.5% 76.7%, 0.1% 64.9%, 17.9% 100%, 27.6% 76.8%, 76.1% 97.7%, 74.1% 44.1%)"
                  class="aspect-1097/845 w-274.25 bg-linear-to-tr from-[#ff4694] to-[#776fff] opacity-40">
                </div>
              </div>
              <%!-- Quotation mark SVG --%>
              <figure class="relative isolate">
                <svg viewBox="0 0 162 128" fill="none" aria-hidden="true"
                  class="absolute -top-4 -left-2 -z-10 h-32 stroke-white/20">
                  <path id="content-quote-path"
                    d="M65.5697 118.507L65.8918 118.89C68.9503 116.314 71.367 113.253 73.1386 109.71C74.9162 106.155 75.8027 102.28 75.8027 98.0919C75.8027 94.237 75.16 90.6155 73.8708 87.2314C72.5851 83.8565 70.8137 80.9533 68.553 78.5292C66.4529 76.1079 63.9476 74.2482 61.0407 72.9536C58.2795 71.4949 55.276 70.767 52.0386 70.767C48.9935 70.767 46.4686 71.1668 44.4872 71.9924L44.4799 71.9955L44.4726 71.9988C42.7101 72.7999 41.1035 73.6831 39.6544 74.6492C38.2407 75.5916 36.8279 76.455 35.4159 77.2394L35.4047 77.2457L35.3938 77.2525C34.2318 77.9787 32.6713 78.3634 30.6736 78.3634C29.0405 78.3634 27.5131 77.2868 26.1274 74.8257C24.7483 72.2185 24.0519 69.2166 24.0519 65.8071C24.0519 60.0311 25.3782 54.4081 28.0373 48.9335C30.703 43.4454 34.3114 38.345 38.8667 33.6325C43.5812 28.761 49.0045 24.5159 55.1389 20.8979C60.1667 18.0071 65.4966 15.6179 71.1291 13.7305C73.8626 12.8145 75.8027 10.2968 75.8027 7.38572C75.8027 3.6497 72.6341 0.62247 68.8814 1.1527C61.1635 2.2432 53.7398 4.41426 46.6119 7.66522C37.5369 11.6459 29.5729 17.0612 22.7236 23.9105C16.0322 30.6019 10.618 38.4859 6.47981 47.558L6.47976 47.558L6.47682 47.5647C2.4901 56.6544 0.5 66.6148 0.5 77.4391C0.5 84.2996 1.61702 90.7679 3.85425 96.8404L3.8558 96.8445C6.08991 102.749 9.12394 108.02 12.959 112.654L12.959 112.654L12.9646 112.661C16.8027 117.138 21.2829 120.739 26.4034 123.459L26.4033 123.459L26.4144 123.465C31.5505 126.033 37.0873 127.316 43.0178 127.316C47.5035 127.316 51.6783 126.595 55.5376 125.148L55.5376 125.148L55.5477 125.144C59.5516 123.542 63.0052 121.456 65.9019 118.881L65.5697 118.507Z" />
                  <use x="86" href="#content-quote-path" />
                </svg>
                <img :if={@bq["logo_url"]} src={@bq["logo_url"]} alt=""
                  class="h-12 w-auto" />
                <blockquote class="mt-6 text-xl/8 font-semibold text-white">
                  <p>"<%= @bq["quote"] %>"</p>
                </blockquote>
                <figcaption :if={@bq["caption"]} class="mt-6 text-sm/6 text-gray-300">
                  <%= @bq["caption"] %>
                </figcaption>
              </figure>
            </div>
          </div>

          <%!-- Right: heading + prose + stats + CTA --%>
          <div>
            <div class="text-base/7 text-gray-400 lg:max-w-lg">
              <.content_heading eyebrow={@eyebrow} title={@title} lead={nil} />
              <div class="max-w-xl">
                <p :for={{para, i} <- Enum.with_index(@body_paragraphs || [])}
                  class={if(i == 0, do: "mt-6", else: "mt-8")}>
                  <%= para %>
                </p>
              </div>
            </div>
            <.stats_compact stats={@stats || []} />
            <div :if={@cta["label"]} class="mt-10 flex">
              <a href={@cta["href"] || "#"}
                class="text-base/7 font-semibold"
                style="color: var(--content-accent);">
                <%= @cta["label"] %> <span aria-hidden="true">&rarr;</span>
              </a>
            </div>
          </div>

        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 6 — Full-bleed photo left half + text + icon list right
  # ---------------------------------------------------------------------------
  def layout_6(assigns) do
    ~H"""
    <div class="relative bg-gray-900">
      <div class="mx-auto max-w-7xl lg:flex lg:justify-between lg:px-8 xl:justify-end">

        <%!-- Left: photo panel --%>
        <div :if={@side_photo_url}
          class="lg:flex lg:w-1/2 lg:shrink lg:grow-0 xl:absolute xl:inset-y-0 xl:right-1/2 xl:w-1/2">
          <div class="relative h-80 lg:-ml-8 lg:h-auto lg:w-full lg:grow xl:ml-0">
            <img src={@side_photo_url} alt=""
              class="absolute inset-0 size-full bg-gray-800 object-cover" />
          </div>
        </div>

        <%!-- Right: text content --%>
        <div class="px-6 lg:contents">
          <div class="mx-auto max-w-2xl pt-16 pb-24 sm:pt-20 sm:pb-32 lg:mr-0 lg:ml-8 lg:w-full lg:max-w-lg lg:flex-none lg:pt-32 xl:w-1/2">
            <.content_heading eyebrow={@eyebrow} title={@title} lead={@lead} />
            <div class="mt-10 max-w-xl text-base/7 text-gray-400 lg:max-w-none">
              <p :for={para <- (@body_paragraphs || [])}><%= para %></p>
              <.feature_list :if={@feature_list != []} items={@feature_list} />
              <p :if={@trailing_paragraph} class="mt-8"><%= @trailing_paragraph %></p>
              <.subheading_block :if={@subheading}
                title={@subheading["title"]}
                body={@subheading["body"]}
                class="mt-16 text-2xl font-bold tracking-tight text-white" />
            </div>
          </div>
        </div>

      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 7 — Narrow centred long-form article / blog post
  # ---------------------------------------------------------------------------
  def layout_7(assigns) do
    bq  = assigns.blockquote || %{}
    fig = assigns.article_figure || %{}
    sub2 = assigns.second_subheading || %{}

    assigns =
      assigns
      |> assign(:bq, bq)
      |> assign(:fig, fig)
      |> assign(:sub2, sub2)

    ~H"""
    <div class="bg-gray-900 px-6 py-32 lg:px-8">
      <div class="mx-auto max-w-3xl text-base/7 text-gray-300">
        <.content_heading eyebrow={@eyebrow} title={@title} lead={@lead} />

        <div class="mt-10 max-w-2xl text-gray-400">
          <%!-- Opening prose --%>
          <p :for={para <- (@body_paragraphs || [])}><%= para %></p>

          <%!-- Check/feature list --%>
          <.feature_list :if={@feature_list != []} items={@feature_list} />

          <%!-- Trailing prose + first subheading --%>
          <p :if={@trailing_paragraph} class="mt-8"><%= @trailing_paragraph %></p>

          <.subheading_block :if={@subheading}
            title={@subheading["title"]}
            body={@subheading["body"]}
            class="mt-16 text-3xl font-semibold tracking-tight text-pretty text-white" />

          <%!-- Inline blockquote --%>
          <figure :if={@bq["quote"]} class="mt-10 border-l pl-9"
            style="border-color: var(--content-accent);">
            <blockquote class="font-semibold text-white">
              <p>"<%= @bq["quote"] %>"</p>
            </blockquote>
            <figcaption :if={@bq["author"]} class="mt-6 flex gap-x-4">
              <img :if={@bq["author"]["avatar_url"]} src={@bq["author"]["avatar_url"]} alt=""
                class="size-6 flex-none rounded-full bg-gray-800" />
              <div class="text-sm/6">
                <strong class="font-semibold text-white"><%= @bq["author"]["name"] %></strong>
                <span :if={@bq["author"]["handle"]}> – <%= @bq["author"]["handle"] %></span>
              </div>
            </figcaption>
          </figure>

          <%!-- Post-quote prose --%>
          <p :if={@trailing_paragraph} class="mt-10"><%= @trailing_paragraph %></p>
        </div>

        <%!-- Article figure (wide image + caption) --%>
        <figure :if={@fig["image_url"]} class="mt-16">
          <img src={@fig["image_url"]} alt=""
            class="aspect-video rounded-xl bg-gray-800 object-cover" />
          <figcaption :if={@fig["caption"]} class="mt-4 flex gap-x-2 text-sm/6 text-gray-400">
            <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
              class="mt-0.5 size-5 flex-none text-gray-600">
              <path d="M18 10a8 8 0 1 1-16 0 8 8 0 0 1 16 0Zm-7-4a1 1 0 1 1-2 0 1 1 0 0 1 2 0ZM9 9a.75.75 0 0 0 0 1.5h.253a.25.25 0 0 1 .244.304l-.459 2.066A1.75 1.75 0 0 0 10.747 15H11a.75.75 0 0 0 0-1.5h-.253a.25.25 0 0 1-.244-.304l.459-2.066A1.75 1.75 0 0 0 9.253 9H9Z"
                clip-rule="evenodd" fill-rule="evenodd" />
            </svg>
            <%= @fig["caption"] %>
          </figcaption>
        </figure>

        <%!-- Second subheading section --%>
        <div :if={@sub2["title"]} class="mt-16 max-w-2xl text-gray-400">
          <h2 class="text-3xl font-semibold tracking-tight text-pretty text-white">
            <%= @sub2["title"] %>
          </h2>
          <p :for={{para, i} <- Enum.with_index(@sub2["body_paragraphs"] || [])}
            class={if(i == 0, do: "mt-6", else: "mt-8")}>
            <%= para %>
          </p>
        </div>

      </div>
    </div>
    """
  end
end
