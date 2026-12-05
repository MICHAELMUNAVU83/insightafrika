defmodule InsightsAfrika.Catalog.Transcriber do
  @moduledoc """
  Behaviour for turning a lecture's video into transcript text.

  Swappable via the `:transcriber` config key, same pattern as
  `InsightsAfrika.Assessments.QuestionGenerator` — production/dev point at a real
  speech-to-text API, tests point at `InsightsAfrika.TranscriberMock`.
  """

  @callback transcribe(media_url :: String.t()) :: {:ok, String.t()} | {:error, term()}
end
