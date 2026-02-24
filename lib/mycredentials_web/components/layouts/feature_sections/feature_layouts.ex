defmodule MycredentialsWeb.FeatureLayouts do
  @moduledoc """
  All 15 feature section layout templates.

  Do not call these directly — use `FeatureComponent`.

  CSS custom properties injected by the component:
    --feat-accent        icon/link/eyebrow colour
    --feat-accent-hover  link hover colour
  """

  use MycredentialsWeb, :html

  # ---------------------------------------------------------------------------
  # Icon SVG paths — filled 20px (used in inline-style layouts)
  # ---------------------------------------------------------------------------

  defp icon_path("cloud_upload") do
    ~s(<path d="M5.5 17a4.5 4.5 0 0 1-1.44-8.765 4.5 4.5 0 0 1 8.302-3.046 3.5 3.5 0 0 1 4.504 4.272A4 4 0 0 1 15 17H5.5Zm3.75-2.75a.75.75 0 0 0 1.5 0V9.66l1.95 2.1a.75.75 0 1 0 1.1-1.02l-3.25-3.5a.75.75 0 0 0-1.1 0l-3.25 3.5a.75.75 0 1 0 1.1 1.02l1.95-2.1v4.59Z" clip-rule="evenodd" fill-rule="evenodd" />)
  end

  defp icon_path("cube") do
    ~s(<path d="M10.362 1.093a.75.75 0 0 0-.724 0L2.523 5.018 10 9.143l7.477-4.125-7.115-3.925ZM18 6.443l-7.25 4v8.25l6.862-3.786A.75.75 0 0 0 18 14.25V6.443ZM9.25 18.693v-8.25l-7.25-4v7.807a.75.75 0 0 0 .388.657l6.862 3.786Z" clip-rule="evenodd" fill-rule="evenodd" />)
  end



  defp icon_path("code_bracket") do
    ~s(<path fill-rule="evenodd" d="M6.28 5.22a.75.75 0 0 1 0 1.06L2.56 10l3.72 3.72a.75.75 0 0 1-1.06 1.06L.97 10.53a.75.75 0 0 1 0-1.06l4.25-4.25a.75.75 0 0 1 1.06 0Zm7.44 0a.75.75 0 0 1 1.06 0l4.25 4.25a.75.75 0 0 1 0 1.06l-4.25 4.25a.75.75 0 0 1-1.06-1.06L17.44 10l-3.72-3.72a.75.75 0 0 1 0-1.06ZM11.377 2.011a.75.75 0 0 1 .612.867l-2.5 14.5a.75.75 0 0 1-1.478-.255l2.5-14.5a.75.75 0 0 1 .866-.612Z" clip-rule="evenodd" />)
  end

  defp icon_path("padlock") do
    ~s(<path d="M10 1a4.5 4.5 0 0 0-4.5 4.5V9H5a2 2 0 0 0-2 2v6a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-6a2 2 0 0 0-2-2h-.5V5.5A4.5 4.5 0 0 0 10 1Zm3 8V5.5a3 3 0 1 0-6 0V9h6Z" clip-rule="evenodd" fill-rule="evenodd" />)
  end

  defp icon_path("server") do
    ~s(<path d="M4.632 3.533A2 2 0 0 1 6.577 2h6.846a2 2 0 0 1 1.945 1.533l1.976 8.234A3.489 3.489 0 0 0 16 11.5H4c-.476 0-.93.095-1.344.267l1.976-8.234Z" /><path d="M4 13a2 2 0 1 0 0 4h12a2 2 0 1 0 0-4H4Zm11.24 2a.75.75 0 0 1 .75-.75H16a.75.75 0 0 1 .75.75v.01a.75.75 0 0 1-.75.75h-.01a.75.75 0 0 1-.75-.75V15Zm-2.25-.75a.75.75 0 0 0-.75.75v.01c0 .414.336.75.75.75H13a.75.75 0 0 0 .75-.75V15a.75.75 0 0 0-.75-.75h-.01Z" clip-rule="evenodd" fill-rule="evenodd" />)
  end

  defp icon_path("server_stack") do
    ~s(<path d="M4.464 3.162A2 2 0 0 1 6.28 2h7.44a2 2 0 0 1 1.816 1.162l1.154 2.5c.067.145.115.291.145.438A3.508 3.508 0 0 0 16 6H4c-.288 0-.568.035-.835.1.03-.147.078-.293.145-.438l1.154-2.5Z" />
  <path fill-rule="evenodd" d="M2 9.5a2 2 0 0 1 2-2h12a2 2 0 1 1 0 4H4a2 2 0 0 1-2-2Zm13.24 0a.75.75 0 0 1 .75-.75H16a.75.75 0 0 1 .75.75v.01a.75.75 0 0 1-.75.75h-.01a.75.75 0 0 1-.75-.75V9.5Zm-2.25-.75a.75.75 0 0 0-.75.75v.01c0 .414.336.75.75.75H13a.75.75 0 0 0 .75-.75V9.5a.75.75 0 0 0-.75-.75h-.01ZM2 15a2 2 0 0 1 2-2h12a2 2 0 1 1 0 4H4a2 2 0 0 1-2-2Zm13.24 0a.75.75 0 0 1 .75-.75H16a.75.75 0 0 1 .75.75v.01a.75.75 0 0 1-.75.75h-.01a.75.75 0 0 1-.75-.75V15Zm-2.25-.75a.75.75 0 0 0-.75.75v.01c0 .414.336.75.75.75H13a.75.75 0 0 0 .75-.75V15a.75.75 0 0 0-.75-.75h-.01Z" clip-rule="evenodd" />)
  end

  defp icon_path("wrench_screwdriver") do
    ~s(<path fill-rule="evenodd" d="M14.5 10a4.5 4.5 0 0 0 4.284-5.882c-.105-.324-.51-.391-.752-.15L15.34 6.66a.454.454 0 0 1-.493.11 3.01 3.01 0 0 1-1.618-1.616.455.455 0 0 1 .11-.494l2.694-2.692c.24-.241.174-.647-.15-.752a4.5 4.5 0 0 0-5.873 4.575c.055.873-.128 1.808-.8 2.368l-7.23 6.024a2.724 2.724 0 1 0 3.837 3.837l6.024-7.23c.56-.672 1.495-.855 2.368-.8.096.007.193.01.291.01ZM5 16a1 1 0 1 1-2 0 1 1 0 0 1 2 0Z" clip-rule="evenodd" />
  <path d="M14.5 11.5c.173 0 .345-.007.514-.022l3.754 3.754a2.5 2.5 0 0 1-3.536 3.536l-4.41-4.41 2.172-2.607c.052-.063.147-.138.342-.196.202-.06.469-.087.777-.067.128.008.257.012.387.012ZM6 4.586l2.33 2.33a.452.452 0 0 1-.08.09L6.8 8.214 4.586 6H3.309a.5.5 0 0 1-.447-.276l-1.7-3.402a.5.5 0 0 1 .093-.577l.49-.49a.5.5 0 0 1 .577-.094l3.402 1.7A.5.5 0 0 1 6 3.31v1.277Z" />)
  end

  defp icon_path("arrows_rotate") do
    ~s(<path d="M15.312 11.424a5.5 5.5 0 0 1-9.201 2.466l-.312-.311h2.433a.75.75 0 0 0 0-1.5H3.989a.75.75 0 0 0-.75.75v4.242a.75.75 0 0 0 1.5 0v-2.43l.31.31a7 7 0 0 0 11.712-3.138.75.75 0 0 0-1.449-.39Zm1.23-3.723a.75.75 0 0 0 .219-.53V2.929a.75.75 0 0 0-1.5 0V5.36l-.31-.31A7 7 0 0 0 3.239 8.188a.75.75 0 1 0 1.448.389A5.5 5.5 0 0 1 13.89 6.11l.311.31h-2.432a.75.75 0 0 0 0 1.5h4.243a.75.75 0 0 0 .53-.219Z" clip-rule="evenodd" fill-rule="evenodd" />)
  end

  defp icon_path("fingerprint") do
    ~s(<path d="M10 2.5c-1.31 0-2.526.386-3.546 1.051a.75.75 0 0 1-.82-1.256A8 8 0 0 1 18 9a22.47 22.47 0 0 1-1.228 7.351.75.75 0 1 1-1.417-.49A20.97 20.97 0 0 0 16.5 9 6.5 6.5 0 0 0 10 2.5ZM4.333 4.416a.75.75 0 0 1 .218 1.038A6.466 6.466 0 0 0 3.5 9a7.966 7.966 0 0 1-1.293 4.362.75.75 0 0 1-1.257-.819A6.466 6.466 0 0 0 2 9c0-1.61.476-3.11 1.295-4.365a.75.75 0 0 1 1.038-.219ZM10 6.12a3 3 0 0 0-3.001 3.041 11.455 11.455 0 0 1-2.697 7.24.75.75 0 0 1-1.148-.965A9.957 9.957 0 0 0 5.5 9c0-.028.002-.055.004-.082a4.5 4.5 0 0 1 8.996.084V9.15l-.005.297a.75.75 0 1 1-1.5-.034c.003-.11.004-.219.005-.328a3 3 0 0 0-3-2.965Zm0 2.13a.75.75 0 0 1 .75.75c0 3.51-1.187 6.745-3.181 9.323a.75.75 0 1 1-1.186-.918A13.687 13.687 0 0 0 9.25 9a.75.75 0 0 1 .75-.75Zm3.529 3.698a.75.75 0 0 1 .584.885 18.883 18.883 0 0 1-2.257 5.84.75.75 0 1 1-1.29-.764 17.386 17.386 0 0 0 2.078-5.377.75.75 0 0 1 .885-.584Z" clip-rule="evenodd" fill-rule="evenodd" />)
  end

  defp icon_path("cog") do
    ~s(<path d="M7.84 1.804A1 1 0 0 1 8.82 1h2.36a1 1 0 0 1 .98.804l.331 1.652a6.993 6.993 0 0 1 1.929 1.115l1.598-.54a1 1 0 0 1 1.186.447l1.18 2.044a1 1 0 0 1-.205 1.251l-1.267 1.113a7.047 7.047 0 0 1 0 2.228l1.267 1.113a1 1 0 0 1 .206 1.25l-1.18 2.045a1 1 0 0 1-1.187.447l-1.598-.54a6.993 6.993 0 0 1-1.929 1.115l-.33 1.652a1 1 0 0 1-.98.804H8.82a1 1 0 0 1-.98-.804l-.331-1.652a6.993 6.993 0 0 1-1.929-1.115l-1.598.54a1 1 0 0 1-1.186-.447l-1.18-2.044a1 1 0 0 1 .205-1.251l1.267-1.114a7.05 7.05 0 0 1 0-2.227L1.821 7.773a1 1 0 0 1-.206-1.25l1.18-2.045a1 1 0 0 1 1.187-.447l1.598.54A6.992 6.992 0 0 1 7.51 3.456l.33-1.652ZM10 13a3 3 0 1 0 0-6 3 3 0 0 0 0 6Z" clip-rule="evenodd" fill-rule="evenodd" />)
  end

  defp icon_path("check") do
    ~s(<path d="M16.704 4.153a.75.75 0 0 1 .143 1.052l-8 10.5a.75.75 0 0 1-1.127.075l-4.5-4.5a.75.75 0 0 1 1.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 0 1 1.05-.143Z" clip-rule="evenodd" fill-rule="evenodd" />)
  end

  defp icon_path(_), do: icon_path("cloud_upload")

  # ---------------------------------------------------------------------------
  # Outline 24px SVG paths (used in tile layouts 7, 11, 15)
  # ---------------------------------------------------------------------------

  defp icon_path_24("inbox") do
    ~s(<path d="M2.25 13.5h3.86a2.25 2.25 0 0 1 2.012 1.244l.256.512a2.25 2.25 0 0 0 2.013 1.244h3.218a2.25 2.25 0 0 0 2.013-1.244l.256-.512a2.25 2.25 0 0 1 2.013-1.244h3.859m-19.5.338V18a2.25 2.25 0 0 0 2.25 2.25h15A2.25 2.25 0 0 0 21.75 18v-4.162c0-.224-.034-.447-.1-.661L19.24 5.338a2.25 2.25 0 0 0-2.15-1.588H6.911a2.25 2.25 0 0 0-2.15 1.588L2.35 13.177a2.25 2.25 0 0 0-.1.661Z" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("users") do
    ~s(<path d="M15 19.128a9.38 9.38 0 0 0 2.625.372 9.337 9.337 0 0 0 4.121-.952 4.125 4.125 0 0 0-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 0 1 8.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0 1 11.964-3.07M12 6.375a3.375 3.375 0 1 1-6.75 0 3.375 3.375 0 0 1 6.75 0Zm8.25 2.25a2.625 2.625 0 1 1-5.25 0 2.625 2.625 0 0 1 5.25 0Z" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("trash") do
    ~s(<path d="m14.74 9-.346 9m-4.788 0L9.26 9m9.968-3.21c.342.052.682.107 1.022.166m-1.022-.165L18.16 19.673a2.25 2.25 0 0 1-2.244 2.077H8.084a2.25 2.25 0 0 1-2.244-2.077L4.772 5.79m14.456 0a48.108 48.108 0 0 0-3.478-.397m-12 .562c.34-.059.68-.114 1.022-.165m0 0a48.11 48.11 0 0 1 3.478-.397m7.5 0v-.916c0-1.18-.91-2.164-2.09-2.201a51.964 51.964 0 0 0-3.32 0c-1.18.037-2.09 1.022-2.09 2.201v.916m7.5 0a48.667 48.667 0 0 0-7.5 0" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("pencil") do
    ~s(<path d="m16.862 4.487 1.687-1.688a1.875 1.875 0 1 1 2.652 2.652L10.582 16.07a4.5 4.5 0 0 1-1.897 1.13L6 18l.8-2.685a4.5 4.5 0 0 1 1.13-1.897l8.932-8.931Zm0 0L19.5 7.125M18 14v4.75A2.25 2.25 0 0 1 15.75 21H5.25A2.25 2.25 0 0 1 3 18.75V8.25A2.25 2.25 0 0 1 5.25 6H10" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("chat") do
    ~s(<path d="M8.625 12a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Zm0 0H8.25m4.125 0a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Zm0 0H12m4.125 0a.375.375 0 1 1-.75 0 .375.375 0 0 1 .75 0Zm0 0h-.375M21 12c0 4.556-4.03 8.25-9 8.25a9.764 9.764 0 0 1-2.555-.337A5.972 5.972 0 0 1 5.41 20.97a5.969 5.969 0 0 1-.474-.065 4.48 4.48 0 0 0 .978-2.025c.09-.457-.133-.901-.467-1.226C3.93 16.178 3 14.189 3 12c0-4.556 4.03-8.25 9-8.25s9 3.694 9 8.25Z" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("heart") do
    ~s(<path d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("upload") do
    ~s(<path d="M12 16.5V9.75m0 0 3 3m-3-3-3 3M6.75 19.5a4.5 4.5 0 0 1-1.41-8.775 5.25 5.25 0 0 1 10.233-2.33 3 3 0 0 1 3.758 3.848A3.752 3.752 0 0 1 18 19.5H6.75Z" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("lock") do
    ~s(<path d="M16.5 10.5V6.75a4.5 4.5 0 1 0-9 0v3.75m-.75 11.25h10.5a2.25 2.25 0 0 0 2.25-2.25v-6.75a2.25 2.25 0 0 0-2.25-2.25H6.75a2.25 2.25 0 0 0-2.25 2.25v6.75a2.25 2.25 0 0 0 2.25 2.25Z" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("arrows_rotate_24") do
    ~s(<path d="M16.023 9.348h4.992v-.001M2.985 19.644v-4.992m0 0h4.992m-4.993 0 3.181 3.183a8.25 8.25 0 0 0 13.803-3.7M4.031 9.865a8.25 8.25 0 0 1 13.803-3.7l3.181 3.182m0-4.991v4.99" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24("security") do
    ~s(<path d="M7.864 4.243A7.5 7.5 0 0 1 19.5 10.5c0 2.92-.556 5.709-1.568 8.268M5.742 6.364A7.465 7.465 0 0 0 4.5 10.5a7.464 7.464 0 0 1-1.15 3.993m1.989 3.559A11.209 11.209 0 0 0 8.25 10.5a3.75 3.75 0 1 1 7.5 0c0 .527-.021 1.049-.064 1.565M12 10.5a14.94 14.94 0 0 1-3.6 9.75m6.633-4.596a18.666 18.666 0 0 1-2.485 5.33" stroke-linecap="round" stroke-linejoin="round" />)
  end

  defp icon_path_24(k), do: icon_path_24("inbox")

  # ---------------------------------------------------------------------------
  # Shared icon partials
  # ---------------------------------------------------------------------------

  # Inline 20px filled icon — absolute positioned, pl-9 on parent container
  defp inline_icon(assigns) do
    path = icon_path(assigns.icon || "cloud_upload")
    assigns = assign(assigns, :path_html, path)
    ~H"""
    <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
      class="absolute top-1 left-1 size-5"
      style="color: var(--feat-accent);">
      <%= raw(@path_html) %>
    </svg>
    """
  end

  # Inline 20px filled icon — flex row (NOT absolute), layout 5
  defp inline_icon_flex(assigns) do
    path = icon_path(assigns.icon || "cloud_upload")
    assigns = assign(assigns, :path_html, path)
    ~H"""
    <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
      class="size-5 flex-none"
      style="color: var(--feat-accent);">
      <%= raw(@path_html) %>
    </svg>
    """
  end

  # Tile icon — 24px outline inside size-10 rounded-lg indigo tile
  defp tile_icon(assigns) do
    path = icon_path_24(assigns.icon || "inbox")
    assigns = assign(assigns, :path_html, path)
    ~H"""
    <div class="flex size-10 items-center justify-center rounded-lg bg-indigo-500"
         style="background-color: var(--feat-accent);">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"
        aria-hidden="true" class="size-6 text-white">
        <%= raw(@path_html) %>
      </svg>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Shared feature item partials
  # ---------------------------------------------------------------------------

  # Inline dt/dd item — icon absolute, pl-9, dt and dd both inline (layouts 1,2,3,6,8,9,12)
  defp inline_item(assigns) do
    ~H"""
    <div class="relative pl-9">
      <dt class="inline font-semibold text-white">
        <.inline_icon icon={@feature["icon"]} />
        <%= @feature["title"] %>
      </dt>
      <dd class="inline"> <%= @feature["body"] %></dd>
    </div>
    """
  end

  # Card item with flex icon in row — layout 5
  defp card_item_flex(assigns) do
    ~H"""
    <div class="flex flex-col">
      <dt class="flex items-center gap-x-3 text-base/7 font-semibold text-white">
        <.inline_icon_flex icon={@feature["icon"]} />
        <%= @feature["title"] %>
      </dt>
      <dd class="mt-4 flex flex-auto flex-col text-base/7 text-gray-400">
        <p class="flex-auto"><%= @feature["body"] %></p>
        <p :if={@feature["link"]} class="mt-6">
          <a href={@feature["link"]["href"]}
            class="text-sm/6 font-semibold hover:opacity-80"
            style="color: var(--feat-accent);">
            <%= @feature["link"]["label"] %> <span aria-hidden="true">→</span>
          </a>
        </p>
      </dd>
    </div>
    """
  end

  # Card item with tile icon above (mb-6) — layouts 7, 11
  defp card_item_tile(assigns) do
    ~H"""
    <div class="flex flex-col">
      <dt class="text-base/7 font-semibold text-white">
        <div class="mb-6">
          <.tile_icon icon={@feature["icon"]} />
        </div>
        <%= @feature["title"] %>
      </dt>
      <dd class={["flex flex-auto flex-col text-base/7 text-gray-400", if(@feature["link"], do: "mt-1", else: "mt-1")]}>
        <p class="flex-auto"><%= @feature["body"] %></p>
        <p :if={@feature["link"]} class="mt-6">
          <a href={@feature["link"]["href"]}
            class="text-sm/6 font-semibold hover:opacity-80"
            style="color: var(--feat-accent);">
            <%= @feature["link"]["label"] %> <span aria-hidden="true">→</span>
          </a>
        </p>
      </dd>
    </div>
    """
  end

  # Tile item with ABSOLUTE positioned tile (pl-16) — layout 15
  defp tile_item_abs(assigns) do
    ~H"""
    <div class="relative pl-16">
      <dt class="text-base/7 font-semibold text-white">
        <div class="absolute top-0 left-0">
          <.tile_icon icon={@feature["icon"]} />
        </div>
        <%= @feature["title"] %>
      </dt>
      <dd class="mt-2 text-base/7 text-gray-400"><%= @feature["body"] %></dd>
    </div>
    """
  end

  # Checklist item — checkmark icon, pl-9, dt and dd block (layout 13)
  defp checklist_item(assigns) do
    ~H"""
    <div class="relative pl-9">
      <dt class="font-semibold text-white">
        <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
          class="absolute top-1 left-0 size-5"
          style="color: var(--feat-accent);">
          <path d="M16.704 4.153a.75.75 0 0 1 .143 1.052l-8 10.5a.75.75 0 0 1-1.127.075l-4.5-4.5a.75.75 0 0 1 1.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 0 1 1.05-.143Z" clip-rule="evenodd" fill-rule="evenodd" />
        </svg>
        <%= @feature["title"] %>
      </dt>
      <dd class="mt-2"><%= @feature["body"] %></dd>
    </div>
    """
  end

  # Plain item — no icon (layout 14)
  defp plain_item(assigns) do
    ~H"""
    <div>
      <dt class="font-semibold text-white"><%= @feature["title"] %></dt>
      <dd class="mt-1 text-gray-400"><%= @feature["body"] %></dd>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Shared section heading
  # ---------------------------------------------------------------------------

  defp feat_heading(%{align: "center"} = assigns) do
    ~H"""
    <div class="mx-auto max-w-2xl text-center">
      <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
      <p class={["mt-2 font-semibold tracking-tight text-pretty text-white", if(@eyebrow, do: "", else: ""), @title_class]}>
        <%= @title %>
      </p>
      <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
    </div>
    """
  end

  defp feat_heading(%{align: "center_lg"} = assigns) do
    ~H"""
    <div class="mx-auto max-w-2xl lg:text-center">
      <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
      <p class={["mt-2 font-semibold tracking-tight text-pretty text-white lg:text-balance", @title_class]}>
        <%= @title %>
      </p>
      <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
    </div>
    """
  end

  defp feat_heading(assigns) do
    ~H"""
    <div class={@wrapper_class || "mx-auto max-w-2xl lg:mx-0"}>
      <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
      <p class={["font-semibold tracking-tight text-pretty text-white", if(@eyebrow, do: "mt-2", else: ""), @title_class]}>
        <%= @title %>
      </p>
      <p :if={@lead} class={@lead_class || "mt-6 text-lg/8 text-gray-300"}><%= @lead %></p>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Shared screenshot partials
  # ---------------------------------------------------------------------------

  # Plain screenshot — right column (layouts 1, 6, 10)
  defp plain_screenshot(assigns) do
    ~H"""
    <img
      width="2432" height="1442"
      src={@url} alt={@alt || ""}
      class={"w-3xl max-w-none rounded-xl shadow-xl ring-1 ring-white/10 sm:w-228 md:-ml-4 lg:-ml-0"} />
    """
  end

  # Fading screenshot — centred, mb-[-12%] with gradient overlay (layouts 2, 3)
  defp fading_screenshot(assigns) do
    ~H"""
    <div class="relative overflow-hidden pt-16">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <img
          width="2432" height="1442"
          src={@url} alt={@alt || ""}
          class="mb-[-12%] rounded-xl shadow-2xl ring-1 ring-white/10" />
        <div aria-hidden="true" class="relative">
          <div class="absolute -inset-x-20 bottom-0 bg-linear-to-t from-gray-900 pt-[7%]"></div>
        </div>
      </div>
    </div>
    """
  end

  # Indigo card panel with screenshot inside (layout 9)
  defp indigo_panel_screenshot(assigns) do
    ~H"""
    <div class="sm:px-6 lg:px-0">
      <div class="relative isolate overflow-hidden bg-indigo-500 px-6 pt-8 sm:mx-auto sm:max-w-2xl sm:rounded-3xl sm:pt-16 sm:pr-0 sm:pl-16 lg:mx-0 lg:max-w-none">
        <div aria-hidden="true" class="absolute -inset-y-px -left-3 -z-10 w-full origin-bottom-left skew-x-[-30deg] bg-indigo-100 opacity-20 ring-1 ring-white ring-inset"></div>
        <div class="mx-auto max-w-2xl sm:mx-0 sm:max-w-none">
          <img
            width="2432" height="1442"
            src={@url} alt={@alt || ""}
            class="-mb-12 w-228 max-w-none rounded-tl-xl bg-gray-950 ring-1 ring-white/10" />
        </div>
        <div aria-hidden="true" class="pointer-events-none absolute inset-0 ring-1 ring-white/10 ring-inset sm:rounded-3xl"></div>
      </div>
    </div>
    """
  end

  # Indigo card panel with code editor mock inside (layout 12)
  defp indigo_panel_code(assigns) do
    tabs = assigns.code_tabs || [%{"filename" => "App.jsx", "active" => true}]
    assigns = assign(assigns, :tabs, tabs)
    ~H"""
    <div class="sm:px-6 lg:px-0">
      <div class="relative isolate overflow-hidden bg-indigo-500 px-6 pt-8 sm:mx-auto sm:max-w-2xl sm:rounded-3xl sm:pt-16 sm:pr-0 sm:pl-16 lg:mx-0 lg:max-w-none">
        <div aria-hidden="true" class="absolute -inset-y-px -left-3 -z-10 w-full origin-bottom-left skew-x-[-30deg] bg-indigo-100 opacity-20 ring-1 ring-white ring-inset"></div>
        <div class="mx-auto max-w-2xl sm:mx-0 sm:max-w-none">
          <div class="w-screen overflow-hidden rounded-tl-xl bg-gray-900 ring-1 ring-white/10">
            <%!-- Tab bar --%>
            <div class="flex bg-gray-800/40 ring-1 ring-white/5">
              <div class="-mb-px flex text-sm/6 font-medium text-gray-400">
                <div :for={tab <- @tabs}
                  class={[
                    "border-r px-4 py-2",
                    if(tab["active"],
                      do: "border-r-white/10 border-b border-b-white/20 bg-white/5 text-white",
                      else: "border-gray-600/10")
                  ]}>
                  <%= tab["filename"] %>
                </div>
              </div>
            </div>
            <%!-- Code content area (empty slot for user content) --%>
            <div class="px-6 pt-6 pb-14">
              <%= render_slot(@inner_block) %>
            </div>
          </div>
        </div>
        <div aria-hidden="true" class="pointer-events-none absolute inset-0 ring-1 ring-white/10 ring-inset sm:rounded-3xl"></div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 1 — Text+inline list left, screenshot right
  # ---------------------------------------------------------------------------
  def layout_1(assigns) do
    ~H"""
    <div class="overflow-hidden bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto grid max-w-2xl grid-cols-1 gap-x-8 gap-y-16 sm:gap-y-20 lg:mx-0 lg:max-w-none lg:grid-cols-2">
          <div class="lg:pt-4 lg:pr-8">
            <div class="lg:max-w-lg">
              <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
              <p class="mt-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl"><%= @title %></p>
              <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
              <dl class="mt-10 max-w-xl space-y-8 text-base/7 text-gray-400 lg:max-w-none">
                <.inline_item :for={feat <- @features} feature={feat} />
              </dl>
            </div>
          </div>
          <.plain_screenshot url={@screenshot_url} alt={@screenshot_alt} />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layouts 2 & 3 — Centred heading + fading screenshot + 3-col inline grid
  # (Structurally identical; both share this template)
  # ---------------------------------------------------------------------------
  def layout_2(assigns), do: layout_2_3(assigns)
  def layout_3(assigns), do: layout_2_3(assigns)

  defp layout_2_3(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto max-w-2xl sm:text-center">
          <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
          <p class="mt-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl sm:text-balance"><%= @title %></p>
          <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
        </div>
      </div>
      <.fading_screenshot url={@screenshot_url} alt={@screenshot_alt} />
      <div class="mx-auto mt-16 max-w-7xl px-6 sm:mt-20 md:mt-24 lg:px-8">
        <dl class="mx-auto grid max-w-2xl grid-cols-1 gap-x-6 gap-y-10 text-base/7 text-gray-400 sm:grid-cols-2 lg:mx-0 lg:max-w-none lg:grid-cols-3 lg:gap-x-8 lg:gap-y-16">
          <.inline_item :for={feat <- @features} feature={feat} />
        </dl>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 4 — Large title + framed screenshot, no feature list
  # ---------------------------------------------------------------------------
  def layout_4(assigns) do
    ~H"""
    <div class="overflow-hidden bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <p class="max-w-2xl text-5xl font-semibold tracking-tight text-pretty text-white sm:text-6xl sm:text-balance">
          <%= @title %>
        </p>
        <div class="relative mt-16 aspect-2432/1442 h-144 sm:h-auto sm:w-[calc(var(--container-7xl)-calc(var(--spacing)*16))]">
          <div class="absolute -inset-2 rounded-[calc(var(--radius-xl)+calc(var(--spacing)*2))] bg-white/2.5 shadow-xs ring-1 ring-white/10"></div>
          <img
            src={@screenshot_url} alt={@screenshot_alt || ""}
            class="h-full rounded-xl shadow-2xl ring-1 ring-white/10" />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 5 — Centred heading + 3-col card grid with flex icons + "Learn more"
  # ---------------------------------------------------------------------------
  def layout_5(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <.feat_heading
          align="center_lg"
          eyebrow={@eyebrow}
          title={@title}
          title_class="text-4xl sm:text-5xl"
          lead={@lead}
          wrapper_class={nil}
          lead_class={nil} />
        <div class="mx-auto mt-16 max-w-2xl sm:mt-20 lg:mt-24 lg:max-w-none">
          <dl class="grid max-w-xl grid-cols-1 gap-x-8 gap-y-16 lg:max-w-none lg:grid-cols-3">
            <.card_item_flex :for={feat <- @features} feature={feat} />
          </dl>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 6 — Screenshot LEFT (order-first), inline list RIGHT (mirror of 1)
  # ---------------------------------------------------------------------------
  def layout_6(assigns) do
    ~H"""
    <div class="overflow-hidden bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto grid max-w-2xl grid-cols-1 gap-x-8 gap-y-16 sm:gap-y-20 lg:mx-0 lg:max-w-none lg:grid-cols-2">
          <div class="lg:ml-auto lg:pt-4 lg:pl-4">
            <div class="lg:max-w-lg">
              <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
              <p class="mt-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl"><%= @title %></p>
              <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
              <dl class="mt-10 max-w-xl space-y-8 text-base/7 text-gray-400 lg:max-w-none">
                <.inline_item :for={feat <- @features} feature={feat} />
              </dl>
            </div>
          </div>
          <div class="flex items-start justify-end lg:order-first">
            <.plain_screenshot
              url={@screenshot_url}
              alt={@screenshot_alt}
              class="w-3xl max-w-none rounded-xl shadow-xl ring-1 ring-white/10 sm:w-228" />
          </div>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 7 — Left heading + 3-col tile cards (24px outline) + "Learn more"
  # ---------------------------------------------------------------------------
  def layout_7(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto max-w-2xl lg:mx-0">
          <p class="text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl"><%= @title %></p>
          <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
        </div>
        <div class="mx-auto mt-16 max-w-2xl sm:mt-20 lg:mt-24 lg:max-w-none">
          <dl class="grid max-w-xl grid-cols-1 gap-x-8 gap-y-16 lg:max-w-none lg:grid-cols-3">
            <.card_item_tile :for={feat <- @features} feature={feat} />
          </dl>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 8 — Dark card: title + screenshot spanning rows + inline list below
  # ---------------------------------------------------------------------------
  def layout_8(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24">
      <div class="mx-auto max-w-7xl sm:px-6 lg:px-8">
        <div class="relative isolate overflow-hidden bg-gray-800/50 px-6 py-20 after:pointer-events-none after:absolute after:inset-0 after:inset-ring after:inset-ring-white/10 sm:rounded-3xl sm:px-10 sm:py-24 after:sm:rounded-3xl lg:py-24 xl:px-24">
          <div class="mx-auto grid max-w-2xl grid-cols-1 gap-x-8 gap-y-16 sm:gap-y-20 lg:mx-0 lg:max-w-none lg:grid-cols-2 lg:items-center lg:gap-y-0">

            <%!-- Title block (row 2) --%>
            <div class="lg:row-start-2 lg:max-w-md">
              <h2 class="text-3xl font-semibold tracking-tight text-balance text-white sm:text-4xl">
                <%= @title %>
              </h2>
              <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
            </div>

            <%!-- Screenshot spanning all rows --%>
            <img
              width="2432" height="1442"
              src={@screenshot_url} alt={@screenshot_alt || ""}
              class="relative -z-20 max-w-xl min-w-full rounded-xl shadow-xl ring-1 ring-white/10 lg:row-span-4 lg:w-5xl lg:max-w-none" />

            <%!-- Feature dl (row 3) --%>
            <div class="max-w-xl lg:row-start-3 lg:mt-10 lg:max-w-md lg:border-t lg:border-white/10 lg:pt-10">
              <dl class="max-w-xl space-y-8 text-base/7 text-gray-300 lg:max-w-none">
                <div :for={feat <- @features} class="relative">
                  <dt class="ml-9 inline-block font-semibold text-white">
                    <svg viewBox="0 0 20 20" fill="currentColor" aria-hidden="true"
                      class="absolute top-1 left-1 size-5" style="color: var(--feat-accent);">
                      <%= raw(icon_path(feat["icon"] || "cloud_upload")) %>
                    </svg>
                    <%= feat["title"] %>
                  </dt>
                  <dd class="inline"> <%= feat["body"] %></dd>
                </div>
              </dl>
            </div>

          </div>

          <%!-- Pink/purple blur blob --%>
          <div aria-hidden="true" class="pointer-events-none absolute top-1/2 left-12 -z-10 -translate-y-1/2 transform-gpu blur-3xl lg:top-auto lg:-bottom-48 lg:translate-y-0">
            <div style="clip-path: polygon(74.1% 44.1%, 100% 61.6%, 97.5% 26.9%, 85.5% 0.1%, 80.7% 2%, 72.5% 32.5%, 60.2% 62.4%, 52.4% 68.1%, 47.5% 58.3%, 45.2% 34.5%, 27.5% 76.7%, 0.1% 64.9%, 17.9% 100%, 27.6% 76.8%, 76.1% 97.7%, 74.1% 44.1%)"
              class="aspect-1155/678 w-288.75 bg-linear-to-tr from-[#ff80b5] to-[#9089fc] opacity-20"></div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 9 — Text left + indigo card panel with screenshot right
  # ---------------------------------------------------------------------------
  def layout_9(assigns) do
    ~H"""
    <div class="overflow-hidden bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl md:px-6 lg:px-8">
        <div class="grid grid-cols-1 gap-x-8 gap-y-16 sm:gap-y-20 lg:grid-cols-2 lg:items-start">
          <div class="px-6 lg:px-0 lg:pt-4 lg:pr-4">
            <div class="mx-auto max-w-2xl lg:mx-0 lg:max-w-lg">
              <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
              <p class="mt-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl"><%= @title %></p>
              <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
              <dl class="mt-10 max-w-xl space-y-8 text-base/7 text-gray-400 lg:max-w-none">
                <.inline_item :for={feat <- @features} feature={feat} />
              </dl>
            </div>
          </div>
          <.indigo_panel_screenshot url={@screenshot_url} alt={@screenshot_alt} />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 10 — Text + CTA + blockquote left, screenshot right
  # ---------------------------------------------------------------------------
  def layout_10(assigns) do
    ~H"""
    <div class="overflow-hidden bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto grid max-w-2xl grid-cols-1 gap-x-8 gap-y-16 sm:gap-y-20 lg:mx-0 lg:max-w-none lg:grid-cols-2 lg:items-start">
          <div class="lg:pt-4 lg:pr-4">
            <div class="lg:max-w-lg">
              <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
              <p class="mt-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl"><%= @title %></p>
              <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>

              <%!-- CTA button --%>
              <div :if={@cta} class="mt-8">
                <a href={@cta["href"]}
                  class="inline-flex rounded-md px-3.5 py-2.5 text-sm font-semibold text-white shadow-xs focus-visible:outline-2 focus-visible:outline-offset-2"
                  style="background-color: var(--feat-accent);">
                  <%= @cta["label"] %>
                </a>
              </div>

              <%!-- Blockquote --%>
              <figure :if={@blockquote} class="mt-16 border-l border-gray-700 pl-8 text-gray-300">
                <blockquote class="text-base/7">
                  <p>"<%= @blockquote["quote"] %>"</p>
                </blockquote>
                <figcaption :if={@blockquote["author"]} class="mt-6 flex gap-x-4 text-sm/6">
                  <img :if={@blockquote["author"]["avatar_url"]}
                    src={@blockquote["author"]["avatar_url"]} alt=""
                    class="size-6 flex-none rounded-full" />
                  <div>
                    <span class="font-semibold text-white"><%= @blockquote["author"]["name"] %></span>
                    <span :if={@blockquote["author"]["role"]}> – <span class="text-gray-400"><%= @blockquote["author"]["role"] %></span></span>
                  </div>
                </figcaption>
              </figure>
            </div>
          </div>
          <.plain_screenshot url={@screenshot_url} alt={@screenshot_alt}
            class="w-3xl max-w-none rounded-xl shadow-xl ring-1 ring-white/10 sm:w-228 md:-ml-4 lg:ml-0" />
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 11 — 5-col: heading left (col-span-2) + tile 2×2 grid right (col-span-3)
  # ---------------------------------------------------------------------------
  def layout_11(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto grid max-w-2xl grid-cols-1 gap-16 sm:gap-y-20 lg:mx-0 lg:max-w-none lg:grid-cols-5">
          <h2 class="col-span-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl">
            <%= @title %>
          </h2>
          <dl class="col-span-3 grid grid-cols-1 gap-x-8 gap-y-16 sm:grid-cols-2">
            <.card_item_tile :for={feat <- @features} feature={feat} />
          </dl>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 12 — Text left + indigo panel with code editor mock right
  # ---------------------------------------------------------------------------
  def layout_12(assigns) do
    ~H"""
    <div class="overflow-hidden bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl md:px-6 lg:px-8">
        <div class="grid grid-cols-1 gap-x-8 gap-y-16 sm:gap-y-20 lg:grid-cols-2 lg:items-start">
          <div class="px-6 md:px-0 lg:pt-4 lg:pr-4">
            <div class="mx-auto max-w-2xl lg:mx-0 lg:max-w-lg">
              <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
              <p class="mt-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl"><%= @title %></p>
              <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
              <dl class="mt-10 max-w-xl space-y-8 text-base/7 text-gray-400 lg:max-w-none">
                <.inline_item :for={feat <- @features} feature={feat} />
              </dl>
            </div>
          </div>
          <.indigo_panel_code code_tabs={@code_tabs}>
            <%!-- Code slot — add your syntax-highlighted code here --%>
          </.indigo_panel_code>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 13 — 5-col: eyebrow+head left (col-span-2) + checklist grid right (col-span-3)
  # ---------------------------------------------------------------------------
  def layout_13(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto grid max-w-2xl grid-cols-1 gap-x-8 gap-y-16 sm:gap-y-20 lg:mx-0 lg:max-w-none lg:grid-cols-5">
          <div class="col-span-2">
            <p :if={@eyebrow} class="text-base/7 font-semibold" style="color: var(--feat-accent);"><%= @eyebrow %></p>
            <p class="mt-2 text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl"><%= @title %></p>
            <p :if={@lead} class="mt-6 text-base/7 text-gray-300"><%= @lead %></p>
          </div>
          <dl class="col-span-3 grid grid-cols-1 gap-x-8 gap-y-10 text-base/7 text-gray-400 sm:grid-cols-2 lg:gap-y-16">
            <.checklist_item :for={feat <- @features} feature={feat} />
          </dl>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 14 — Left heading + 3-col plain text grid (no icons)
  # ---------------------------------------------------------------------------
  def layout_14(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <div class="mx-auto max-w-2xl lg:mx-0">
          <p class="text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl"><%= @title %></p>
          <p :if={@lead} class="mt-6 text-lg/8 text-gray-300"><%= @lead %></p>
        </div>
        <dl class="mx-auto mt-16 grid max-w-2xl grid-cols-1 gap-x-8 gap-y-16 text-base/7 sm:grid-cols-2 lg:mx-0 lg:max-w-none lg:grid-cols-3">
          <.plain_item :for={feat <- @features} feature={feat} />
        </dl>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 15 — Centred heading + 2-col tile-abs grid (pl-16, absolute tile)
  # ---------------------------------------------------------------------------
  def layout_15(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-7xl px-6 lg:px-8">
        <.feat_heading
          align="center_lg"
          eyebrow={@eyebrow}
          title={@title}
          title_class="text-4xl sm:text-5xl"
          lead={@lead}
          wrapper_class={nil}
          lead_class={nil} />
        <div class="mx-auto mt-16 max-w-2xl sm:mt-20 lg:mt-24 lg:max-w-4xl">
          <dl class="grid max-w-xl grid-cols-1 gap-x-8 gap-y-10 lg:max-w-none lg:grid-cols-2 lg:gap-y-16">
            <.tile_item_abs :for={feat <- @features} feature={feat} />
          </dl>
        </div>
      </div>
    </div>
    """
  end
end
