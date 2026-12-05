Mox.defmock(InsightsAfrika.Payments.ProviderMock, for: InsightsAfrika.Payments.Provider)
Mox.defmock(InsightsAfrika.MediaProviderMock, for: InsightsAfrika.Media)
Mox.defmock(InsightsAfrika.CertificateRendererMock, for: InsightsAfrika.Certificates.Renderer)
Mox.defmock(InsightsAfrika.ReceiptRendererMock, for: InsightsAfrika.Receipts.Renderer)
Mox.defmock(InsightsAfrika.CertificateStorageMock, for: InsightsAfrika.Certificates.Storage)
Mox.defmock(InsightsAfrika.PdfExtractorMock, for: InsightsAfrika.Assessments.PdfExtractor)
Mox.defmock(InsightsAfrika.AssessmentsStorageMock, for: InsightsAfrika.Assessments.Storage)

Mox.defmock(InsightsAfrika.QuestionGeneratorMock,
  for: InsightsAfrika.Assessments.QuestionGenerator
)

Mox.defmock(InsightsAfrika.TranscriberMock, for: InsightsAfrika.Catalog.Transcriber)

Mox.defmock(InsightsAfrika.LectureResourceReaderMock,
  for: InsightsAfrika.Assessments.LectureResourceReader
)

Mox.defmock(InsightsAfrika.DocxExtractorMock, for: InsightsAfrika.Assessments.DocxExtractor)

Mox.defmock(InsightsAfrika.LectureQuestionScorerMock,
  for: InsightsAfrika.Catalog.LectureQuestionScorer
)

Mox.defmock(InsightsAfrika.FlashcardGeneratorMock,
  for: InsightsAfrika.Assessments.FlashcardGenerator
)

Mox.defmock(InsightsAfrika.SmartTestGeneratorMock,
  for: InsightsAfrika.Assessments.SmartTestGenerator
)

Mox.defmock(InsightsAfrika.StudyGuideGeneratorMock,
  for: InsightsAfrika.Assessments.StudyGuideGenerator
)
