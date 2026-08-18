/**
 * Portfolio Data Configuration
 * All content, links, images, and project details for the Expense Tracker page.
 * Edit this file to customize your portfolio presentation.
 */

export const developerInfo = {
  name: "Alex Rivera", // Replace with your name or brand
  title: "Mobile & Full-Stack Developer",
  email: "alex.dev.contact@example.com",
  location: "Available Worldwide (Remote)",
  bio: "Specializing in Flutter cross-platform mobile apps, Firebase backend architecture, and clean user interfaces.",
  socials: {
    github: "https://github.com/your-username",
    linkedin: "https://linkedin.com/in/your-profile",
    upwork: "https://www.upwork.com/freelancers/~yourid",
    twitter: "https://twitter.com/your-handle",
  }
};

export const projectData = {
  title: "Expense Tracker",
  label: "FEATURED PROJECT",
  subtitle: "A modern mobile expense management application built with Flutter and Firebase.",
  shortDescription: "Expense Tracker is a mobile application designed to help users record, categorize, and manage their financial transactions with real-time analytics, budgeting, and secure cloud synchronization.",
  
  links: {
    github: "https://github.com/your-username/expense-tracker", // Editable GitHub URL
    liveDemo: "#", // Editable Live Demo URL
    appDownload: "#", // Editable App Download URL
  },

  heroImage: "/images/expense-tracker/hero.png",

  // Section 3: Project Information Grid
  infoGrid: [
    { label: "Project Type", value: "Mobile Application", icon: "Smartphone" },
    { label: "Platform", value: "Android / iOS", icon: "Layers" },
    { label: "Development", value: "Flutter & Dart", icon: "Code2" },
    { label: "Backend", value: "Firebase", icon: "Database" },
    { label: "Role", value: "Developer", icon: "UserCheck" },
    { label: "Status", value: "Completed", icon: "CheckCircle2" },
  ],

  // Section 4: Project Overview
  overview: {
    title: "Project Overview",
    paragraphs: [
      "Expense Tracker is a mobile application designed to help users record and manage their financial transactions seamlessly on both Android and iOS platforms.",
      "Users can track both debit and credit transactions, categorize spending, view transaction history, monitor budgets, and manage their financial information in real-time.",
      "The application utilizes Firebase for authentication and persistent cloud storage, paired with structured state management (Provider & ChangeNotifier) to keep the user interface responsive, reactive, and maintainable."
    ]
  },

  // Section 5: Key Features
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

  // Section 6: Technology Stack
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

  // Section 7: Application Showcase / Screenshots
  screenshots: [
    {
      id: 1,
      title: "Authentication Screen",
      caption: "Secure Firebase email authentication and account registration interface.",
      path: "/images/expense-tracker/login.png",
      tag: "Auth & Access"
    },
    {
      id: 2,
      title: "Home Dashboard",
      caption: "Main dashboard with real-time net balance, monthly income, and expense summary.",
      path: "/images/expense-tracker/home.png",
      tag: "Dashboard"
    },
    {
      id: 3,
      title: "Add Transaction",
      caption: "Streamlined entry form for logging debit/credit items with category tags.",
      path: "/images/expense-tracker/add-transaction.png",
      tag: "Input Form"
    },
    {
      id: 4,
      title: "Transaction History",
      caption: "Full transaction audit trail searchable by date, category, or payment type.",
      path: "/images/expense-tracker/history.png",
      tag: "Audit Trail"
    },
    {
      id: 5,
      title: "Budget Management",
      caption: "Target budget thresholds with progress bars showing active consumption.",
      path: "/images/expense-tracker/budget.png",
      tag: "Budgeting"
    },
    {
      id: 6,
      title: "Financial Charts",
      caption: "Visual breakdowns and category spending distribution charts.",
      path: "/images/expense-tracker/charts.png",
      tag: "Analytics"
    },
    {
      id: 7,
      title: "Digital Wallet",
      caption: "Wallet balance manager with transaction routing and payment integrations.",
      path: "/images/expense-tracker/wallet.png",
      tag: "Payment"
    },
    {
      id: 8,
      title: "User Profile",
      caption: "User profile settings, preferred currency selection, and account preferences.",
      path: "/images/expense-tracker/profile.png",
      tag: "Settings"
    }
  ],

  // Section 8: Technical Highlights
  technicalHighlights: [
    {
      title: "Firebase Integration",
      description: "Firebase Authentication handles secure sign-in and session persistence, while Firebase Realtime Database ensures real-time cloud data storage and seamless device synchronization.",
      badge: "Backend & Storage",
      icon: "CloudLightning"
    },
    {
      title: "State Management",
      description: "Utilized Provider and ChangeNotifier patterns to manage app-wide state cleanly, isolating business logic from UI widgets and guaranteeing instant UI re-renders.",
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

  // Section 9: Development Process Timeline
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

  // Section 10: Challenges & Solutions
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

  // Section 11: Results / Outcome
  outcome: {
    summary: "The result is a functional cross-platform expense management application that combines transaction tracking, budgeting, financial visualization, authentication, persistent data storage, and wallet functionality into a single mobile experience.",
    statistics: [
      { label: "User Satisfaction", value: "[Add project statistic here]", note: "Client metric placeholder" },
      { label: "Platforms Supported", value: "iOS & Android", note: "Flutter Cross-Platform" },
      { label: "Data Latency", value: "[Add project statistic here]", note: "Real-time Firebase sync" },
    ]
  }
};
