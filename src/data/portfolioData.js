/**
 * Portfolio Data Configuration
 * All content, links, images, and project details for portfolio showcase.
 * Edit this file to add or customize project presentations.
 */

export const developerInfo = {
  name: "Enaburekhan Praise",
  tagline: "Software developer (web and mobile) and UI/UX designer.",
  title: "Flutter & React.js Developer | Firebase | UI/UX Designer",
  email: "enaburekhanpraise@gmail.com", 
  location: "Available Worldwide (Remote)",
  bio: "Specializing in Flutter cross-platform mobile applications, React.js web development, Firebase backend architecture, and clean user interfaces.",
  socials: {
    github: "https://github.com/EnabzPraize",
    linkedin: "https://www.linkedin.com/in/praise-enaburekhan-42a525301/",
    upwork: "", // Conditionally renders when populated
    twitter: "",
  }
};

export const aboutData = {
  photo: "/images/profile.jpg", // [PLACEHOLDER: Add your photo at public/images/profile.jpg and update this path]
  // photoNote: "/public/images/profile.jpeg",
  cvUrl: "/cv.pdf", // [PLACEHOLDER: Add your CV PDF to public/cv.pdf and set cvUrl to '/cv.pdf']
  cvNote: "[PLACEHOLDER: Add your CV PDF to public/cv.pdf and set cvUrl in portfolioData.js]",
  story: [
    "I am Enaburekhan Praise, a software developer working across web and mobile, and a UI/UX designer.",
    "I build cross-platform mobile applications with Flutter and Firebase, responsive web applications with React and Tailwind CSS, and interface prototypes in Figma.",
    "I enjoy building apps that are simple to use and solve real problems, from mobile apps like my Expense Tracker to web platforms like a remote job board for Nigerian developers. I'm now looking for a software developer or UI/UX design role where I can build and design products people actually use."
  ],
  skills: [
    {
      group: "Mobile Development",
      items: ["Flutter", "Dart", "Provider & ChangeNotifier", "Firebase Auth", "Firebase Realtime Database", "REST APIs"]
    },
    {
      group: "Web Development",
      items: ["React.js", "JavaScript", "Tailwind CSS", "HTML5 & CSS3", "Vite", "Responsive Layouts"]
    },
    {
      group: "UI/UX Design",
      items: ["Figma", "Wireframing", "Interactive Prototyping", "Design Systems", "User Flows", "Responsive UI"]
    },
    {
      group: "Tools & Workflow",
      items: ["Git", "GitHub", "Vercel", "VS Code", "Flutterwave Integration"]
    }
  ]
};

export const projects = [
  // -------------------------------------------------------------
  // PROJECT 1: EXPENSE TRACKER (MOBILE APPLICATION)
  // -------------------------------------------------------------
  {
    id: "expense-tracker",
    title: "Expense Tracker",
    label: "CASE STUDY 01 • MOBILE APPLICATION",
    category: "Mobile Application",
    role: "Mobile Developer & UI Designer (Solo Build)",
    problem: "Personal finance apps often bury basic debit/credit entry behind multi-step forms or fail to keep local screen state in sync with cloud storage across nested tabs. Users needed a structured mobile app to record income and expenses, enforce category budgets, and view spending charts with persistent Firebase sync.",
    whatILearned: "Structuring shared state with Provider and ChangeNotifier prevented state desynchronization between the dashboard, transaction ledger, and budget screens. Designing a unified transaction schema for debit, credit, and wallet transfers kept Firebase Realtime Database queries clean and predictable.",
    subtitle: "A mobile expense management application built with Flutter and Firebase.",
    shortDescription: "A completed Flutter mobile application developed to provide users with a structured way to track income, expenses, budgets, transactions, and personal financial activity.",
    
    links: {
      github: "https://github.com/EnabzPraize/expense-tracker-app.git",
      liveDemo: "",
      figma: "",
    },

    heroImage: "/images/expense-tracker/hero1.png",
    heroObjectFit: "contain",

    // Project Information Grid
    infoGrid: [
      { label: "Project Type", value: "Mobile Application", icon: "Smartphone" },
      { label: "Target Users", value: "Personal Finance", icon: "UserCheck" },
      { label: "Platform", value: "Android / iOS", icon: "Layers" },
      { label: "Development", value: "Flutter & Dart", icon: "Code2" },
      { label: "Backend", value: "Firebase", icon: "Database" },
      { label: "Status", value: "Completed Project", icon: "CheckCircle2" },
    ],

    // Project Overview
    overview: {
      title: "Project Overview",
      paragraphs: [
        "Expense Tracker is a completed Flutter mobile application developed to provide users with a structured way to track income, expenses, budgets, transactions, and personal financial activity.",
        "Users can track both debit and credit transactions, categorize spending, view transaction history, monitor budgets, and manage their financial information efficiently.",
        "The application utilizes Firebase for authentication and persistent cloud storage, paired with structured state management (Provider & ChangeNotifier) to keep the user interface responsive, reactive, and maintainable."
      ]
    },

    // Key Features
    features: [
      {
        id: "auth",
        title: "Secure Authentication",
        description: "User registration, login, and session persistence implemented using Firebase Authentication.",
        icon: "ShieldCheck"
      },
      {
        id: "tracking",
        title: "Expense & Income Tracking",
        description: "Users can record both debit (expenses) and credit (income) transactions with custom metadata.",
        icon: "TrendingUp"
      },
      {
        id: "management",
        title: "Transaction Management",
        description: "Complete CRUD capability allowing users to add, edit, delete, categorize, and inspect details.",
        icon: "ListFilter"
      },
      {
        id: "history",
        title: "Transaction History",
        description: "Browse comprehensive transaction logs with multi-parameter filtering and date range selection.",
        icon: "History"
      },
      {
        id: "budget",
        title: "Budget Management",
        description: "Set custom category spending limits, monitor budgets, and receive visual over-budget indicators.",
        icon: "PieChart"
      },
      {
        id: "visualization",
        title: "Financial Visualization",
        description: "Interactive visual charts and financial summaries helping users analyze spending patterns.",
        icon: "BarChart3"
      },
      {
        id: "wallet",
        title: "Wallet",
        description: "Dedicated wallet feature enabling balance tracking, digital funds organization, and quick transfers.",
        icon: "Wallet"
      },
      {
        id: "firebase",
        title: "Firebase Integration",
        description: "User profiles and real-time transaction records safely stored with Firebase Realtime Database.",
        icon: "Cloud"
      },
      {
        id: "state",
        title: "State Management",
        description: "Architecture powered by Provider and ChangeNotifier for reactive UI updates across screens.",
        icon: "Cpu"
      }
    ],

    // Technology Stack
    techStack: [
      { name: "Flutter", category: "Framework", desc: "Cross-Platform UI" },
      { name: "Dart", category: "Language", desc: "Core Programming" },
      { name: "Firebase Authentication", category: "Auth & Security", desc: "User Accounts" },
      { name: "Firebase Realtime Database", category: "Backend", desc: "Real-time Cloud Sync" },
      { name: "Provider", category: "Architecture", desc: "State Management" },
      { name: "REST APIs", category: "Networking", desc: "External Integration" },
      { name: "Flutterwave", category: "Payment", desc: "Wallet Services" },
      { name: "Git", category: "VCS", desc: "Version Control" },
      { name: "GitHub", category: "Repository", desc: "Code Hosting" }
    ],

    // Application Showcase / Screenshots
    screenshots: [
      {
        id: 1,
        title: "Authentication Screen",
        caption: "Secure Firebase email authentication and account registration interface.",
        path: "/images/expense-tracker/Sign up.jpeg",
        tag: "Auth & Access"
      },
      {
        id: 2,
        title: "Home Dashboard",
        caption: "Main dashboard showcasing real-time balance, recent transactions, and quick action shortcuts.",
        path: "/images/expense-tracker/Dashboard.jpeg",
        tag: "Dashboard"
      },
      {
        id: 3,
        title: "Add Transaction",
        caption: "Streamlined entry form for logging debit/credit items with category tags.",
        path: "/images/expense-tracker/Add Transaction.jpeg",
        tag: "Input Form"
      },
      {
        id: 4,
        title: "Transaction History",
        caption: "Full transaction audit trail searchable by date, category, or payment type.",
        path: "/images/expense-tracker/Transaction.jpeg",
        tag: "Audit Trail"
      },
      {
        id: 5,
        title: "Budget Management",
        caption: "Target budget thresholds with progress bars showing active consumption.",
        path: "/images/expense-tracker/Budget.jpeg",
        tag: "Budgeting"
      },
      {
        id: 6,
        title: "Financial Charts",
        caption: "Visual breakdowns and category spending distribution charts.",
        path: "/images/expense-tracker/Analytics.jpeg",
        tag: "Analytics"
      },
      {
        id: 7,
        title: "Digital Wallet & Savings",
        caption: "Wallet balance manager with savings goals and transaction routing.",
        path: "/images/expense-tracker/Savings.jpeg",
        tag: "Payment"
      },
      {
        id: 8,
        title: "User Profile & Settings",
        caption: "User profile settings, preferred currency selection, and account preferences.",
        path: "/images/expense-tracker/Settings.jpeg",
        tag: "Settings"
      }
    ],

    // Technical Highlights
    technicalHighlights: [
      {
        title: "Firebase Integration",
        description: "Firebase Authentication handles secure sign-in and session persistence, while Firebase Realtime Database ensures real-time cloud data storage and device synchronization.",
        badge: "Backend & Storage",
        icon: "CloudLightning"
      },
      {
        title: "State Management",
        description: "Utilized Provider and ChangeNotifier patterns to manage app-wide state cleanly, isolating business logic from UI widgets and guaranteeing reactive UI re-renders.",
        badge: "Architecture",
        icon: "Workflow"
      },
      {
        title: "CRUD Operations",
        description: "Engineered robust Create, Read, Update, and Delete data flows for financial records, handling edge cases such as empty states, network latency, and data validation.",
        badge: "Data Processing",
        icon: "DatabaseBackup"
      },
      {
        title: "API Integration",
        description: "Integrated RESTful APIs where required for fetching exchange rates, category presets, and third-party utility services.",
        badge: "Networking",
        icon: "Globe"
      },
      {
        title: "Payment / Wallet Integration",
        description: "Incorporated Flutterwave payment gateway functionality to support digital wallet top-ups and financial transaction processing.",
        badge: "Fintech",
        icon: "CreditCard"
      }
    ],

    // Development Process Timeline
    processSteps: [
      {
        step: "01",
        title: "Planning",
        description: "Defined the application's core requirements, feature scope, database schema, and mobile user flow."
      },
      {
        step: "02",
        title: "UI Development",
        description: "Designed and implemented responsive mobile screens using Flutter's widget tree and custom styling."
      },
      {
        step: "03",
        title: "Backend Integration",
        description: "Connected Firebase Authentication and Realtime Database services with secure security rules."
      },
      {
        step: "04",
        title: "Feature Development",
        description: "Implemented transaction CRUD, budgeting limits, wallet balance calculation, and financial charts."
      },
      {
        step: "05",
        title: "Testing & Refinement",
        description: "Tested on physical devices, resolved UI edge cases, optimized state listeners, and refined overall UX."
      }
    ],

    // Challenges & Solutions
    challenges: [
      {
        id: 1,
        challengeTitle: "Managing application state across multiple screens",
        challengeDesc: "Passing transaction changes, budget updates, and user profile data across nested screen hierarchies risked state desynchronization.",
        solutionTitle: "Provider & ChangeNotifier Pattern",
        solutionDesc: "Implemented Provider and ChangeNotifier to manage shared application state centrally, ensuring UI components re-render automatically when transaction data changes."
      },
      {
        id: 2,
        challengeTitle: "Persistent user and transaction data",
        challengeDesc: "Ensuring user transaction logs remain accessible, private, and persisted securely between mobile app sessions.",
        solutionTitle: "Firebase Realtime Database",
        solutionDesc: "Integrated Firebase Cloud services to securely authenticate users and store structured JSON nodes for every user transaction."
      },
      {
        id: 3,
        challengeTitle: "Managing multiple transaction types",
        challengeDesc: "Structuring database payloads to accurately support debit, credit, wallet transfers, and category filters without clutter.",
        solutionTitle: "Unified Transaction Schema",
        solutionDesc: "Designed a clean transaction data model supporting both debit and credit attributes while maintaining distinct category tags and audit timestamps."
      }
    ],

    // Results / Outcome
    outcome: {
      title: "Project Outcome",
      statusBadge: "Completed Application Project",
      summary: "A completed Flutter mobile application developed to provide users with a structured way to track income, expenses, budgets, transactions, and personal financial activity. It combines transaction tracking, budgeting, financial visualization, authentication, persistent data storage, and wallet functionality into a single mobile experience.",
      details: [
        { label: "Project Status", value: "Completed Project", note: "Mobile Case Study" },
        { label: "Platform Focus", value: "Android & iOS", note: "Flutter Cross-Platform" },
        { label: "Architecture", value: "Provider & Firebase", note: "Reactive State & Cloud Storage" },
      ]
    }
  },

  // -------------------------------------------------------------
  // PROJECT 2: REMOTE NIGERIAN DEVELOPER JOB BOARD (WEB APPLICATION)
  // -------------------------------------------------------------
  {
    id: "job-board",
    title: "Remote Nigerian Developer Job Board",
    label: "CASE STUDY 02 • WEB APPLICATION",
    category: "Web Application",
    role: "Frontend Developer & UI Designer",
    problem: "Nigerian software developers searching for remote roles often have to sift through global job boards that either exclude their region or bury tech-stack filters. The goal was to build a focused, fast-filtering job board tailored to remote opportunities accessible from Nigeria.",
    whatILearned: "Building multi-parameter search and filter controls in React taught me how to keep filter state predictable across desktop sidebars and mobile filter drawers without duplicating UI logic.",
    subtitle: "A web platform designed to help Nigerian developers discover and explore remote job opportunities in software development and technology.",
    shortDescription: "The Remote Nigerian Developer Job Board is a web application created to make it easier for Nigerian software developers and technology professionals to discover remote job opportunities. The platform provides a focused environment for browsing relevant opportunities and connecting developers with remote roles.",
    
    links: {
      github: "https://github.com/EnabzPraize/devremote-ng.git",
      liveDemo: "https://devremote-ng-ruddy.vercel.app/",
      figma: "",
    },

    heroImage: "/images/job-board/hero.png",
    heroObjectFit: "cover",

    // Project Information Grid
    infoGrid: [
      { label: "Project Type", value: "Web Application", icon: "Globe" },
      { label: "Target Users", value: "Nigerian Developers", icon: "UserCheck" },
      { label: "Platform", value: "Web", icon: "Layers" },
      { label: "Development", value: "React & Tailwind CSS", icon: "Code2" },
      { label: "Role", value: "Developer", icon: "CheckCircle2" },
      { label: "Status", value: "Completed", icon: "CheckCircle2" },
    ],

    // Project Overview
    overview: {
      title: "Project Overview",
      paragraphs: [
        "The Remote Nigerian Developer Job Board is a web application created to make it easier for Nigerian software developers and technology professionals to discover remote job opportunities.",
        "The platform provides a focused environment for browsing relevant opportunities, filtering software engineering roles by tech stack, and connecting developers with remote positions from international and remote-first companies.",
        "Engineered with a modern component-based architecture in React and styled with Tailwind CSS, the platform delivers a fast, accessible, and intuitive job search experience optimized for desktop, tablet, and mobile browsers."
      ]
    },

    // Key Features
    features: [
      {
        id: "discovery",
        title: "Job Discovery",
        description: "Allows developers to browse available remote technology and software-development opportunities efficiently.",
        icon: "Briefcase"
      },
      {
        id: "search",
        title: "Job Search",
        description: "Users can search for relevant job opportunities using tech stack keywords, job titles, or company names.",
        icon: "Search"
      },
      {
        id: "filtering",
        title: "Job Filtering",
        description: "Enables users to narrow down opportunities based on criteria such as experience level, job type, and salary range.",
        icon: "ListFilter"
      },
      {
        id: "details",
        title: "Job Details",
        description: "Each opportunity features a dedicated detail area displaying full job specs, requirements, and application procedures.",
        icon: "FileText"
      },
      {
        id: "focused",
        title: "Developer-Focused Listings",
        description: "The platform is specifically curated around tech opportunities relevant and accessible to Nigerian developers.",
        icon: "Code2"
      },
      {
        id: "responsive",
        title: "Responsive Interface",
        description: "Built with a responsive multi-column layout adapting across mobile, tablet, and desktop viewports.",
        icon: "Smartphone"
      }
    ],

    // Technology Stack
    techStack: [
      { name: "React.js", category: "Frontend", desc: "UI Library & Component Architecture" },
      { name: "Tailwind CSS", category: "Styling", desc: "Utility-First CSS Framework" },
      { name: "JavaScript", category: "Language", desc: "Core Application Logic" },
      { name: "Vite", category: "Build Tool", desc: "Fast Development & Bundling" },
      { name: "Vercel", category: "Deployment", desc: "Continuous Web Hosting" },
      { name: "Git", category: "VCS", desc: "Version Control" },
      { name: "GitHub", category: "Repository", desc: "Code Repository" }
    ],

    // Screenshots Gallery
    screenshots: [
      {
        id: 1,
        title: "Hero Landing Overview",
        caption: "Main job board landing section featuring search bar and category highlights.",
        path: "/images/job-board/hero.png",
        tag: "Landing Page"
      },
      {
        id: 2,
        title: "Home Dashboard",
        caption: "Featured remote job cards, recent postings, and developer resources.",
        path: "/images/job-board/home.png",
        tag: "Dashboard"
      },
      {
        id: 3,
        title: "Job Listings Feed",
        caption: "Comprehensive feed of remote software development positions.",
        path: "/images/job-board/jobs.png",
        tag: "Listings"
      },
      {
        id: 4,
        title: "About Platform",
        caption: "About section outlining the mission and platform details for Nigerian developers.",
        path: "/images/job-board/about.png",
        tag: "About UI"
      },
      {
        id: 5,
        title: "Job Position Details",
        caption: "Full job specification view outlining requirements, perks, and apply link.",
        path: "/images/job-board/job-details.png",
        tag: "Job Details"
      },
      {
        id: 6,
        title: "Multi-Filter Controls",
        caption: "Filter panel for refining jobs by seniority, contract type, and tech domain.",
        path: "/images/job-board/filters.png",
        tag: "Filters"
      },
      {
        id: 7,
        title: "Mobile Interface",
        caption: "Responsive mobile viewport demonstrating navigation and quick job bookmarking.",
        path: "/images/job-board/mobile.png",
        tag: "Mobile View"
      }
    ],

    // Technical Highlights
    technicalHighlights: [
      {
        title: "Responsive UI",
        description: "Implemented a fluid layout using Tailwind CSS breakpoint utilities, ensuring high usability across desktop, tablet, and mobile screens.",
        badge: "Frontend UI",
        icon: "Smartphone"
      },
      {
        title: "Search & Filtering",
        description: "Engineered search and multi-parameter filtering logic allowing users to discover relevant software engineering roles instantaneously.",
        badge: "User Experience",
        icon: "Workflow"
      },
      {
        title: "Component-Based Architecture",
        description: "Structured the application into modular React components for listing items, search bars, filter drawers, and detail modals.",
        badge: "Architecture",
        icon: "Cpu"
      },
      {
        title: "Data Handling",
        description: "Structured job listing records with client-side keyword search, category filtering, and instant state updates.",
        badge: "Data Layer",
        icon: "DatabaseBackup"
      }
    ],

    // Development Process Timeline
    processSteps: [
      {
        step: "01",
        title: "Planning",
        description: "Defined the target users, core requirements, and job discovery workflow for Nigerian software developers."
      },
      {
        step: "02",
        title: "UI Development",
        description: "Designed and implemented the responsive web user interface using React.js and Tailwind CSS."
      },
      {
        step: "03",
        title: "Feature Development",
        description: "Implemented job browsing feeds, instant keyword search, category filtering, and detailed job views."
      },
      {
        step: "04",
        title: "Testing & Refinement",
        description: "Tested cross-device responsiveness, search interaction speed, and refined overall platform UX."
      }
    ],

    // Challenges & Solutions
    challenges: [
      {
        id: 1,
        challengeTitle: "Making a large number of job opportunities easy to browse",
        challengeDesc: "Displaying multiple remote job postings without overwhelming users required clear visual hierarchy and fast retrieval.",
        solutionTitle: "Search & Filter Architecture",
        solutionDesc: "Designed a clear listing structure with instant search and filtering functionality to make relevant opportunities easier to discover."
      },
      {
        id: 2,
        challengeTitle: "Creating a responsive experience across all screen sizes",
        challengeDesc: "Ensuring complex job filter sidebars and detail views render comfortably on both small mobile screens and widescreen monitors.",
        solutionTitle: "Tailwind Grid & Flexbox Utility Design",
        solutionDesc: "Used responsive layouts and Tailwind CSS utilities to ensure the interface adapts fluidly across desktop, tablet, and mobile devices."
      }
    ],

    // Results / Outcome
    outcome: {
      title: "Project Outcome",
      statusBadge: "Completed Web Project",
      summary: "A completed web application designed to connect Nigerian developers with remote software development roles through intuitive search, clean category filtering, and responsive interface design.",
      details: [
        { label: "Project Status", value: "Completed Project", note: "Web Portfolio Case Study" },
        { label: "Target Audience", value: "Nigerian Developers", note: "Remote Job Seekers" },
        { label: "Tech Stack", value: "React & Tailwind CSS", note: "Component Architecture" }
      ]
    }
  },

  // -------------------------------------------------------------
  // PROJECT 3: HR ONBOARDING PORTAL (UI/UX PROTOTYPE)
  // -------------------------------------------------------------
  {
    id: "hr-onboarding-portal",
    title: "HR Onboarding Portal",
    label: "CASE STUDY 03 • UI/UX DESIGN",
    category: "UI/UX Design",
    role: "UI/UX Designer — Employee & HR Dashboard Flows",
    problem: "New hires can feel lost in their first weeks, and HR can't easily see who is stuck.",
    whatILearned: "Locked modules and a progress bar keep new hires on track. The certificate and the \"HR notified\" message give a clear ending. HR gets one place to track people and send reminders.",
    subtitle: "An interactive onboarding portal prototype for new employees and the HR team that onboards them.",
    shortDescription: "Designed for new employees and the HR team that onboards them. Includes an employee learning path with locked modules, video lessons with notes, and a completion certificate, alongside an HR dashboard with completion numbers, reminders, a programme builder, and a 5-step company setup.",

    links: {
      figma: "https://www.figma.com/design/d6uaCB8sEF8O6GE9jagK3N/HR-Onboarding-Prototype?node-id=51-2&p=f&t=FilUBBr5VnRNrPu9-0",
      liveDemo: "",
      github: "",
    },

    heroImage: "/images/hr-design/hr-onboarding-cover.png",
    heroObjectFit: "cover",

    infoGrid: [
      { label: "Project Type", value: "UI/UX Prototype", icon: "Layers" },
      { label: "Target Users", value: "New Hires & HR Teams", icon: "UserCheck" },
      { label: "Platform", value: "Web Dashboard", icon: "Globe" },
      { label: "Design Tool", value: "Figma", icon: "Code2" },
      { label: "Deliverable", value: "Interactive Prototype", icon: "CheckCircle2" },
      { label: "Status", value: "Completed Prototype", icon: "CheckCircle2" },
    ],

    overview: {
      title: "What I Designed",
      paragraphs: [
        "Who it's for: New employees, and the HR team that onboards them.",
        "Employee side: A step-by-step learning path with a progress bar, locked modules, video lessons with notes, and a completion certificate.",
        "HR side: A dashboard with completion numbers, an employee list with reminders, a programme builder, and a 5-step company setup."
      ]
    },

    techStack: [
      { name: "Figma", category: "Design", desc: "UI Design & Interactive Prototyping" },
      { name: "Design System", category: "Architecture", desc: "Reusable Components & Tokens" },
      { name: "User Flows", category: "UX", desc: "Employee & HR Onboarding Journeys" },
      { name: "Wireframing", category: "UX", desc: "Low-to-High Fidelity Layouts" },
    ],

    screenshots: [
      {
        id: 1,
        title: "Employee Learning Path",
        caption: "Step-by-step learning path with a progress bar and locked modules to keep new hires on track.",
        path: "/images/hr-design/hr-onboarding-cover.png",
        tag: "Employee Side"
      },
      {
        id: 2,
        title: "Video Lessons & Notes",
        caption: "Focused lesson view pairing onboarding videos with structured notes before unlocking the next module.",
        path: "/images/hr-design/hr-onboarding-2.png",
        tag: "Employee Side"
      },
      {
        id: 3,
        title: "Completion Certificate",
        caption: "Clear onboarding finish state displaying the completion certificate and an \"HR notified\" confirmation.",
        path: "/images/hr-design/hr-onboarding-3.png",
        tag: "Employee Side"
      },
      {
        id: 4,
        title: "HR Dashboard & Reminders",
        caption: "HR overview showing completion numbers, employee progress list, and direct reminder actions.",
        path: "/images/hr-design/hr-onboarding-4.png",
        tag: "HR Side"
      },
      {
        id: 5,
        title: "Programme Builder & 5-Step Setup",
        caption: "Tools for HR teams to build onboarding programmes and configure company details in five guided steps.",
        path: "/images/hr-design/hr-onboarding-5.png",
        tag: "HR Side"
      }
    ],

    designNote: "Locked modules and a progress bar keep new hires on track. The certificate and the \"HR notified\" message give a clear ending. HR gets one place to track people and send reminders.",
  },

  // -------------------------------------------------------------
  // PROJECT 4: SCHOOL WEBSITE PROTOTYPE (UI/UX PROTOTYPE)
  // -------------------------------------------------------------
  {
    id: "school-website-prototype",
    title: "School Website Prototype",
    label: "CASE STUDY 04 • UI/UX DESIGN",
    category: "UI/UX Design",
    role: "UI/UX Designer — Information Architecture, Web & Dashboard Flows",
    problem: "Parents and prospective students struggle to find admissions dates, fees, and academic details on cluttered school websites, while school staff lack a clear dashboard to manage inquiries and announcements.",
    whatILearned: "Structuring the navigation around parent, student, and admissions paths cuts down search friction. Grouping key calendar dates, department cards, and a direct inquiry form makes the experience predictable on both desktop and mobile.",
    subtitle: "A responsive school website and portal prototype for prospective parents, students, and school administrators.",
    shortDescription: "Designed for prospective parents, students, and school administrators. Features a clear admissions homepage, academic programme directory, mobile inquiry flow, and an admin overview for announcements and applications.",

    links: {
      figma: "/404",
      liveDemo: "",
      github: "",
    },

    heroImage: "/images/sd-design/school-home.jpeg",
    heroObjectFit: "cover",

    infoGrid: [
      { label: "Project Type", value: "UI/UX Prototype", icon: "Layers" },
      { label: "Target Users", value: "Parents, Students & Staff", icon: "UserCheck" },
      { label: "Platform", value: "Responsive Web", icon: "Globe" },
      { label: "Design Tool", value: "Figma", icon: "Code2" },
      { label: "Deliverable", value: "Web & Mobile Screens", icon: "Smartphone" },
      { label: "Status", value: "Completed Prototype", icon: "CheckCircle2" },
    ],

    overview: {
      title: "What I Designed",
      paragraphs: [
        "Who it's for: Prospective parents, students, and the school administration team.",
        "Public site side: A clear admissions homepage, academic department directory, term calendar highlights, and a step-by-step parent inquiry form.",
        "Admin side: A structured dashboard view for posting campus announcements, reviewing admissions inquiries, and updating key term dates."
      ]
    },

    techStack: [
      { name: "Figma", category: "Design", desc: "Responsive Web & Mobile Screens" },
      { name: "Information Architecture", category: "UX", desc: "Navigation & Sitemap" },
      { name: "Typography & Grid", category: "Visual", desc: "Editorial Layout System" },
      { name: "Interactive Flows", category: "Prototyping", desc: "Admissions & Inquiry Flow" },
    ],

    screenshots: [
      {
        id: 1,
        title: "Home Screen",
        caption: "The welcoming landing page and first screen visitors see, introducing the school portal and guiding users to sign up or log in.",
        path: "/images/sd-design/school-home.jpeg",
        tag: "Welcome Page"
      },
      {
        id: 2,
        title: "Sign Up Screen",
        caption: "Account registration screen allowing new students and teachers to create their profiles and choose their role.",
        path: "/images/sd-design/school-signup.jpeg",
        tag: "Authentication"
      },
      {
        id: 3,
        title: "Student Dashboard",
        caption: "Dedicated student workspace displaying enrolled courses, upcoming assignments, class schedules, and grade progress.",
        path: "/images/sd-design/school-student-dashboard.jpeg",
        tag: "Student Side"
      },
      {
        id: 4,
        title: "Teacher's Dashboard",
        caption: "Instructor control panel for managing classes, tracking student attendance and submissions, and posting announcements.",
        path: "/images/sd-design/school-teacher-dashboard.jpeg",
        tag: "Teacher Side"
      }
    ],

    designNote: "Grouping navigation around admissions, academics, and parent inquiries keeps key dates and actions within two clicks on both desktop and mobile.",
  }
];

// Default exported active project for direct imports
export const projectData = projects[0];
