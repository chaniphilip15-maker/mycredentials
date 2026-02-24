defmodule MycredentialsWeb.PageController do
  use MycredentialsWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
