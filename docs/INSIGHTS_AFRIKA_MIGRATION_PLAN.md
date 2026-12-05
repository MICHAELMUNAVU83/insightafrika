# Insights Afrika Phoenix Migration Plan

## Objective

Transform the existing InsightsAfrika Phoenix application into the complete Insights Afrika Lab platform. The current `index.html` design will become the public homepage, while the existing Phoenix course, learner, payment, certificate, and administration features will provide the backend.

The finished platform will have one deployable Phoenix application containing:

- The Insights Afrika public website
- A dynamic course catalogue
- Learner registration and authentication
- Course checkout and enrolment
- Video lessons and progress tracking
- Assessments, certificates, and receipts
- Learner and administrator portals
- Manageable homepage and course content

## Technical Direction

The repository root is the single Phoenix application and source of truth. The original static site is preserved in `legacy-static-site/` as a visual and content reference during migration.

The product and its internal application identity are now consistently named Insights Afrika. The OTP application is `:insights_afrika`, domain modules use `InsightsAfrika`, and web modules use `InsightsAfrikaWeb`. Configuration, workers, tests, build profiles, and client-side storage keys follow the same naming convention.

## Target Structure

```text
Insights Afrika Phoenix application
|-- Public website
|   |-- Insights Afrika homepage
|   |-- About, services, approach, and team
|   `-- Dynamic course catalogue
|-- Learner platform
|   |-- Registration and login
|   |-- Course checkout
|   |-- Course player and progress
|   |-- Assessments
|   |-- Certificates and receipts
|   `-- Learner dashboard
`-- Administration
    |-- Courses and lectures
    |-- Students and enrolments
    |-- Payments
    |-- Mentors
    |-- Homepage media and content
    `-- Analytics
```

## Phase 1: Establish the Baseline

Before changing the interface:

- Run the existing InsightsAfrika test suite and record the result.
- Confirm that the application starts with the current database and seeds.
- Inventory all user-facing occurrences of the InsightsAfrika name.
- Inventory the static site's images, fonts, CSS, JavaScript, links, animations, and responsive behaviour.
- Identify final Insights Afrika content and distinguish it from placeholder content.
- Preserve the current Phoenix homepage and static site for comparison.

### Deliverable

A known working baseline against which each migration phase can be tested.

## Phase 2: Build the Insights Afrika Design System

Extract the visual language from `index.html` and express it through Phoenix components and Tailwind:

- Brand colours
- Typography
- Container widths
- Spacing rules
- Buttons and links
- Navigation
- Cards
- Section headings
- Forms
- Footer
- Mobile breakpoints
- Animation rules

The generated Webflow CSS should be treated as a design reference rather than copied wholesale. Rebuilding the styles with maintainable Tailwind utilities and a small set of custom CSS rules will avoid carrying unnecessary generated classes and runtime dependencies into Phoenix.

Likely files include:

- `assets/tailwind.config.js`
- `assets/css/app.css`
- `lib/insights_afrika_web/components/core_components.ex`
- `lib/insights_afrika_web/components/home_components.ex`
- A possible new `lib/insights_afrika_web/components/insights_components.ex`

### Deliverable

Reusable Phoenix components that reproduce the Insights Afrika visual identity.

## Phase 3: Move Static Assets into Phoenix

Migrate or adapt:

- Images into `priv/static/images/insights_afrika/`
- Fonts into `priv/static/fonts/`
- Necessary JavaScript into `assets/js/`
- Favicons and social-sharing images into `priv/static/`

Remove dependencies on:

- Files located outside the Phoenix application
- The Webflow runtime
- jQuery where Phoenix hooks or CSS can provide the behaviour
- Duplicate or unused assets

Images should be compressed, named clearly, and supplied with appropriate alternative text.

### Deliverable

All public-site assets are served through the Phoenix static asset pipeline.

## Phase 4: Rebuild the Homepage in Phoenix

Replace the current InsightsAfrika `HomeLive` presentation with the Insights Afrika design while retaining dynamic Phoenix data.

Suggested component structure:

```text
HomeLive
|-- site_header
|-- hero
|-- partner/client strip
|-- about
|-- services
|-- featured_courses
|-- approach/how we work
|-- countries/reach
|-- founder and team
|-- testimonials
|-- call_to_action
`-- site_footer
```

Integration requirements:

- The Courses navigation item links to `/courses`.
- Featured courses come from `Catalog.list_published_courses/0`.
- Course cards link to `/courses/:slug`.
- Signed-in learners receive a dashboard link.
- Administrators receive an admin-dashboard link.
- Calls to action lead to registration, the catalogue, or contact as appropriate.
- Existing administrator-managed landing images remain usable, with slots adjusted for the new layout.

The root route remains:

```elixir
live "/", HomeLive
```

The temporary `/landing` controller route can be removed when no feature depends on it.

### Deliverable

The Insights Afrika homepage is rendered natively by Phoenix at `/`.

## Phase 5: Rebrand the Application

Replace user-visible InsightsAfrika branding throughout:

- Page titles and metadata
- Navigation and logos
- Authentication screens
- Learner dashboard
- Administrator portal
- Emails and notifications
- Receipts and certificates
- Checkout and payment descriptions
- Error pages
- Open Graph and Twitter metadata
- Sitemap and canonical URLs
- Seeded demonstration content

Centralize shared brand values in configuration rather than repeating them throughout the application:

```elixir
config :insights_afrika, :brand,
  name: "Insights Afrika Lab",
  short_name: "Insights Afrika",
  support_email: "support@example.com",
  website_url: "https://example.com",
  certificate_issuer: "Insights Afrika Lab"
```

The final domain, support email, social links, and legal details must be confirmed before production deployment.

### Deliverable

No learner-facing InsightsAfrika branding remains.

## Phase 6: Adapt Courses to Insights Afrika

Reuse the existing course backend instead of rebuilding it. It already supports courses, modules, lectures, enrolments, payments, progress, and certificates.

Required work:

- Replace GS1-specific sample content and labels.
- Define Insights Afrika course categories.
- Update course search suggestions.
- Restyle the catalogue and course-detail screens.
- Confirm the desired behaviour for free and paid courses.
- Add the real initial courses through seeds or the admin portal.
- Review instructor, outcomes, audience, duration, price, thumbnail, and certificate fields.
- Decide whether courses belong to programmes, topics, service areas, or a combination of them.

Possible topic areas may include research, monitoring and evaluation, data and evidence, policy, programme learning, and capacity development. The final taxonomy should come from Insights Afrika's actual offering.

### Deliverable

A branded, functional catalogue populated with Insights Afrika courses.

## Phase 7: Make Marketing Content Manageable

Initial marketing copy can live in HEEx components, but frequently updated content should become manageable through the admin portal.

Potentially manageable content includes:

- Hero images and text
- Featured courses
- Testimonials
- Team members
- Partners
- Country and reach information
- Contact details
- Social links
- Calls to action

The existing `InsightsAfrika.Content` context and landing-image administration provide a useful foundation. They should be extended before introducing a separate content-management system.

Recommended ownership:

- Stable structure and layout: code
- Course information: database
- Frequently changed marketing content and images: database and admin portal
- Global brand details: application configuration

### Deliverable

Staff can update important homepage content without requiring a deployment.

## Phase 8: Unify Public and Authenticated Experiences

Apply the Insights Afrika brand consistently to:

- Registration and login
- Password reset and email confirmation
- Public course catalogue
- Checkout
- Learner dashboard
- Course player
- Certificates and receipts
- Administrator shell

The public site can retain an expressive marketing layout. Learner and administrator screens should use a simpler application shell built from the same logo, colours, typography, buttons, and form components.

### Deliverable

The website, learner platform, and administrator portal feel like one product.

## Phase 9: SEO, Accessibility, and Performance

Before launch:

- Set a relevant page title and description for every public route.
- Add canonical URLs and social preview metadata.
- Generate the sitemap from published courses.
- Add structured data for the organization and courses.
- Maintain semantic heading order.
- Make navigation fully usable with a keyboard.
- Verify colour contrast and visible focus states.
- Add meaningful image alternative text.
- Respect reduced-motion preferences.
- Compress and lazy-load noncritical images.
- Remove unused Webflow and jQuery code.
- Test common mobile viewport sizes and slower connections.

### Deliverable

A fast, accessible, and indexable public platform.

## Phase 10: Testing and Rollout

Add or update tests for:

- Homepage rendering
- Authentication-aware navigation
- Published course visibility
- Course links and calls to action
- Registration-to-enrolment flow
- Checkout and payment callbacks
- Course access controls
- Certificate issuance
- Administrator content management
- Metadata and sitemap output
- Responsive browser flows

Run the final verification suite:

```sh
mix format
mix compile
mix credo
mix test
mix assets.build
mix test.browser
```

Deploy to staging first. Compare it with the original `index.html` on desktop and mobile, load the real content, complete stakeholder review, and only then point the production domain at the Phoenix application.

### Deliverable

A production-ready Insights Afrika platform with verified learning and payment workflows.

## Recommended Pull Request Sequence

Implement the migration in five reviewable slices:

1. Brand foundation and static asset migration
2. Insights Afrika Phoenix homepage
3. Catalogue and course-detail redesign
4. Application-wide rebranding
5. Admin content controls, accessibility, SEO, and cleanup

Each slice should leave the application runnable and keep the existing course, authentication, payment, and learner workflows passing their tests.

## Content and Product Decisions Required

The following decisions should be confirmed during implementation:

- Whether the public name is always **Insights Afrika Lab** or sometimes **Insights Afrika**
- The production domain and support email
- The primary homepage call to action
- Final navigation items
- The first set of courses and their categories
- Which courses are free or paid
- Payment currencies and supported regions
- Certificate issuer wording and signatures
- Final team, partner, testimonial, and contact content
- Which homepage sections must be editable by administrators

## Definition of Done

The migration is complete when:

- Phoenix serves the Insights Afrika homepage at `/`.
- The standalone root `index.html` is no longer required in production.
- All public assets are served by Phoenix.
- Published courses appear dynamically on the homepage and catalogue.
- Learners can register, pay, enrol, learn, and receive certificates.
- Administrators can manage courses, learners, payments, and agreed homepage content.
- User-visible InsightsAfrika branding has been replaced.
- SEO, accessibility, responsive design, and performance checks pass.
- The automated test and asset-build suites pass.
- The production configuration uses the final Insights Afrika domain and brand details.

After approval of the Phoenix implementation, `legacy-static-site/` can be removed. The repository root remains the single deployable application.
