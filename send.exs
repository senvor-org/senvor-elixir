Mix.install([{:req, "~> 0.7"}])

key = System.fetch_env!("SENVOR_API_KEY")
response = Req.request!(
  method: :post,
  url: "https://app.usesenvor.com/api/transactional",
  auth: {:bearer, key},
  headers: [{"idempotency-key", "welcome/user_123"}],
  json: %{
    "to" => "ada@example.com",
    "from_name" => "Acme",
    "from_address" => "hi@acme.com",
    "subject" => "Welcome to Acme",
    "html" => "<p>Hi Ada, thanks for signing up!</p>",
    "text" => "Hi Ada, thanks for signing up!"
  }
)
if response.status >= 400, do: raise(inspect(response.body))
IO.inspect(response.body)
