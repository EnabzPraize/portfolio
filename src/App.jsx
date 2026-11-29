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
import ChallengesSolutions from './components/ChallengesSolutions';
import ProjectOutcome from './components/ProjectOutcome';
import ProjectLinks from './components/ProjectLinks';
import FinalCTA from './components/FinalCTA';
import Footer from './components/Footer';
import { projects } from './data/portfolioData';

export default function App() {
  const [activeProjectId, setActiveProjectId] = useState("expense-tracker");

  const activeProject = projects.find(p => p.id === activeProjectId) || projects[0];

  return (
    <div className="min-h-screen bg-[#F2F1EC] text-[#14181F] antialiased font-sans">
      {/* 1. Masthead Navigation */}
      <Navbar />

      {/* Main Portfolio Content */}
      <main>
        {/* 2. Type-Led Hero Case Study Showcase */}
        <Hero project={activeProject} />

        {/* 3. Featured Projects Index Grid */}
        <ProjectsGrid 
          activeProjectId={activeProjectId} 
          onSelectProject={setActiveProjectId} 
        />

        {/* 4. Active Case Study Deep-Dive */}
        <div id="case-study" className="relative">
          
          {/* Editorial Chapter / Project Switcher Strip */}
          <div className="bg-[#FAF9F6] border-b border-[#DDD9CE] py-3.5 sticky top-[57px] z-30 shadow-[0_1px_2px_rgba(20,24,31,0.02)]">
            <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-center gap-2">
                <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium">
                  Chapter:
                </span>
                <span className="font-serif text-sm font-medium text-[#14181F]">
                  {activeProject.title}
                </span>
              </div>
              
              <div className="flex items-center gap-2 w-full sm:w-auto">
                {projects.map((proj) => {
                  const isActive = proj.id === activeProjectId;

                  return (
                    <button
                      key={proj.id}
                      onClick={() => setActiveProjectId(proj.id)}
                      className={`text-xs font-mono uppercase tracking-wider px-3.5 py-1.5 transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-[#0F5C4D] ${
                        isActive
                          ? 'bg-[#14181F] text-[#F2F1EC]'
                          : 'bg-transparent text-[#4B535E] hover:text-[#14181F] hover:bg-[#E8E6DF] border border-[#DDD9CE]'
                      }`}
                    >
                      {proj.title}
                    </button>
                  );
                })}
              </div>
            </div>
          </div>

          {/* Active Case Study Details */}
          <ProjectInfo project={activeProject} />
          <ProjectOverview project={activeProject} />
          <KeyFeatures project={activeProject} />
          <TechStack project={activeProject} />
          <AppShowcase project={activeProject} />
          <TechnicalHighlights project={activeProject} />
          <ChallengesSolutions project={activeProject} />
          <ProjectOutcome project={activeProject} />
          <ProjectLinks project={activeProject} />
        </div>

        {/* 5. Contact Invitation */}
        <FinalCTA />
      </main>

      {/* 6. Restrained Editorial Footer */}
      <Footer />
    </div>
  );
}
