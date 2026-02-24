defmodule MycredentialsWeb.BentoLayouts do
  @moduledoc """
  All 3 bento grid layout templates.

  Do not call these directly — always go through `BentoComponent`.

  CSS custom properties:
    --bento-accent       eyebrow + tag colour (indigo-400 equivalent)
    --bento-accent-hover hover state
  """

  use MycredentialsWeb, :html

  # ---------------------------------------------------------------------------
  # Shared partials
  # ---------------------------------------------------------------------------

  # Section heading — centred or left-aligned
  defp bento_heading(%{heading_align: "center"} = assigns) do
    ~H"""
    <h2 class="text-center text-base/7 font-semibold" style="color: var(--bento-accent);">
      <%= @eyebrow %>
    </h2>
    <p class="mx-auto mt-2 max-w-lg text-center text-4xl font-semibold tracking-tight text-balance text-white sm:text-5xl">
      <%= @title %>
    </p>
    """
  end

  defp bento_heading(assigns) do
    ~H"""
    <h2 class="text-base/7 font-semibold" style="color: var(--bento-accent);">
      <%= @eyebrow %>
    </h2>
    <p class="mt-2 max-w-lg text-4xl font-semibold tracking-tight text-pretty text-white sm:text-5xl">
      <%= @title %>
    </p>
    """
  end

  # Card text block: tag (small eyebrow) + label + body
  # tag_style: "accent" | "gray" | "none"
  defp cell_text(%{tag_style: "accent"} = assigns) do
    ~H"""
    <h3 :if={@cell["tag"]} class="text-sm/4 font-semibold" style="color: var(--bento-accent);">
      <%= @cell["tag"] %>
    </h3>
    <p class="mt-2 text-lg font-medium tracking-tight text-white"><%= @cell["label"] %></p>
    <p class="mt-2 max-w-lg text-sm/6 text-gray-400"><%= @cell["body"] %></p>
    """
  end

  defp cell_text(%{tag_style: "gray"} = assigns) do
    ~H"""
    <h3 :if={@cell["tag"]} class="text-sm/4 font-semibold text-gray-400">
      <%= @cell["tag"] %>
    </h3>
    <p class="mt-2 text-lg font-medium tracking-tight text-white"><%= @cell["label"] %></p>
    <p class="mt-2 max-w-lg text-sm/6 text-gray-400"><%= @cell["body"] %></p>
    """
  end

  defp cell_text(assigns) do
    ~H"""
    <p class="mt-2 text-lg font-medium tracking-tight text-white max-lg:text-center">
      <%= @cell["label"] %>
    </p>
    <p class="mt-2 max-w-lg text-sm/6 text-gray-400 max-lg:text-center"><%= @cell["body"] %></p>
    """
  end

  # ---------------------------------------------------------------------------
  # Corner rounding helpers
  # Returns the Tailwind class string for the background div and the content wrapper
  # for each corner position.
  #
  # Returns {bg_extra, content_extra, outline_extra}
  # ---------------------------------------------------------------------------

  # Layout 1 corner map (bg div, content wrapper, outline overlay)
  defp corner_classes_1("l") do
    {"lg:rounded-l-4xl",
     "lg:rounded-l-[calc(2rem+1px)]",
     "lg:rounded-l-4xl"}
  end

  defp corner_classes_1("r") do
    {"max-lg:rounded-b-4xl lg:rounded-r-4xl",
     "max-lg:rounded-b-[calc(2rem+1px)] lg:rounded-r-[calc(2rem+1px)]",
     "max-lg:rounded-b-4xl lg:rounded-r-4xl"}
  end

  defp corner_classes_1("t") do
    {"max-lg:rounded-t-4xl",
     "max-lg:rounded-t-[calc(2rem+1px)]",
     "max-lg:rounded-t-4xl"}
  end

  defp corner_classes_1(_), do: {"", "", ""}

  # Layout 2 corner map — used on the inner div class directly
  defp corner_class_2("tl"), do: "max-lg:rounded-t-4xl lg:rounded-tl-4xl"
  defp corner_class_2("tr"), do: "lg:rounded-tr-4xl"
  defp corner_class_2("bl"), do: "lg:rounded-bl-4xl"
  defp corner_class_2("br"), do: "max-lg:rounded-b-4xl lg:rounded-br-4xl"
  defp corner_class_2(_),    do: ""

  # Layout 3 corner map — bg div, content wrapper, outline overlay
  defp corner_classes_3("tl") do
    {"max-lg:rounded-t-4xl lg:rounded-tl-4xl",
     "max-lg:rounded-t-[calc(2rem+1px)] lg:rounded-tl-[calc(2rem+1px)]",
     "max-lg:rounded-t-4xl lg:rounded-tl-4xl"}
  end

  defp corner_classes_3("tr") do
    {"lg:rounded-tr-4xl",
     "lg:rounded-tr-[calc(2rem+1px)]",
     "lg:rounded-tr-4xl"}
  end

  defp corner_classes_3("bl") do
    {"lg:rounded-bl-4xl",
     "lg:rounded-bl-[calc(2rem+1px)]",
     "lg:rounded-bl-4xl"}
  end

  defp corner_classes_3("br") do
    {"max-lg:rounded-b-4xl lg:rounded-br-4xl",
     "max-lg:rounded-b-[calc(2rem+1px)] lg:rounded-br-[calc(2rem+1px)]",
     "max-lg:rounded-b-4xl lg:rounded-br-4xl"}
  end

  defp corner_classes_3(_), do: {"", "", ""}

  # col-span class for layouts 2/3
  defp col_span_class(2), do: "lg:col-span-2"
  defp col_span_class(3), do: "lg:col-span-3"
  defp col_span_class(4), do: "lg:col-span-4"
  defp col_span_class(_), do: ""

  # ---------------------------------------------------------------------------
  # Layout 1 — 3-col × 2-row, centred heading, layered cards, mixed content
  # ---------------------------------------------------------------------------
  def layout_1(assigns) do
    cells = assigns.cells

    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-2xl px-6 lg:max-w-7xl lg:px-8">
        <.bento_heading
          eyebrow={@eyebrow}
          title={@title}
          heading_align={@heading_align} />

        <div class="mt-10 grid gap-4 sm:mt-16 lg:grid-cols-3 lg:grid-rows-2">

          <%!-- Cell 0: tall left (lg:row-span-2), phone mockup or standard image --%>
          <%= if length(cells) >= 1 do %>
            <% cell = Enum.at(cells, 0) %>
            <% {bg_c, content_c, outline_c} = corner_classes_1(cell["corner"]) %>
            <div class="relative lg:row-span-2">
              <div class={"absolute inset-px rounded-lg bg-gray-800 #{bg_c}"}></div>
              <div class={"relative flex h-full flex-col overflow-hidden rounded-[calc(var(--radius-lg)+1px)] #{content_c}"}>
                <div class="px-8 pt-8 pb-3 sm:px-10 sm:pt-10 sm:pb-0">
                  <p class="mt-2 text-lg font-medium tracking-tight text-white max-lg:text-center">
                    <%= cell["label"] %>
                  </p>
                  <p class="mt-2 max-w-lg text-sm/6 text-gray-400 max-lg:text-center">
                    <%= cell["body"] %>
                  </p>
                </div>
                <%= if cell["custom_content"] == "phone_mockup" do %>
                  <div class="@container relative min-h-120 w-full grow max-lg:mx-auto max-lg:max-w-sm">
                    <div class="absolute inset-x-10 top-10 bottom-0 overflow-hidden rounded-t-[12cqw] border-x-[3cqw] border-t-[3cqw] border-gray-700 bg-gray-900 outline outline-white/20">
                      <img src={cell["image_url"]} alt="" class={cell["image_class"] || "size-full object-cover object-top"} />
                    </div>
                  </div>
                <% else %>
                  <div class="flex flex-1 items-center justify-center px-8 max-lg:pt-10 max-lg:pb-12 sm:px-10 lg:pb-2">
                    <img src={cell["image_url"]} alt="" class={cell["image_class"] || "w-full"} />
                  </div>
                <% end %>
              </div>
              <div class={"pointer-events-none absolute inset-px rounded-lg shadow-sm outline outline-white/15 #{outline_c}"}></div>
            </div>
          <% end %>

          <%!-- Cell 1: top centre --%>
          <%= if length(cells) >= 2 do %>
            <% cell = Enum.at(cells, 1) %>
            <% {bg_c, content_c, outline_c} = corner_classes_1(cell["corner"]) %>
            <div class="relative max-lg:row-start-1">
              <div class={"absolute inset-px rounded-lg bg-gray-800 #{bg_c}"}></div>
              <div class={"relative flex h-full flex-col overflow-hidden rounded-[calc(var(--radius-lg)+1px)] #{content_c}"}>
                <div class="px-8 pt-8 sm:px-10 sm:pt-10">
                  <p class="mt-2 text-lg font-medium tracking-tight text-white max-lg:text-center">
                    <%= cell["label"] %>
                  </p>
                  <p class="mt-2 max-w-lg text-sm/6 text-gray-400 max-lg:text-center">
                    <%= cell["body"] %>
                  </p>
                </div>
                <div class="flex flex-1 items-center justify-center px-8 max-lg:pt-10 max-lg:pb-12 sm:px-10 lg:pb-2">
                  <img src={cell["image_url"]} alt="" class={cell["image_class"] || "w-full max-lg:max-w-xs"} />
                </div>
              </div>
              <div class={"pointer-events-none absolute inset-px rounded-lg shadow-sm outline outline-white/15 #{outline_c}"}></div>
            </div>
          <% end %>

          <%!-- Cell 2: bottom centre --%>
          <%= if length(cells) >= 3 do %>
            <% cell = Enum.at(cells, 2) %>
            <% {bg_c, content_c, outline_c} = corner_classes_1(cell["corner"]) %>
            <div class="relative max-lg:row-start-3 lg:col-start-2 lg:row-start-2">
              <div class={"absolute inset-px rounded-lg bg-gray-800 #{bg_c}"}></div>
              <div class={"relative flex h-full flex-col overflow-hidden rounded-[calc(var(--radius-lg)+1px)] #{content_c}"}>
                <div class="px-8 pt-8 sm:px-10 sm:pt-10">
                  <p class="mt-2 text-lg font-medium tracking-tight text-white max-lg:text-center">
                    <%= cell["label"] %>
                  </p>
                  <p class="mt-2 max-w-lg text-sm/6 text-gray-400 max-lg:text-center">
                    <%= cell["body"] %>
                  </p>
                </div>
                <div class="@container flex flex-1 items-center max-lg:py-6 lg:pb-2">
                  <img src={cell["image_url"]} alt="" class={cell["image_class"] || "h-[min(152px,40cqw)] object-cover"} />
                </div>
              </div>
              <div class={"pointer-events-none absolute inset-px rounded-lg shadow-sm outline outline-white/15 #{outline_c}"}></div>
            </div>
          <% end %>

          <%!-- Cell 3: tall right (lg:row-span-2), code editor or standard image --%>
          <%= if length(cells) >= 4 do %>
            <% cell = Enum.at(cells, 3) %>
            <% {bg_c, content_c, outline_c} = corner_classes_1(cell["corner"]) %>
            <div class="relative lg:row-span-2">
              <div class={"absolute inset-px rounded-lg bg-gray-800 #{bg_c}"}></div>
              <div class={"relative flex h-full flex-col overflow-hidden rounded-[calc(var(--radius-lg)+1px)] #{content_c}"}>
                <div class="px-8 pt-8 pb-3 sm:px-10 sm:pt-10 sm:pb-0">
                  <p class="mt-2 text-lg font-medium tracking-tight text-white max-lg:text-center">
                    <%= cell["label"] %>
                  </p>
                  <p class="mt-2 max-w-lg text-sm/6 text-gray-400 max-lg:text-center">
                    <%= cell["body"] %>
                  </p>
                </div>
                <%= if cell["custom_content"] == "code_editor" do %>
                  <div class="relative min-h-120 w-full grow">
                    <div class="absolute top-10 right-0 bottom-0 left-10 overflow-hidden rounded-tl-xl bg-gray-900/60 outline outline-white/10">
                      <div class="flex bg-gray-900 outline outline-white/5">
                        <div class="-mb-px flex text-sm/6 font-medium text-gray-400">
                          <div class="border-r border-b border-r-white/10 border-b-white/20 bg-white/5 px-4 py-2 text-white">
                            NotificationSetting.jsx
                          </div>
                          <div class="border-r border-gray-600/10 px-4 py-2">App.jsx</div>
                        </div>
                      </div>
                      <div class="px-6 pt-6 pb-14">
                        <%!-- Code content slot — replace with syntax-highlighted code --%>
                      </div>
                    </div>
                  </div>
                <% else %>
                  <div class="relative min-h-120 w-full grow">
                    <img src={cell["image_url"]} alt=""
                      class={"absolute inset-0 size-full object-cover #{cell["image_class"] || ""}"} />
                  </div>
                <% end %>
              </div>
              <div class={"pointer-events-none absolute inset-px rounded-lg shadow-sm outline outline-white/15 #{outline_c}"}></div>
            </div>
          <% end %>

        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 2 — 6-col × 2-row, left heading, simple cards, gray tags, image-top
  # ---------------------------------------------------------------------------
  def layout_2(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-2xl px-6 lg:max-w-7xl lg:px-8">
        <.bento_heading
          eyebrow={@eyebrow}
          title={@title}
          heading_align={@heading_align} />

        <div class="mt-10 grid grid-cols-1 gap-4 sm:mt-16 lg:grid-cols-6 lg:grid-rows-2">
          <div :for={cell <- @cells}
            class={"flex p-px #{col_span_class(cell["col_span"])}"}>
            <div class={"w-full overflow-hidden rounded-lg bg-gray-800 outline outline-white/15 #{corner_class_2(cell["corner"])}"}>
              <img :if={cell["image_url"]} src={cell["image_url"]} alt=""
                class={cell["image_class"] || "h-80 object-cover"} />
              <div class="p-10">
                <.cell_text cell={cell} tag_style="gray" />
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  # ---------------------------------------------------------------------------
  # Layout 3 — 6-col × 2-row, left heading, layered cards, accent tags, image-top
  # ---------------------------------------------------------------------------
  def layout_3(assigns) do
    ~H"""
    <div class="bg-gray-900 py-24 sm:py-32">
      <div class="mx-auto max-w-2xl px-6 lg:max-w-7xl lg:px-8">
        <.bento_heading
          eyebrow={@eyebrow}
          title={@title}
          heading_align={@heading_align} />

        <div class="mt-10 grid grid-cols-1 gap-4 sm:mt-16 lg:grid-cols-6 lg:grid-rows-2">
          <div :for={cell <- @cells}
            class={"relative #{col_span_class(cell["col_span"])}"}>
            <% {bg_c, content_c, outline_c} = corner_classes_3(cell["corner"]) %>
            <div class={"absolute inset-0 rounded-lg bg-gray-800 #{bg_c}"}></div>
            <div class={"relative flex h-full flex-col overflow-hidden rounded-[calc(var(--radius-lg)+1px)] #{content_c}"}>
              <img :if={cell["image_url"]} src={cell["image_url"]} alt=""
                class={cell["image_class"] || "h-80 object-cover"} />
              <div class="p-10 pt-4">
                <.cell_text cell={cell} tag_style="accent" />
              </div>
            </div>
            <div class={"pointer-events-none absolute inset-0 rounded-lg shadow-sm outline outline-white/15 #{outline_c}"}></div>
          </div>
        </div>
      </div>
    </div>
    """
  end
end
