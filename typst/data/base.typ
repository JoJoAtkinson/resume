#let base = (
  person: (
    name: "Joseph Bryon Atkinson",
    location: "Richmond, Penrose Dr.",
    email: "atjoseph@live.com",
    phone: "(540) 903-3617",
    linkedin: "https://www.linkedin.com/in/atjoseph/",
    github: "",
    website: "",
  ),

  experience: (
    (
      company: "CarMax",
      title: "AI & ML Senior Software Engineer",
      location: "Richmond, VA",
      dates: "Sep 2023 – Present",
      bullets: (
        (text: "Built a custom CNN seat-counting model with attention gating and validity scoring that improved classification accuracy from 88% (LLM baseline) to 98% across seat capacity categories (5-9 seats) on a held-out test set, with deterministic inference for production deployment.", tags: ("core", "ml", "architecture", "performance")),
        (text: "Reduced training time 66% (6h→2h) and inference cost 82% by optimizing model architecture and training pipeline, establishing a reusable CV pattern adopted for future projects.", tags: ("core", "ml", "performance", "architecture")),
        (text: "Shipped ML serving and routing framework with auto-generated endpoint configurations for LLM and CNN workloads, reducing repeated integration work and accelerating new model onboarding.", tags: ("core", "ml", "architecture", "backend")),
        (text: "Launched OfferWatch (June 2025; 1.6M enrolled, 22K MAU); led core service implementation and Core Pricing Systems (CPS) service bus integration testing, resolving a duplicate-message defect that prevented downstream data corruption.", tags: ("core", "backend", "product", "data")),
        (text: "Identified critical Out of Memory issue (Byte64 vs Multipart) for Digital Merch team and provided implementation guidance to CV team, demonstrating strong cross-functional technical expertise.", tags: ("ml", "leadership", "backend")),
        (text: "Created roadmap and led Azure ML PoC for model drift detection, establishing a scalable foundation without third-party tools and launching project kickoff.", tags: ("ml", "architecture", "data")),
        (text: "Modernized critical infrastructure for Core Processing Systems (CPS), improving performance by 8% and enhancing maintainability.", tags: ("infra", "performance", "backend")),
      ),
    ),
    (
      company: "Capital One",
      title: "Principal Software Engineer",
      location: "Richmond, VA",
      dates: "Jun 2022 – Sep 2023",
      bullets: (
        (text: "Led migration of the campaign management platform from EMR to AWS Glue serverless, reducing the project timeline by 25%.", tags: ("core", "data", "infra")),
        (text: "Mentored engineers in the technical development program (college grads), supporting promotions out of the program.", tags: ("core", "leadership")),
        (text: "Modernized the legacy Spark workflow management library, reducing the codebase by 58%.", tags: ("core", "data", "architecture")),
      ),
    ),
    (
      company: "Capital One",
      title: "Software Engineer",
      location: "Richmond, VA",
      dates: "Dec 2020 – Jun 2022",
      bullets: (
        (text: "Built a SQL parser to model and convert SQL from Snowflake to Spark SQL, reducing batch jobs by 50%.", tags: ("core", "data", "backend")),
        (text: "Researched Delta Lake optimization for complex joins on ~5TB across six datasets, boosting performance 800% and reducing runtime from 90 to 10 minutes.", tags: ("core", "data", "performance")),
        (text: "Led technical debt management in big data automation, slashing software engineering support tasks by 95%.", tags: ("core", "infra", "leadership")),
      ),
    ),
    (
      company: "American Nurses Association (ANA)",
      title: ".NET Full Stack Software Engineer",
      location: "Silver Spring, MD",
      dates: "Sep 2019 – Dec 2020",
      bullets: (
        (text: "Migrated ANA's flagship training application from in-house servers to Microsoft Azure, reducing operating costs by 50%.", tags: ("core", "infra", "backend")),
        (text: "Implemented Azure Pipelines to automate deployments, reducing manual risk and deployment time.", tags: ("core", "infra", "backend")),
        (text: "Conducted training sessions on Scrum/Agile methodologies, UML class diagramming, and development design patterns.", tags: ("core", "leadership")),
      ),
    ),
    (
      company: "Navy Surface Warfare Center (NSWC)",
      title: "Senior Full Stack Software Engineer",
      location: "Dahlgren, VA",
      dates: "Aug 2018 – Sep 2019",
      bullets: (
        (text: "Led a team of seven engineers developing risk management applications and supporting existing infrastructure (RMC contract).", tags: ("core", "leadership", "infra")),
        (text: "Modernized the risk management application by consolidating 50+ unique applications, improving UX, speeding feature delivery, and reducing help desk tickets.", tags: ("core", "architecture", "product")),
        (text: "Created a scripting language for rule-based alerts and a client-side query builder, enabling power users and first-tier support.", tags: ("core", "frontend", "product")),
      ),
    ),
    (
      company: "Navy Surface Warfare Center (NSWC)",
      title: "Software Engineer",
      location: "Dahlgren, VA",
      dates: "May 2009 – Jul 2018",
      bullets: (
        (text: "Implemented the Contract Data Requirement List (CDRL) application to track deliverables to Navy ships for the NSERC program.", tags: ("core", "product", "backend")),
        (text: "Developed the service desk ticket management application and migrated the legacy system to a new database architecture.", tags: ("core", "backend", "architecture")),
      ),
    ),
  ),

  projects: (),

  education: (
    (
      school: "The Pennsylvania State University",
      degree: "Master of Software Engineering (MSE) (GPA: 3.89/4.00)",
      location: "Harrisburg, PA",
      dates: "Jan 2017 – Dec 2018",
    ),
    (
      school: "The Art Institute of Washington",
      degree: "Bachelor of Fine Arts in Graphic Design",
      location: "",
      dates: "",
    ),
  ),
)
