defmodule InsightsAfrikaWeb.InsightsHomeComponents do
  use Phoenix.Component

  import InsightsAfrikaWeb.HomeComponents, only: [course_card: 1]

  alias InsightsAfrika.Brand

  @services [
    {"01", "MEL Frameworks & Systems Design",
     "We design theories of change, logical frameworks, indicators and practical data systems that connect strategy to measurable results."},
    {"02", "Evaluations & Research",
     "We deliver baselines, reviews, final evaluations, impact assessments and applied research that turn evidence into clear decisions."},
    {"03", "Data Collection & Analytics",
     "We coordinate rigorous, ethical data collection and analysis across countries, combining digital tools with grounded local knowledge."},
    {"04", "Learning & Capacity Building",
     "We facilitate reflection, training and mentorship that help teams build lasting MEL capability and continuously improve their work."}
  ]

  @partners [
    {"8.png", "CMD Kenya"},
    {"4.png", "Luminate Group"},
    {"3.png", "Transform Trade"},
    {"6.png", "Vi Agroforestry"},
    {"1.png", "Salzburg Global"},
    {"7.png", "TICA Health"},
    {"5.png", "TechSoup"},
    {"2.png", "Wilde Ganzen"}
  ]

  attr :current_user, :map, default: nil

  def site_header(assigns) do
    ~H"""
    <header class="sticky top-0 z-50 border-b border-black/10 bg-white/95 backdrop-blur">
      <div class="mx-auto flex max-w-container items-center justify-between gap-6 px-5 py-3 lg:px-8">
        <a href="/" aria-label="Insights Afrika Lab home" class="shrink-0">
          <img
            src="/images/insights_afrika/logo-header.png"
            alt="Insights Afrika Lab"
            class="h-14 w-auto object-contain sm:h-16"
          />
        </a>

        <nav
          aria-label="Main navigation"
          class="hidden items-center gap-7 text-sm font-semibold text-[#1f1f1f] lg:flex"
        >
          <a href="/#about" class="transition hover:text-[#ed681f]">About</a>
          <a href="/#services" class="transition hover:text-[#ed681f]">Services</a>
          <a href="/courses" class="transition hover:text-[#ed681f]">Courses</a>
          <a href="/#approach" class="transition hover:text-[#ed681f]">Our approach</a>
          <a href="/#team" class="transition hover:text-[#ed681f]">Team</a>
        </nav>

        <div class="flex items-center gap-2 sm:gap-3">
          <a
            :if={@current_user}
            href={destination_path(@current_user)}
            class="hidden rounded-full border border-[#1f1f1f] px-5 py-2.5 text-sm font-semibold text-[#1f1f1f] transition hover:bg-[#1f1f1f] hover:text-white sm:inline-flex"
          >
            {destination_label(@current_user)}
          </a>
          <a
            :if={!@current_user}
            href="/users/log_in"
            class="hidden text-sm font-semibold text-[#1f1f1f] hover:text-[#ed681f] sm:inline"
          >
            Log in
          </a>
          <a
            href="/courses"
            class="rounded-full bg-[#ed681f] px-5 py-2.5 text-sm font-bold text-white transition hover:bg-[#1f1f1f]"
          >
            Explore courses
          </a>
        </div>
      </div>
    </header>
    """
  end

  def hero(assigns) do
    ~H"""
    <section class="overflow-hidden bg-white px-5 py-10 lg:px-8 lg:py-[120px]">
      <div class="mx-auto grid max-w-container overflow-hidden rounded-[10px] bg-[#d7daee] p-5 lg:grid-cols-2 lg:items-stretch">
        <div class="relative z-10 px-1 py-12 sm:px-8 lg:py-20 lg:pr-14">
          <p class="flex items-center gap-3 text-xs font-bold uppercase tracking-[0.22em] text-[#1f1f1f]">
            <span class="h-2.5 w-2.5 rounded-full bg-[#ed681f]"></span>
            {Brand.name()}
          </p>
          <h1 class="mt-7 max-w-2xl text-5xl font-semibold leading-[1.02] tracking-[-0.04em] text-[#1f1f1f] sm:text-6xl lg:text-7xl">
            Evidence, Learning <span class="text-[#ed681f]">&amp; Impact</span>
          </h1>
          <p class="mt-7 max-w-xl text-lg leading-8 text-[#454545] sm:text-xl">
            We are a Global South monitoring, evaluation and learning consultancy advancing
            evidence-based decisions and positive social change.
          </p>
          <div class="mt-9 flex flex-wrap gap-3">
            <a
              href="#services"
              class="rounded-full bg-[#1f1f1f] px-7 py-3.5 font-bold text-white transition hover:bg-[#ed681f]"
            >
              Our services
            </a>
            <a
              href="/courses"
              class="rounded-full border border-[#1f1f1f]/25 px-7 py-3.5 font-bold text-[#1f1f1f] transition hover:border-[#1f1f1f]"
            >
              Learn with us
            </a>
          </div>
        </div>

        <div class="relative min-h-[430px] rounded-[10px] border border-black/10 bg-white p-[5px] shadow-[0_18px_45px_rgba(31,31,31,0.15)] lg:min-h-[590px]">
          <div class="absolute inset-[5px] overflow-hidden rounded-[7px] bg-[#1f1f1f]">
            <img
              src="/images/insights_afrika/hero.jpg"
              alt="Insights Afrika collaborators working together"
              class="h-full w-full object-cover"
            />
            <div class="absolute inset-0 bg-gradient-to-t from-[#1f1f1f]/45 via-transparent to-transparent">
            </div>
          </div>
          <span class="absolute bottom-6 left-6 rounded-full bg-white/95 px-4 py-2 text-xs font-bold tracking-wide text-[#1f1f1f]">
            AFRICA
          </span>
          <span class="absolute bottom-6 left-28 rounded-full bg-white/95 px-4 py-2 text-xs font-bold tracking-wide text-[#1f1f1f]">
            ASIA
          </span>
          <span class="absolute bottom-6 left-48 rounded-full bg-white/95 px-4 py-2 text-xs font-bold tracking-wide text-[#1f1f1f]">
            LATAM
          </span>
        </div>
      </div>
    </section>
    """
  end

  def partners(assigns) do
    assigns = assign(assigns, :partners, @partners)

    ~H"""
    <section aria-labelledby="partners-title" class="border-y border-[#1f1f1f]/10 bg-white py-12">
      <div class="mx-auto max-w-container px-5 lg:px-8">
        <div class="flex flex-col gap-8 lg:flex-row lg:items-center lg:justify-between">
          <div class="max-w-xs shrink-0">
            <h2 id="partners-title" class="text-xl font-semibold text-[#1f1f1f]">
              Trusted by leading organizations
            </h2>
            <p class="mt-2 text-sm leading-6 text-[#666666]">
              Partnerships advancing positive change across Africa and beyond.
            </p>
          </div>
          <div class="grid flex-1 grid-cols-4 items-center gap-5 sm:grid-cols-8">
            <img
              :for={{file, name} <- @partners}
              src={"/images/insights_afrika/#{file}"}
              alt={name}
              title={name}
              loading="lazy"
              class="mx-auto h-10 w-full object-contain grayscale opacity-65 transition hover:grayscale-0 hover:opacity-100"
            />
          </div>
        </div>
      </div>
    </section>
    """
  end

  def about(assigns) do
    ~H"""
    <section
      id="about"
      class="bg-white bg-[url('/images/insights_afrika/about-bg.webp')] bg-cover bg-center py-20 lg:py-28"
    >
      <div class="mx-auto max-w-container px-5 lg:px-8">
        <div class="grid gap-12 lg:grid-cols-[0.5fr_1fr] lg:gap-20">
          <.eyebrow>About us</.eyebrow>
          <div>
            <h2 class="max-w-4xl text-4xl font-semibold leading-tight tracking-[-0.03em] text-[#1f1f1f] sm:text-5xl">
              An <span class="text-[#ed681f]">impact-driven, Global South-led</span>
              firm strengthening data-informed decision-making.
            </h2>
            <div class="mt-10 grid gap-8 border-t border-[#1f1f1f]/15 pt-8 md:grid-cols-[1fr_auto]">
              <p class="max-w-2xl text-lg leading-8 text-[#454545]">
                Our evaluators work alongside civil society, social enterprises, foundations,
                governments, UN agencies, INGOs and local NGOs. Regional lab hubs allow us to
                build close partnerships and offer responsive, on-the-ground support.
              </p>
              <div class="min-w-48 md:border-l md:border-[#1f1f1f]/15 md:pl-8">
                <p class="text-6xl font-semibold text-[#ed681f]">3</p>
                <p class="mt-2 font-semibold text-[#1f1f1f]">Regional lab hubs</p>
              </div>
            </div>
            <div class="mt-10 grid grid-cols-2 gap-3 sm:gap-5">
              <img
                src="/images/insights_afrika/about-collaboration.jpg"
                alt="Team members collaborating"
                loading="lazy"
                class="h-[220px] w-full rounded-[10px] object-cover sm:h-[300px]"
              />
              <img
                src="/images/insights_afrika/about-workshop.jpg"
                alt="An Insights Afrika workshop"
                loading="lazy"
                class="h-[220px] w-full rounded-[10px] object-cover sm:h-[300px]"
              />
            </div>
          </div>
        </div>
      </div>
    </section>
    """
  end

  def services(assigns) do
    assigns = assign(assigns, :services, @services)

    ~H"""
    <section id="services" class="bg-white py-20 text-[#1f1f1f] lg:py-28">
      <div class="mx-auto max-w-container px-5 lg:px-8">
        <div class="flex flex-col justify-between gap-6 lg:flex-row lg:items-end">
          <div>
            <.eyebrow>What we do</.eyebrow>
            <h2 class="mt-5 max-w-3xl text-4xl font-semibold tracking-[-0.03em] sm:text-5xl">
              Comprehensive MEL services grounded in context.
            </h2>
          </div>
          <p class="max-w-md text-lg leading-8 text-[#666666]">
            End-to-end monitoring, evaluation and learning solutions designed for the realities of the Global South.
          </p>
        </div>
        <div class="mt-14 grid gap-[10px] md:grid-cols-2">
          <article
            :for={{number, title, description} <- @services}
            class={[
              "rounded-[10px] p-8 transition duration-300 hover:-translate-y-1 lg:p-10",
              service_card_color(number)
            ]}
          >
            <p class="inline-flex rounded-full bg-white px-4 py-2 text-sm font-bold text-[#1f1f1f]">
              {number}
            </p>
            <h3 class="mt-24 text-2xl font-semibold">{title}</h3>
            <p class="mt-4 leading-7 text-[#454545]">{description}</p>
          </article>
        </div>
      </div>
    </section>
    """
  end

  attr :courses, :list, default: []

  def courses(assigns) do
    ~H"""
    <section id="courses" class="bg-[#ffffff] py-20 lg:py-28">
      <div class="mx-auto max-w-container px-5 lg:px-8">
        <div class="flex flex-col justify-between gap-6 lg:flex-row lg:items-end">
          <div>
            <.eyebrow>Insights Afrika Academy</.eyebrow>
            <h2 class="mt-5 max-w-3xl text-4xl font-semibold tracking-[-0.03em] text-[#1f1f1f] sm:text-5xl">
              Build practical evidence and learning skills.
            </h2>
          </div>
          <a
            href="/courses"
            class="font-bold text-[#1f1f1f] underline decoration-[#ed681f] decoration-2 underline-offset-8"
          >
            View all courses
          </a>
        </div>
        <div :if={@courses != []} class="mt-12 grid gap-7 md:grid-cols-2 lg:grid-cols-3">
          <.course_card :for={course <- Enum.take(@courses, 3)} course={course} />
        </div>
        <div
          :if={@courses == []}
          class="mt-12 rounded-[2rem] border border-[#1f1f1f]/10 bg-white p-10 text-center"
        >
          <h3 class="text-2xl font-semibold text-[#1f1f1f]">New courses are on the way.</h3>
          <p class="mt-2 text-[#666666]">Published courses will appear here automatically.</p>
        </div>
      </div>
    </section>
    """
  end

  def approach(assigns) do
    ~H"""
    <section id="approach" class="bg-white py-20 lg:py-28">
      <div class="mx-auto grid max-w-container gap-12 px-5 lg:grid-cols-2 lg:items-center lg:px-8">
        <img
          src="/images/insights_afrika/approach.webp"
          alt="A collaborative learning session"
          loading="lazy"
          class="h-[480px] w-full rounded-[2.5rem] object-cover"
        />
        <div>
          <.eyebrow>Our approach</.eyebrow>
          <h2 class="mt-5 text-4xl font-semibold tracking-[-0.03em] text-[#1f1f1f] sm:text-5xl">
            Evidence should move people to action.
          </h2>
          <p class="mt-6 text-lg leading-8 text-[#454545]">
            We pair technical rigour with participation, contextual knowledge and clear communication. The result is evidence that teams can trust, understand and use.
          </p>
          <div class="mt-9 grid gap-5 sm:grid-cols-3">
            <div>
              <p class="text-3xl font-semibold text-[#ed681f]">10+</p>
              <p class="mt-1 text-sm font-semibold text-[#1f1f1f]">Countries served</p>
            </div>
            <div>
              <p class="text-3xl font-semibold text-[#ed681f]">50+</p>
              <p class="mt-1 text-sm font-semibold text-[#1f1f1f]">Organizations partnered</p>
            </div>
            <div>
              <p class="text-3xl font-semibold text-[#ed681f]">$2M+</p>
              <p class="mt-1 text-sm font-semibold text-[#1f1f1f]">Programmes evaluated</p>
            </div>
          </div>
        </div>
      </div>
    </section>
    """
  end

  def team(assigns) do
    ~H"""
    <section id="team" class="bg-[#ecdccf] py-20 lg:py-28">
      <div class="mx-auto grid max-w-container gap-12 px-5 lg:grid-cols-[0.8fr_1.2fr] lg:items-center lg:px-8">
        <img
          src="/images/insights_afrika/founder.jpg"
          alt="Deo Ochieng, founder of Insights Afrika Lab"
          loading="lazy"
          class="h-[560px] w-full rounded-[2.5rem] object-cover object-top"
        />
        <div>
          <.eyebrow>Our founder</.eyebrow>
          <blockquote class="mt-6 text-3xl font-semibold leading-tight tracking-[-0.02em] text-[#1f1f1f] sm:text-4xl">
            “Every insight should lead to measurable change.”
          </blockquote>
          <p class="mt-7 text-lg leading-8 text-[#454545]">
            At the heart of Insights Afrika Lab is a simple but bold idea: communities and organizations across the Global South deserve evidence systems built with them, not merely for them.
          </p>
          <p class="mt-8 font-bold text-[#1f1f1f]">Deo Ochieng</p>
          <p class="text-sm text-[#666666]">Founder, Insights Afrika Lab</p>
        </div>
      </div>
    </section>
    """
  end

  def call_to_action(assigns) do
    ~H"""
    <section class="bg-[#ed681f] py-16 text-white">
      <div class="mx-auto flex max-w-container flex-col justify-between gap-8 px-5 lg:flex-row lg:items-center lg:px-8">
        <h2 class="max-w-3xl text-4xl font-semibold leading-tight tracking-[-0.03em]">
          Ready to turn evidence into better decisions?
        </h2>
        <a
          href={"mailto:#{Brand.support_email()}"}
          class="shrink-0 rounded-full bg-white px-7 py-3.5 font-bold text-[#1f1f1f] transition hover:bg-[#1f1f1f] hover:text-white"
        >
          Start a conversation
        </a>
      </div>
    </section>
    """
  end

  def site_footer(assigns) do
    ~H"""
    <footer class="bg-[#1f1f1f] py-14 text-white">
      <div class="mx-auto grid max-w-container gap-10 px-5 sm:grid-cols-2 lg:grid-cols-[1.5fr_1fr_1fr] lg:px-8">
        <div>
          <img
            src="/images/insights_afrika/logo.svg"
            alt={Brand.name()}
            class="h-14 w-auto brightness-0 invert"
          />
          <p class="mt-5 max-w-sm leading-7 text-white/60">
            Global South-led monitoring, evaluation, research and learning for meaningful, measurable change.
          </p>
        </div>
        <div>
          <h2 class="text-sm font-bold uppercase tracking-widest text-[#ed681f]">Explore</h2>
          <div class="mt-5 grid gap-3 text-white/75">
            <a href="/#about">About us</a><a href="/#services">Services</a><a href="/courses">Courses</a><a href="/#team">Team</a>
          </div>
        </div>
        <div>
          <h2 class="text-sm font-bold uppercase tracking-widest text-[#ed681f]">Connect</h2>
          <a
            href={"mailto:#{Brand.support_email()}"}
            class="mt-5 block text-white/75 hover:text-white"
          >
            {Brand.support_email()}
          </a>
          <a href="/users/log_in" class="mt-3 block text-white/75 hover:text-white">Learner login</a>
        </div>
      </div>
      <div class="mx-auto mt-12 max-w-container border-t border-white/10 px-5 pt-6 text-sm text-white/45 lg:px-8">
        © {Date.utc_today().year} {Brand.name()}. All rights reserved.
      </div>
    </footer>
    """
  end

  attr :light, :boolean, default: false
  slot :inner_block, required: true

  defp eyebrow(assigns) do
    ~H"""
    <p class={[
      "flex items-center gap-3 text-xs font-bold uppercase tracking-[0.22em]",
      if(@light, do: "text-white", else: "text-[#1f1f1f]")
    ]}>
      <span class="h-2.5 w-2.5 rounded-full bg-[#ed681f]"></span>
      {render_slot(@inner_block)}
    </p>
    """
  end

  defp destination_path(%{role: :admin}), do: "/admin"
  defp destination_path(_user), do: "/dashboard"
  defp destination_label(%{role: :admin}), do: "Admin dashboard"
  defp destination_label(_user), do: "My dashboard"

  defp service_card_color("01"), do: "bg-[#d7daee]"
  defp service_card_color("02"), do: "bg-[#cacaca]"
  defp service_card_color("03"), do: "bg-[#f6ddcf]"
  defp service_card_color("04"), do: "bg-[#ddece5]"
end
