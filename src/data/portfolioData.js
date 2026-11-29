/**
 * Portfolio Data Configuration
 * All content, links, images, and project details for portfolio showcase.
 * Edit this file to add or customize project presentations.
 */

export const developerInfo = {
  name: "Enaburekhan Praise",
  title: "Flutter & React.js Developer | Firebase",
  email: "enaburekhanpraise@gmail.com", 
  location: "Available Worldwide (Remote)",
  bio: "Specializing in Flutter cross-platform mobile applications, React.js web development, Firebase backend architecture, and clean user interfaces.",
  socials: {
    github: "https://github.com/EnabzPraize",
    // linkedin: "https://linkedin.com/in/your-profile",
    upwork: "", // Conditionally renders when populated
    twitter: "",
  }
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
    subtitle: "A mobile expense management application built with Flutter and Firebase.",
    shortDescription: "A completed Flutter mobile application developed to provide users with a structured way to track income, expenses, budgets, transactions, and personal financial activity.",
    
    links: {
      github: "https://github.com/EnabzPraize/expense-tracker-app.git",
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
    subtitle: "A web platform designed to help Nigerian developers discover and explore remote job opportunities in software development and technology.",
    shortDescription: "The Remote Nigerian Developer Job Board is a web application created to make it easier for Nigerian software developers and technology professionals to discover remote job opportunities. The platform provides a focused environment for browsing relevant opportunities and connecting developers with remote roles.",
    
    links: {
      github: "https://github.com/EnabzPraize/devremote-ng.git", // Editable placeholder link
      liveDemo: "https://devremote-ng-ruddy.vercel.app/", // Editable placeholder link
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
      { name: "[Backend / Database]", category: "Backend", desc: "Editable Backend Placeholder" },
      { name: "[API / External Services]", category: "Networking", desc: "Editable API Placeholder" },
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
        description: "[Describe how job listing data is retrieved and managed]",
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
  }
];

// Default exported active project for direct imports
export const projectData = projects[0];
