import React from 'react';
import Navbar from './components/Navbar';
import Hero from './components/Hero';
import ProjectInfo from './components/ProjectInfo';
import ProjectOverview from './components/ProjectOverview';
import KeyFeatures from './components/KeyFeatures';
import TechStack from './components/TechStack';
import AppShowcase from './components/AppShowcase';
import TechnicalHighlights from './components/TechnicalHighlights';
import DevelopmentProcess from './components/DevelopmentProcess';
import ChallengesSolutions from './components/ChallengesSolutions';
import ProjectOutcome from './components/ProjectOutcome';
import ProjectLinks from './components/ProjectLinks';
import FinalCTA from './components/FinalCTA';
import Footer from './components/Footer';

export default function App() {
  return (
    <div className="min-h-screen bg-slate-950 text-slate-100 selection:bg-indigo-500 selection:text-white font-sans antialiased">
      {/* 1. Navigation Bar */}
      <Navbar />

      {/* Main Showcase Page Structure */}
      <main>
        {/* 2. Hero Section */}
        <Hero />

        {/* 3. Project Information Bar */}
        <ProjectInfo />

        {/* 4. Project Overview */}
        <ProjectOverview />

        {/* 5. Key Features */}
        <KeyFeatures />

        {/* 6. Technology Stack */}
        <TechStack />

        {/* 7. Application Showcase / Screenshots */}
        <AppShowcase />

        {/* 8. Technical Highlights */}
        <TechnicalHighlights />

        {/* 9. Development Process Timeline */}
        <DevelopmentProcess />

        {/* 10. Challenges & Solutions */}
        <ChallengesSolutions />

        {/* 11. Results / Outcome */}
        <ProjectOutcome />

        {/* 12. Project Links */}
        <ProjectLinks />

        {/* 13. Final Call To Action */}
        <FinalCTA />
      </main>

      {/* 14. Footer */}
      <Footer />
    </div>
  );
}
