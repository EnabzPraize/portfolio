import React, { useState } from 'react';
import Navbar from './components/Navbar';
import Hero from './components/Hero';
import ProjectsGrid from './components/ProjectsGrid';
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
import { projects } from './data/portfolioData';
import { Smartphone, Globe, Sparkles } from 'lucide-react';

export default function App() {
  const [activeProjectId, setActiveProjectId] = useState("expense-tracker");

  const activeProject = projects.find(p => p.id === activeProjectId) || projects[0];

  return (
    <div className="min-h-screen bg-slate-950 text-slate-100 selection:bg-indigo-500 selection:text-white font-sans antialiased">
      {/* 1. Navigation Bar */}
      <Navbar />

      {/* Main Portfolio Page Structure */}
      <main>
        {/* 2. Primary Hero Showcase */}
        <Hero project={activeProject} />

        {/* 3. Featured Projects Showcase Grid (Displays both Expense Tracker & Job Board Cards) */}
        <ProjectsGrid 
          activeProjectId={activeProjectId} 
          onSelectProject={setActiveProjectId} 
        />

        {/* 4. Active Case Study Deep-Dive Container */}
        <div id="case-study" className="relative pt-12">
          
          {/* Project Selector Tab Bar */}
          <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 mb-8">
            <div className="p-2 rounded-2xl bg-slate-900/90 border border-slate-800 backdrop-blur-md max-w-2xl mx-auto flex items-center justify-between gap-2 shadow-xl">
              <span className="text-xs font-mono text-slate-400 pl-3 hidden sm:inline-block">
                Case Study View:
              </span>
              
              <div className="flex items-center gap-2 w-full sm:w-auto">
                {projects.map((proj) => {
                  const isActive = proj.id === activeProjectId;
                  const isMobile = proj.category === "Mobile Application";

                  return (
                    <button
                      key={proj.id}
                      onClick={() => setActiveProjectId(proj.id)}
                      className={`flex-1 sm:flex-initial inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl font-medium text-xs transition-all ${
                        isActive
                          ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/30 font-semibold'
                          : 'text-slate-400 hover:text-white hover:bg-slate-800/80'
                      }`}
                    >
                      {isMobile ? <Smartphone className="w-3.5 h-3.5" /> : <Globe className="w-3.5 h-3.5" />}
                      <span className="truncate">{proj.title}</span>
                    </button>
                  );
                })}
              </div>
            </div>
          </div>

          {/* Active Case Study Details Sections */}
          <ProjectInfo project={activeProject} />
          <ProjectOverview project={activeProject} />
          <KeyFeatures project={activeProject} />
          <TechStack project={activeProject} />
          <AppShowcase project={activeProject} />
          <TechnicalHighlights project={activeProject} />
          <DevelopmentProcess project={activeProject} />
          <ChallengesSolutions project={activeProject} />
          <ProjectOutcome project={activeProject} />
          <ProjectLinks project={activeProject} />
        </div>

        {/* 5. Final Call To Action */}
        <FinalCTA />
      </main>

      {/* 6. Footer */}
      <Footer />
    </div>
  );
}
