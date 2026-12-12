defmodule Katcha do
  @moduledoc """
  Base module to verify and display Katcha service captcha.
  """

  def verify, do: nil

  @doc """
    Returns verification status of `challenged_id` from the configured verification endpoint

    ## Examples

      iex> Katcha.verify("site_key", "secret_key", "challenge_id")
      true
  """

  def verify(site_key, secret_key, challenge_id) do
    json_data =
      %{
        "site_key" => site_key,
        "secret_key" => secret_key,
        "challenge_id" => challenge_id
      }
      |> Jason.encode!()

    headers = [{"Content-Type", "application/json"}]

    with %URI{scheme: "https", host: host, userinfo: nil} when is_binary(host) and host != "" <-
           URI.parse(System.get_env("KATCHA_VERIFY_URL") || ""),
         {:ok, %HTTPoison.Response{status_code: 200, body: body}} <-
           HTTPoison.post(System.get_env("KATCHA_VERIFY_URL"), json_data, headers,
             timeout: 5_000, recv_timeout: 5_000, follow_redirect: false) do
      validate_response(body)
    else
      _ -> false
    end
  end

  def validate_response, do: nil

  @doc """
    Validates JSON response body from API

    ## Examples

      iex> Katcha.validate_response("body")
      true
  """

  def validate_response(body) do
    case Jason.decode(body) do
      {:ok, %{"success" => true}} ->
        true

      _ ->
        false
    end
  end

  @doc """
    Displays captcha HTML tag

    ## Examples

      iex> Katcha.display("my_site_key")
      "<div class='katcha' data-site-key='my_site_key'></div>"
  """

  def display(site_key) do
    "<div class='katcha' data-site-key='#{site_key}'></div>"
  end

  @doc """
    Displays API script tag

    ## Examples

      iex> Katcha.display_tag
      "<script src='https://widget.katcha.eu/1/api.js' async defer></script>"
  """

  def display_tag do
    "<script src='https://widget.katcha.eu/1/api.js' async defer></script>"
  end
end
