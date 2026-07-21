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
        (text: "Saved approximately $220K annually by delivering a 99% F1 signature-detection model that replaced an LLM-based approach.", tags: ("core", "ml", "performance", "product")),
        (text: "Improved automated vehicle seat counting to 96% F1 by building a dual-head CNN with feature gating, reducing misrepresentation and legal risk from incorrect listings.", tags: ("core", "ml", "architecture", "product")),
        (text: "Owned the mission-critical Offers & Pricing pipeline powering CarMax's customer portal (instant offers and sticker pricing), delivering 99.9% uptime while handling hundreds of requests per second at peak.", tags: ("core", "backend", "product", "performance")),
        (text: "Delivered immediate business value by building a reusable LLM pipeline product (prompt-pluggable, auto-provisioned endpoints), designed to swap to a lower-cost CNN as solutions matured.", tags: ("core", "ml", "architecture", "backend")),
        (text: "Restarted and scaled the company Python Guild and coffee hours, creating a consistent venue for cross-team engineering knowledge sharing.", tags: ("core", "leadership", "product")),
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
      title: "Senior Software Engineer",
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
      degree: "Bachelor in Graphic Design",
      location: "",
      dates: "",
    ),
  ),
)
