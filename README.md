<h1>
  <img src="https://docs.katcha.eu/brand/favicon.svg" width="80" />
  Katcha
  
  <!-- Badges -->


</h1>

Validate and display captcha from Katcha easily in Elixir. ([documentation](https://hexdocs.pm/katcha/Katcha.html#content))

## Installation

The package can be installed by adding `katcha` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:katcha, "~> 1.0.0"}
  ]
end
```

## Usage

```elixir
# Verify challenge
iex> Katcha.verify("site_key", "secret_key", "challenge_id")
true

# Display API script tag
iex> Katcha.display_tag()
"<script src='https://widget.katcha.eu/1/api.js' async defer></script>"

# Display captcha HTML tag
iex> Katcha.display("my_site_key")
"<div class='katcha' data-site-key='my_site_key'></div>"
```
