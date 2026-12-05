import Config

# Only in tests, remove the complexity from the password hashing algorithm
config :bcrypt_elixir, :log_rounds, 1

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :insights_afrika, InsightsAfrika.Repo,
  username: "insights_afrika",
  password: "insights_afrika_dev",
  hostname: "localhost",
  database: "insights_afrika_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :insights_afrika, InsightsAfrikaWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "sWzOPYRXNg32B8Y7jgDbRCOW05wKm4Lvk/4aYe8Bem3f0OGIb20D/R1OtTzvKfRG",
  server: false

# In test we don't send emails
config :insights_afrika, InsightsAfrika.Mailer, adapter: Swoosh.Adapters.Test

config :insights_afrika,
  payment_provider: InsightsAfrika.Payments.ProviderMock,
  media_provider: InsightsAfrika.MediaProviderMock,
  cloudflare_stream_customer_code: "test-customer-code",
  cloudflare_account_id: "test-account-id",
  cloudflare_stream_api_token: "test-stream-token",
  cloudflare_stream_req_options: [plug: {Req.Test, InsightsAfrika.Media.Cloudflare}, retry: false],
  certificate_renderer: InsightsAfrika.CertificateRendererMock,
  receipt_renderer: InsightsAfrika.ReceiptRendererMock,
  certificate_storage: InsightsAfrika.CertificateStorageMock,
  assessments_storage: InsightsAfrika.AssessmentsStorageMock,
  pdf_extractor: InsightsAfrika.PdfExtractorMock,
  question_generator: InsightsAfrika.QuestionGeneratorMock,
  transcriber: InsightsAfrika.TranscriberMock,
  lecture_question_scorer: InsightsAfrika.LectureQuestionScorerMock,
  lecture_resource_reader: InsightsAfrika.LectureResourceReaderMock,
  docx_extractor: InsightsAfrika.DocxExtractorMock,
  flashcard_generator: InsightsAfrika.FlashcardGeneratorMock,
  smart_test_generator: InsightsAfrika.SmartTestGeneratorMock,
  study_guide_generator: InsightsAfrika.StudyGuideGeneratorMock,
  r2_public_url: "https://test-storage.example.com",
  req_options: [plug: {Req.Test, InsightsAfrika.Assessments.LectureResourceReader.Storage}],
  paystack_secret_key: "test_paystack_secret",
  paystack_callback_url: "http://www.example.com/payments/paystack/callback",
  openai_api_key: "test_openai_key",
  openai_scorer_req_options: [
    plug: {Req.Test, InsightsAfrika.Catalog.LectureQuestionScorer.OpenAI},
    retry: false
  ],
  recaptcha_mock: true

config :insights_afrika, Oban, testing: :manual, queues: false, plugins: false

# ChromicPDF needs a headless Chrome/Chromium binary; the real
# certificate_renderer is never configured in test, so skip the supervision
# tree entry to keep CI from requiring a browser.
config :insights_afrika, :start_chromic_pdf, false

# Run channel message side effects inline so tests can assert on them.
config :insights_afrika, :channel_side_effects, :sync

# Disable swoosh api client as it is only required for production adapters
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Enable helpful, but potentially expensive runtime checks
config :phoenix_live_view,
  enable_expensive_runtime_checks: true
