defmodule MycredentialsWeb.HeroLayouts do
  @moduledoc """
  All 12 hero section layout templates as HEEx function components.

  Each layout receives the full `assigns` map from `HeroComponent` and reads
  only the slots it needs. Theme colours are always available via CSS custom
  properties set on the parent wrapper div by `HeroComponent`.

  Do not call these directly — always go through `HeroComponent`.
  """

  use MycredentialsWeb, :html

  # ---------------------------------------------------------------------------
  # Shared partials (nav, badge variants, blob)
  # ---------------------------------------------------------------------------

  # Standard sticky header nav (layouts 1,5,6,7,8,10,11,12)
  defp nav(assigns) do
    ~H"""
    <header class="absolute inset-x-0 top-0 z-50">
      <nav aria-label="Global" class="flex items-center justify-between p-6 lg:px-8">
        <div class="flex lg:flex-1">
          <a href="#" class="-m-1.5 p-1.5">
            <span class="sr-only"><%= @nav["logo_alt"] %></span>
            <img src={@nav["logo_url"]} alt="" class="h-8 w-auto" />
          </a>
        </div>
        <div class="flex lg:hidden">
          <button type="button" command="show-modal" commandfor="mobile-menu"
            class="-m-2.5 inline-flex items-center justify-center rounded-md p-2.5 text-gray-200">
            <span class="sr-only">Open main menu</span>
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true" class="size-6">
              <path d="M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25h16.5" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
          </button>
        </div>
        <div class="hidden lg:flex lg:gap-x-12">
          <a :for={link <- @nav["links"]} href={link["href"]} class="text-sm/6 font-semibold text-white">
            <%= link["label"] %>
          </a>
        </div>
        <div class="hidden lg:flex lg:flex-1 lg:justify-end">
          <a href={@nav["login"]["href"]} class="text-sm/6 font-semibold text-white">
            <%= @nav["login"]["label"] %> <span aria-hidden="true">&rarr;</span>
          </a>
        </div>
      </nav>
      <el-dialog>
        <dialog id="mobile-menu" class="backdrop:bg-transparent lg:hidden">
          <div tabindex="0" class="fixed inset-0 focus:outline-none">
            <el-dialog-panel class="fixed inset-y-0 right-0 z-50 w-full overflow-y-auto bg-gray-900 p-6 sm:max-w-sm sm:ring-1 sm:ring-gray-100/10">
              <div class="flex items-center justify-between">
                <a href="#" class="-m-1.5 p-1.5">
                  <span class="sr-only"><%= @nav["logo_alt"] %></span>
                  <img src={@nav["logo_url"]} alt="" class="h-8 w-auto" />
                </a>
                <button type="button" command="close" commandfor="mobile-menu" class="-m-2.5 rounded-md p-2.5 text-gray-200">
                  <span class="sr-only">Close menu</span>
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true" class="size-6">
                    <path d="M6 18 18 6M6 6l12 12" stroke-linecap="round" stroke-linejoin="round" />
                  </svg>
                </button>
              </div>
              <div class="mt-6 flow-root">
                <div class="-my-6 divide-y divide-white/10">
                  <div class="space-y-2 py-6">
                    <a :for={link <- @nav["links"]} href={link["href"]}
                      class="-mx-3 block rounded-lg px-3 py-2 text-base/7 font-semibold text-white hover:bg-white/5">
                      <%= link["label"] %>
                    </a>
                  </div>
                  <div class="py-6">
                    <a href={@nav["login"]["href"]}
                      class="-mx-3 block rounded-lg px-3 py-2.5 text-base/7 font-semibold text-white hover:bg-white/5">
                      <%= @nav["login"]["label"] %>
                    </a>
                  </div>
                </div>
              </div>
            </el-dialog-panel>
          </div>
        </dialog>
      </el-dialog>
    </header>
    """
  end

  # Rounded pill badge (layouts 1,5,6,7,9,10)
  defp pill_badge(assigns) do
    ~H"""
    <div class="hidden sm:mb-8 sm:flex sm:justify-center">
      <div class="relative rounded-full px-3 py-1 text-sm/6 hero-ring-pill"
        style="color: var(--hero-text-badge); outline: 1px solid var(--hero-ring);">
        <%= @badge["text"] %>
        <a href={@badge["link_href"]} class="font-semibold" style="color: var(--hero-accent);">
          <span aria-hidden="true" class="absolute inset-0"></span>
          <%= @badge["link_text"] %> <span aria-hidden="true">&rarr;</span>
        </a>
      </div>
    </div>
    """
  end

  # Left-aligned pill badge for split layouts (layouts 9,10)
  defp pill_badge_left(assigns) do
    ~H"""
    <div class="hidden sm:mt-32 sm:flex lg:mt-16">
      <div class="relative rounded-full px-3 py-1 text-sm/6 whitespace-nowrap"
        style="color: var(--hero-text-badge); outline: 1px solid var(--hero-ring);">
        <%= @badge["text"] %>
        <a href={@badge["link_href"]} class="font-semibold whitespace-nowrap" style="color: var(--hero-accent);">
          <span aria-hidden="true" class="absolute inset-0"></span>
          <%= @badge["link_text"] %> <span aria-hidden="true">&rarr;</span>
        </a>
      </div>
    </div>
    """
  end

  # Inline split badge (layouts 2,3,4)
  defp inline_badge(assigns) do
    ~H"""
    <div class="mt-24 sm:mt-32 lg:mt-16">
      <a href={@badge["link_href"]} class="inline-flex space-x-6">
        <span class="rounded-full px-3 py-1 text-sm/6 font-semibold ring-1 ring-inset"
          style="background-color: color-mix(in srgb, var(--hero-accent) 10%, transparent);
                 color: var(--hero-accent);
                 --tw-ring-color: color-mix(in srgb, var(--hero-accent) 25%, transparent);">
          What's new
        </span>
        <span class="inline-flex items-center space-x-2 text-sm/6 font-medium text-gray-300">
          <span><%= @badge["link_text"] %></span>
          <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true" class="size-5 text-gray-500">
            <path d="M8.22 5.22a.75.75 0 0 1 1.06 0l4.25 4.25a.75.75 0 0 1 0 1.06l-4.25 4.25a.75.75 0 0 1-1.06-1.06L11.94 10 8.22 6.28a.75.75 0 0 1 0-1.06Z" clip-rule="evenodd" fill-rule="evenodd" />
          </svg>
        </span>
      </a>
    </div>
    """
  end

  # "We're hiring" badge for layout 8
  defp hiring_badge(assigns) do
    ~H"""
    <div class="flex">
      <div class="relative flex items-center gap-x-4 rounded-full bg-white/5 px-4 py-1 text-sm/6 text-gray-300 ring-1 ring-white/10 hover:ring-white/20">
        <span class="font-semibold" style="color: var(--hero-accent);"><%= @badge["text"] %></span>
        <span aria-hidden="true" class="h-4 w-px bg-white/10"></span>
        <a href={@badge["link_href"]} class="flex items-center gap-x-1">
          <span aria-hidden="true" class="absolute inset-0"></span>
          <%= @badge["link_text"] %>
          <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true" class="-mr-2 size-5 text-gray-400">
            <path d="M8.22 5.22a.75.75 0 0 1 1.06 0l4.25 4.25a.75.75 0 0 1 0 1.06l-4.25 4.25a.75.75 0 0 1-1.06-1.06L11.94 10 8.22 6.28a.75.75 0 0 1 0-1.06Z" clip-rule="evenodd" fill-rule="evenodd" />
          </svg>
        </a>
      </div>
    </div>
    """
  end

  # Gradient blob div (shared by layouts 1,2,5,6,7,11)
  defp blob(assigns) do
    ~H"""
    <div style={@style} class={@class}></div>
    """
  end

  # Standard CTA block
  defp cta_buttons(assigns) do
    ~H"""
    <div class={@class}>
      <a href={@primary["href"]} class="rounded-md px-3.5 py-2.5 text-sm font-semibold text-white shadow-xs"
        style="background-color: var(--hero-accent); --tw-ring-color: var(--hero-accent-outline);">
        <%= @primary["text"] %>
      </a>
      <a href={@secondary["href"]} class="text-sm/6 font-semibold" style="color: var(--hero-text-scta);">
        <%= @secondary["text"] %> <span aria-hidden="true">→</span>
      </a>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 1 — Centred, dual blobs, announcement pill, no image
  # ---------------------------------------------------------------------------
  def layout_1(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <.nav :if={@nav["show"]} nav={@nav} />
      <div class="relative isolate px-6 pt-14 lg:px-8">
        <div aria-hidden="true" class="absolute inset-x-0 -top-40 -z-10 transform-gpu overflow-hidden blur-3xl sm:-top-80">
          <.blob style={@blob_top_style} class="relative left-[calc(50%-11rem)] aspect-1155/678 w-144.5 -translate-x-1/2 rotate-30 sm:left-[calc(50%-30rem)] sm:w-288.75" />
        </div>
        <div class="mx-auto max-w-2xl py-32 sm:py-48 lg:py-56">
          <.pill_badge badge={@badge} />
          <div class="text-center">
            <h1 class="text-5xl font-semibold tracking-tight text-balance sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
            <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
            <.cta_buttons class="mt-10 flex items-center justify-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
          </div>
        </div>
        <div aria-hidden="true" class="absolute inset-x-0 top-[calc(100%-13rem)] -z-10 transform-gpu overflow-hidden blur-3xl sm:top-[calc(100%-30rem)]">
          <.blob style={@blob_bottom_style} class="relative left-[calc(50%+3rem)] aspect-1155/678 w-144.5 -translate-x-1/2 sm:left-[calc(50%+36rem)] sm:w-288.75" />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 2 — Split, grid SVG bg, single blob, screenshot right (bare)
  # ---------------------------------------------------------------------------
  def layout_2(assigns) do
    ~H"""
    <div class="relative isolate overflow-hidden bg-gray-900">
      <svg aria-hidden="true" class="absolute inset-0 -z-10 size-full mask-[radial-gradient(100%_100%_at_top_right,white,transparent)] stroke-white/10">
        <defs>
          <pattern id="hero-grid-2" width="200" height="200" x="50%" y="-1" patternUnits="userSpaceOnUse">
            <path d="M.5 200V.5H200" fill="none" />
          </pattern>
        </defs>
        <svg x="50%" y="-1" class="overflow-visible fill-gray-800/20">
          <path d="M-200 0h201v201h-201Z M600 0h201v201h-201Z M-400 600h201v201h-201Z M200 800h201v201h-201Z" stroke-width="0" />
        </svg>
        <rect width="100%" height="100%" fill="url(#hero-grid-2)" stroke-width="0" />
      </svg>
      <div aria-hidden="true" class="absolute top-10 left-[calc(50%-4rem)] -z-10 transform-gpu blur-3xl sm:left-[calc(50%-18rem)] lg:top-[calc(50%-30rem)] lg:left-48 xl:left-[calc(50%-24rem)]">
        <.blob style={@blob_top_style} class="aspect-1108/632 w-277" />
      </div>
      <div class="mx-auto max-w-7xl px-6 pt-10 pb-24 sm:pb-32 lg:flex lg:px-8 lg:py-40">
        <div class="mx-auto max-w-2xl shrink-0 lg:mx-0 lg:pt-8">
          <img src={@nav["logo_url"]} alt={@nav["logo_alt"]} class="h-11" />
          <.inline_badge badge={@badge} />
          <h1 class="mt-10 text-5xl font-semibold tracking-tight text-pretty sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
          <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
          <.cta_buttons class="mt-10 flex items-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
        </div>
        <div class="mx-auto mt-16 flex max-w-2xl sm:mt-24 lg:mt-0 lg:mr-0 lg:ml-10 lg:max-w-none lg:flex-none xl:ml-32">
          <div class="max-w-3xl flex-none sm:max-w-5xl lg:max-w-none">
            <img width="2432" height="1442" src={@media["screenshot_url"]} alt={@media["screenshot_alt"]} class="w-304 rounded-md bg-white/5 shadow-2xl ring-1 ring-white/10" />
          </div>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 3 — Same as 2 but screenshot has ring/rounded wrapper
  # ---------------------------------------------------------------------------
  def layout_3(assigns) do
    ~H"""
    <div class="relative isolate overflow-hidden bg-gray-900">
      <svg aria-hidden="true" class="absolute inset-0 -z-10 size-full mask-[radial-gradient(100%_100%_at_top_right,white,transparent)] stroke-white/10">
        <defs>
          <pattern id="hero-grid-3" width="200" height="200" x="50%" y="-1" patternUnits="userSpaceOnUse">
            <path d="M.5 200V.5H200" fill="none" />
          </pattern>
        </defs>
        <rect width="100%" height="100%" fill="url(#hero-grid-3)" stroke-width="0" />
      </svg>
      <div class="mx-auto max-w-7xl px-6 pt-10 pb-24 sm:pb-32 lg:flex lg:px-8 lg:py-40">
        <div class="mx-auto max-w-2xl lg:mx-0 lg:shrink-0 lg:pt-8">
          <img src={@nav["logo_url"]} alt={@nav["logo_alt"]} class="h-11" />
          <.inline_badge badge={@badge} />
          <h1 class="mt-10 text-5xl font-semibold tracking-tight text-pretty sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
          <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
          <.cta_buttons class="mt-10 flex items-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
        </div>
        <div class="mx-auto mt-16 flex max-w-2xl sm:mt-24 lg:mt-0 lg:mr-0 lg:ml-10 lg:max-w-none lg:flex-none xl:ml-32">
          <div class="max-w-3xl flex-none sm:max-w-5xl lg:max-w-none">
            <div class="-m-2 rounded-xl bg-white/2.5 p-2 ring-1 ring-white/10 ring-inset lg:-m-4 lg:rounded-2xl lg:p-4">
              <img width="2432" height="1442" src={@media["screenshot_url"]} alt={@media["screenshot_alt"]} class="w-304 rounded-md bg-white/5 shadow-2xl ring-1 ring-white/10" />
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 4 — 2-col grid, indigo gradient bg, skewed panel, code editor mock
  # ---------------------------------------------------------------------------
  def layout_4(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <div class="relative isolate overflow-hidden bg-linear-to-b from-indigo-950/10">
        <div class="mx-auto max-w-7xl pt-10 pb-24 sm:pb-32 lg:grid lg:grid-cols-2 lg:gap-x-8 lg:px-8 lg:py-40">
          <div class="px-6 lg:px-0 lg:pt-4">
            <div class="mx-auto max-w-2xl">
              <div class="max-w-lg">
                <img src={@nav["logo_url"]} alt={@nav["logo_alt"]} class="h-11" />
                <.inline_badge badge={@badge} />
                <h1 class="mt-10 text-5xl font-semibold tracking-tight text-pretty sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
                <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
                <.cta_buttons class="mt-10 flex items-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
              </div>
            </div>
          </div>
          <div class="mt-20 sm:mt-24 md:mx-auto md:max-w-2xl lg:mx-0 lg:mt-0 lg:w-screen">
            <div aria-hidden="true" class="absolute inset-y-0 right-1/2 -z-10 -mr-10 w-[200%] skew-x-[-30deg] bg-gray-800/30 shadow-xl ring-1 shadow-indigo-400/10 ring-white/5 md:-mr-20 lg:-mr-36"></div>
            <div class="shadow-lg md:rounded-3xl">
              <div class="bg-indigo-500 [clip-path:inset(0)] md:[clip-path:inset(0_round_var(--radius-3xl))]"
                style="background-color: var(--hero-accent);">
                <div aria-hidden="true" class="absolute -inset-y-px left-1/2 -z-10 ml-10 w-[200%] skew-x-[-30deg] bg-indigo-100 opacity-20 inset-ring inset-ring-white md:ml-20 lg:ml-36"></div>
                <div class="relative px-6 pt-8 sm:pt-16 md:pr-0 md:pl-16">
                  <div class="mx-auto max-w-2xl md:mx-0 md:max-w-none">
                    <div class="w-screen overflow-hidden rounded-tl-xl bg-gray-900">
                      <div class="flex bg-gray-800/40 ring-1 ring-white/5">
                        <div class="-mb-px flex text-sm/6 font-medium text-gray-400">
                          <div class="border-r border-b border-r-white/10 border-b-white/20 bg-white/5 px-4 py-2 text-white">NotificationSetting.jsx</div>
                          <div class="border-r border-gray-600/10 px-4 py-2">App.jsx</div>
                        </div>
                      </div>
                      <div class="px-6 pt-6 pb-14">
                        <%!-- Code content slot --%>
                      </div>
                    </div>
                  </div>
                  <div aria-hidden="true" class="pointer-events-none absolute inset-0 ring-1 ring-white/10 ring-inset md:rounded-3xl"></div>
                </div>
              </div>
            </div>
          </div>
        </div>
        <div class="absolute inset-x-0 bottom-0 -z-10 h-24 bg-linear-to-t from-gray-900 sm:h-32"></div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 5 — Full-bleed background image, nav, blobs, centred text + pill
  # ---------------------------------------------------------------------------
  def layout_5(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <.nav :if={@nav["show"]} nav={@nav} />
      <div class="relative isolate overflow-hidden pt-14">
        <img src={@media["bg_image_url"]} alt="" class="absolute inset-0 -z-10 size-full object-cover" />
        <div aria-hidden="true" class="absolute inset-x-0 -top-40 -z-10 transform-gpu overflow-hidden blur-3xl sm:-top-80">
          <.blob style={@blob_top_style} class="relative left-[calc(50%-11rem)] aspect-1155/678 w-144.5 -translate-x-1/2 rotate-30 sm:left-[calc(50%-30rem)] sm:w-288.75" />
        </div>
        <div class="mx-auto max-w-7xl px-6 lg:px-8">
          <div class="mx-auto max-w-2xl py-32 sm:py-48 lg:py-56">
            <.pill_badge badge={@badge} />
            <div class="text-center">
              <h1 class="text-5xl font-semibold tracking-tight text-balance sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
              <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
              <.cta_buttons class="mt-10 flex items-center justify-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
            </div>
          </div>
        </div>
        <div aria-hidden="true" class="absolute inset-x-0 top-[calc(100%-13rem)] -z-10 transform-gpu overflow-hidden blur-3xl sm:top-[calc(100%-30rem)]">
          <.blob style={@blob_bottom_style} class="relative left-[calc(50%+3rem)] aspect-1155/678 w-144.5 -translate-x-1/2 sm:left-[calc(50%+36rem)] sm:w-288.75" />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 6 — Nav, blobs, centred text, framed screenshot below
  # ---------------------------------------------------------------------------
  def layout_6(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <.nav :if={@nav["show"]} nav={@nav} />
      <div class="relative isolate pt-14">
        <div aria-hidden="true" class="absolute inset-x-0 -top-40 -z-10 transform-gpu overflow-hidden blur-3xl sm:-top-80">
          <.blob style={@blob_top_style} class="relative left-[calc(50%-11rem)] aspect-1155/678 w-144.5 -translate-x-1/2 rotate-30 sm:left-[calc(50%-30rem)] sm:w-288.75" />
        </div>
        <div class="py-24 sm:py-32 lg:pb-40">
          <div class="mx-auto max-w-7xl px-6 lg:px-8">
            <div class="mx-auto max-w-2xl text-center">
              <h1 class="text-5xl font-semibold tracking-tight text-balance sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
              <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
              <.cta_buttons class="mt-10 flex items-center justify-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
            </div>
            <div class="mt-16 flow-root sm:mt-24">
              <div class="-m-2 rounded-xl bg-white/2.5 p-2 ring-1 ring-white/10 ring-inset lg:-m-4 lg:rounded-2xl lg:p-4">
                <img width="2432" height="1442" src={@media["screenshot_url"]} alt={@media["screenshot_alt"]} class="w-304 rounded-md bg-white/5 shadow-2xl ring-1 ring-white/10" />
              </div>
            </div>
          </div>
        </div>
        <div aria-hidden="true" class="absolute inset-x-0 top-[calc(100%-13rem)] -z-10 transform-gpu overflow-hidden blur-3xl sm:top-[calc(100%-30rem)]">
          <.blob style={@blob_bottom_style} class="relative left-[calc(50%+3rem)] aspect-1155/678 w-144.5 -translate-x-1/2 sm:left-[calc(50%+36rem)] sm:w-288.75" />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 7 — Nav, blobs, centred text, bare screenshot below
  # ---------------------------------------------------------------------------
  def layout_7(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <.nav :if={@nav["show"]} nav={@nav} />
      <div class="relative isolate pt-14">
        <div aria-hidden="true" class="absolute inset-x-0 -top-40 -z-10 transform-gpu overflow-hidden blur-3xl sm:-top-80">
          <.blob style={@blob_top_style} class="relative left-[calc(50%-11rem)] aspect-1155/678 w-144.5 -translate-x-1/2 rotate-30 sm:left-[calc(50%-30rem)] sm:w-288.75" />
        </div>
        <div class="py-24 sm:py-32 lg:pb-40">
          <div class="mx-auto max-w-7xl px-6 lg:px-8">
            <div class="mx-auto max-w-2xl text-center">
              <h1 class="text-5xl font-semibold tracking-tight text-balance sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
              <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
              <.cta_buttons class="mt-10 flex items-center justify-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
            </div>
            <img width="2432" height="1442" src={@media["screenshot_url"]} alt={@media["screenshot_alt"]} class="mt-16 rounded-md bg-white/5 shadow-2xl ring-1 ring-white/10 sm:mt-24" />
          </div>
        </div>
        <div aria-hidden="true" class="absolute inset-x-0 top-[calc(100%-13rem)] -z-10 transform-gpu overflow-hidden blur-3xl sm:top-[calc(100%-30rem)]">
          <.blob style={@blob_bottom_style} class="relative left-[calc(50%+3rem)] aspect-1155/678 w-144.5 -translate-x-1/2 sm:left-[calc(50%+36rem)] sm:w-288.75" />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 8 — Nav, grid SVG bg, left text, right phone SVG mockup, hiring badge
  # ---------------------------------------------------------------------------
  def layout_8(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <.nav :if={@nav["show"]} nav={@nav} />
      <div class="relative isolate pt-14">
        <svg aria-hidden="true" class="absolute inset-0 -z-10 size-full mask-[radial-gradient(100%_100%_at_top_right,white,transparent)] stroke-white/10">
          <defs>
            <pattern id="hero-grid-8" width="200" height="200" x="50%" y="-1" patternUnits="userSpaceOnUse">
              <path d="M100 200V.5M.5 .5H200" fill="none" />
            </pattern>
          </defs>
          <svg x="50%" y="-1" class="overflow-visible fill-gray-800/50">
            <path d="M-100.5 0h201v201h-201Z M699.5 0h201v201h-201Z M499.5 400h201v201h-201Z M-300.5 600h201v201h-201Z" stroke-width="0" />
          </svg>
          <rect width="100%" height="100%" fill="url(#hero-grid-8)" stroke-width="0" />
        </svg>
        <div class="mx-auto max-w-7xl px-6 py-24 sm:py-32 lg:flex lg:items-center lg:gap-x-10 lg:px-8 lg:py-40">
          <div class="mx-auto max-w-2xl lg:mx-0 lg:flex-auto">
            <.hiring_badge badge={@badge} />
            <h1 class="mt-10 text-5xl font-semibold tracking-tight text-pretty sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
            <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
            <.cta_buttons class="mt-10 flex items-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
          </div>
          <div class="mt-16 sm:mt-24 lg:mt-0 lg:shrink-0 lg:grow">
            <svg role="img" viewBox="0 0 366 729" class="mx-auto w-91.5 max-w-full drop-shadow-xl">
              <title>App screenshot</title>
              <defs>
                <clipPath id="hero-phone-clip">
                  <rect width="316" height="684" rx="36" />
                </clipPath>
              </defs>
              <path d="M363.315 64.213C363.315 22.99 341.312 1 300.092 1H66.751C25.53 1 3.528 22.99 3.528 64.213v44.68l-.857.143A2 2 0 0 0 1 111.009v24.611a2 2 0 0 0 1.671 1.973l.95.158a2.26 2.26 0 0 1-.093.236v26.173c.212.1.398.296.541.643l-1.398.233A2 2 0 0 0 1 167.009v47.611a2 2 0 0 0 1.671 1.973l1.368.228c-.139.319-.314.533-.511.653v16.637c.221.104.414.313.56.689l-1.417.236A2 2 0 0 0 1 237.009v47.611a2 2 0 0 0 1.671 1.973l1.347.225c-.135.294-.302.493-.49.607v377.681c0 41.213 22 63.208 63.223 63.208h95.074c.947-.504 2.717-.843 4.745-.843l.141.001h.194l.086-.001 33.704.005c1.849.043 3.442.37 4.323.838h95.074c41.222 0 63.223-21.999 63.223-63.212v-394.63c-.259-.275-.48-.796-.63-1.47l-.011-.133 1.655-.276A2 2 0 0 0 366 266.62v-77.611a2 2 0 0 0-1.671-1.973l-1.712-.285c.148-.839.396-1.491.698-1.811V64.213Z" fill="#4B5563" />
              <path d="M16 59c0-23.748 19.252-43 43-43h246c23.748 0 43 19.252 43 43v615c0 23.196-18.804 42-42 42H58c-23.196 0-42-18.804-42-42V59Z" fill="#343E4E" />
              <foreignObject width="316" height="684" clip-path="url(#hero-phone-clip)" transform="translate(24 24)">
                <img src={@media["mobile_screenshot_url"]} alt="" />
              </foreignObject>
            </svg>
          </div>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 9 — Split grid, left text + right full-bleed photo, no nav
  # ---------------------------------------------------------------------------
  def layout_9(assigns) do
    ~H"""
    <div class="relative bg-gray-900">
      <div class="mx-auto max-w-7xl lg:grid lg:grid-cols-12 lg:gap-x-8 lg:px-8">
        <div class="px-6 pt-10 pb-24 sm:pb-32 lg:col-span-7 lg:px-0 lg:pt-40 lg:pb-48 xl:col-span-6">
          <div class="mx-auto max-w-lg lg:mx-0">
            <img src={@nav["logo_url"]} alt={@nav["logo_alt"]} class="h-11" />
            <.pill_badge_left badge={@badge} />
            <h1 class="mt-24 text-5xl font-semibold tracking-tight text-pretty sm:mt-10 sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
            <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
            <.cta_buttons class="mt-10 flex items-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
          </div>
        </div>
        <div class="relative lg:col-span-5 lg:-mr-8 xl:absolute xl:inset-0 xl:left-1/2 xl:mr-0">
          <img src={@media["photo_9_url"]} alt="" class="aspect-3/2 w-full bg-gray-800 object-cover lg:absolute lg:inset-0 lg:aspect-auto lg:h-full" />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 10 — Nav, left text, right full-bleed photo, skewed polygon divider
  # ---------------------------------------------------------------------------
  def layout_10(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <header :if={@nav["show"]} class="absolute inset-x-0 top-0 z-50">
        <div class="mx-auto max-w-7xl">
          <div class="px-6 pt-6 lg:max-w-2xl lg:pr-0 lg:pl-8">
            <nav aria-label="Global" class="flex items-center justify-between lg:justify-start">
              <a href="#" class="-m-1.5 p-1.5">
                <span class="sr-only"><%= @nav["logo_alt"] %></span>
                <img src={@nav["logo_url"]} alt={@nav["logo_alt"]} class="h-8 w-auto" />
              </a>
              <div class="hidden lg:ml-12 lg:flex lg:gap-x-14">
                <a :for={link <- @nav["links"]} href={link["href"]} class="text-sm/6 font-semibold text-white"><%= link["label"] %></a>
                <a href={@nav["login"]["href"]} class="text-sm/6 font-semibold text-white"><%= @nav["login"]["label"] %></a>
              </div>
            </nav>
          </div>
        </div>
      </header>
      <div class="relative">
        <div class="mx-auto max-w-7xl">
          <div class="relative z-10 pt-14 lg:w-full lg:max-w-2xl">
            <svg viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true"
              class="absolute inset-y-0 right-8 hidden h-full w-80 translate-x-1/2 transform fill-gray-900 lg:block">
              <polygon points="0,0 90,0 50,100 0,100" />
            </svg>
            <div class="relative px-6 py-32 sm:py-40 lg:px-8 lg:py-56 lg:pr-0">
              <div class="mx-auto max-w-2xl lg:mx-0 lg:max-w-xl">
                <.pill_badge_left badge={@badge} />
                <h1 class="text-5xl font-semibold tracking-tight text-pretty sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
                <p class="mt-8 text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
                <.cta_buttons class="mt-10 flex items-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
              </div>
            </div>
          </div>
        </div>
        <div class="bg-gray-800 lg:absolute lg:inset-y-0 lg:right-0 lg:w-1/2">
          <img src={@media["photo_10_url"]} alt="" class="aspect-3/2 object-cover lg:aspect-auto lg:size-full" />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 11 — Nav, radial SVG bg, single blob, left text, right photo grid
  # ---------------------------------------------------------------------------
  def layout_11(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <.nav :if={@nav["show"]} nav={@nav} />
      <main>
        <div class="relative isolate">
          <svg aria-hidden="true" class="absolute inset-x-0 top-0 -z-10 h-256 w-full mask-[radial-gradient(32rem_32rem_at_center,white,transparent)] stroke-white/10">
            <defs>
              <pattern id="hero-grid-11" width="200" height="200" x="50%" y="-1" patternUnits="userSpaceOnUse">
                <path d="M.5 200V.5H200" fill="none" />
              </pattern>
            </defs>
            <svg x="50%" y="-1" class="overflow-visible fill-gray-800">
              <path d="M-200 0h201v201h-201Z M600 0h201v201h-201Z M-400 600h201v201h-201Z M200 800h201v201h-201Z" stroke-width="0" />
            </svg>
            <rect width="100%" height="100%" fill="url(#hero-grid-11)" stroke-width="0" />
          </svg>
          <div aria-hidden="true" class="absolute top-0 right-0 left-1/2 -z-10 -ml-24 transform-gpu overflow-hidden blur-3xl lg:ml-24 xl:ml-48">
            <.blob style={@blob_top_style} class="aspect-801/1036 w-200.25" />
          </div>
          <div class="overflow-hidden">
            <div class="mx-auto max-w-7xl px-6 pt-36 pb-32 sm:pt-60 lg:px-8 lg:pt-32">
              <div class="mx-auto max-w-2xl gap-x-14 lg:mx-0 lg:flex lg:max-w-none lg:items-center">
                <div class="relative w-full lg:max-w-xl lg:shrink-0 xl:max-w-2xl">
                  <h1 class="text-5xl font-semibold tracking-tight text-pretty sm:text-7xl" style="color: var(--hero-text-title);"><%= @title %></h1>
                  <p class="mt-8 text-lg font-medium text-pretty sm:max-w-md sm:text-xl/8 lg:max-w-none" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
                  <.cta_buttons class="mt-10 flex items-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
                </div>
                <div class="mt-14 flex justify-end gap-8 sm:-mt-44 sm:justify-start sm:pl-20 lg:mt-0 lg:pl-0">
                  <div class="ml-auto w-44 flex-none space-y-8 pt-32 sm:ml-0 sm:pt-80 lg:order-last lg:pt-36 xl:order-0 xl:pt-80">
                    <div class="relative">
                      <img src={Enum.at(@media["photo_grid"], 0)} alt="" class="aspect-2/3 w-full rounded-xl bg-gray-700/5 object-cover shadow-lg" />
                      <div class="pointer-events-none absolute inset-0 rounded-xl ring-1 ring-white/10 ring-inset"></div>
                    </div>
                  </div>
                  <div class="mr-auto w-44 flex-none space-y-8 sm:mr-0 sm:pt-52 lg:pt-36">
                    <div class="relative">
                      <img src={Enum.at(@media["photo_grid"], 1)} alt="" class="aspect-2/3 w-full rounded-xl bg-gray-700/5 object-cover shadow-lg" />
                      <div class="pointer-events-none absolute inset-0 rounded-xl ring-1 ring-white/10 ring-inset"></div>
                    </div>
                    <div class="relative">
                      <img src={Enum.at(@media["photo_grid"], 2)} alt="" class="aspect-2/3 w-full rounded-xl bg-gray-700/5 object-cover shadow-lg" />
                      <div class="pointer-events-none absolute inset-0 rounded-xl ring-1 ring-white/10 ring-inset"></div>
                    </div>
                  </div>
                  <div class="w-44 flex-none space-y-8 pt-32 sm:pt-0">
                    <div class="relative">
                      <img src={Enum.at(@media["photo_grid"], 3)} alt="" class="aspect-2/3 w-full rounded-xl bg-gray-700/5 object-cover shadow-lg" />
                      <div class="pointer-events-none absolute inset-0 rounded-xl ring-1 ring-white/10 ring-inset"></div>
                    </div>
                    <div class="relative">
                      <img src={Enum.at(@media["photo_grid"], 4)} alt="" class="aspect-2/3 w-full rounded-xl bg-gray-700/5 object-cover shadow-lg" />
                      <div class="pointer-events-none absolute inset-0 rounded-xl ring-1 ring-white/10 ring-inset"></div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 12 — Nav, indigo gradient overlay, skewed panel, left text + right photo grid
  # ---------------------------------------------------------------------------
  def layout_12(assigns) do
    ~H"""
    <div class="bg-gray-900">
      <.nav :if={@nav["show"]} nav={@nav} />
      <div class="relative isolate overflow-hidden bg-linear-to-b from-indigo-950/10 pt-14">
        <div aria-hidden="true" class="absolute inset-y-0 right-1/2 -z-10 -mr-96 w-[200%] origin-top-right skew-x-[-30deg] bg-gray-800/30 shadow-xl ring-1 shadow-indigo-400/10 ring-white/5 sm:-mr-80 lg:-mr-96"></div>
        <div class="mx-auto max-w-7xl px-6 py-32 sm:py-40 lg:px-8">
          <div class="mx-auto max-w-2xl lg:mx-0 lg:grid lg:max-w-none lg:grid-cols-2 lg:gap-x-16 lg:gap-y-8 xl:grid-cols-1 xl:grid-rows-1 xl:gap-x-8">
            <h1 class="max-w-2xl text-5xl font-semibold tracking-tight text-balance sm:text-7xl lg:col-span-2 xl:col-auto" style="color: var(--hero-text-title);"><%= @title %></h1>
            <div class="mt-6 max-w-xl lg:mt-0 xl:col-end-1 xl:row-start-1">
              <p class="text-lg font-medium text-pretty sm:text-xl/8" style="color: var(--hero-text-subtitle);"><%= @subtitle %></p>
              <.cta_buttons class="mt-10 flex items-center gap-x-6" primary={@primary_cta} secondary={@secondary_cta} />
            </div>
            <img src={@media["photo_12_url"]} alt="" class="mt-10 aspect-6/5 w-full max-w-lg rounded-2xl object-cover outline-1 -outline-offset-1 outline-white/10 sm:mt-16 lg:mt-0 lg:max-w-none xl:row-span-2 xl:row-end-2 xl:mt-36" />
          </div>
        </div>
        <div class="absolute inset-x-0 bottom-0 -z-10 h-24 bg-linear-to-t from-gray-900 sm:h-32"></div>
      </div>
    </div>
    """
  end
end
