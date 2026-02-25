defmodule MycredentialsWeb.ImageController do
  use MycredentialsWeb, :controller

  def show(conn, %{"filename" => filename}) do
    path = Application.app_dir(:mycredentials, "priv/static/images/#{filename}")

    conn
    |> put_resp_content_type("image/png")
    |> send_file(200, path)
  end
end
