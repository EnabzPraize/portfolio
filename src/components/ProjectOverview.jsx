import React from 'react';
import { projects } from '../data/portfolioData';

export default function ProjectOverview({ project = projects[0] }) {
  return (
    <section id="overview" className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Heading */}
        <div className="text-left mb-10 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 01 • Context & Objectives
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            {project.overview.title}
          </h2>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-12 gap-10 lg:gap-14 text-left items-start">
          
          {/* Main Editorial Text Column (8 cols) - Max ~65ch line length */}
          <div className="lg:col-span-8 space-y-6">
            {project.overview.paragraphs.map((paragraph, idx) => (
              <p 
                key={idx} 
                className={`text-[#4B535E] max-w-[65ch] leading-relaxed ${
                  idx === 0 
                    ? 'text-lg sm:text-xl text-[#14181F] font-normal' 
                    : 'text-base sm:text-lg'
                }`}
              >
                {paragraph}
              </p>
            ))}

            {/* Core Implementation Requirements Checklist */}
            <div className="pt-6 border-t border-[#DDD9CE]">
              <h3 className="text-xs font-mono uppercase tracking-wider text-[#76808D] mb-4">
                Core Engineering Criteria
              </h3>
              <ul className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-sm text-[#14181F]">
                <li className="flex items-baseline gap-2.5">
                  <span className="text-[#0F5C4D] font-mono text-xs font-semibold">•</span>
                  <span>Component-isolated state and screen hierarchy</span>
                </li>
                <li className="flex items-baseline gap-2.5">
                  <span className="text-[#0F5C4D] font-mono text-xs font-semibold">•</span>
                  <span>Cross-device responsive layout without overflows</span>
                </li>
                <li className="flex items-baseline gap-2.5">
                  <span className="text-[#0F5C4D] font-mono text-xs font-semibold">•</span>
                  <span>Deterministic transaction entry and validation</span>
                </li>
                <li className="flex items-baseline gap-2.5">
                  <span className="text-[#0F5C4D] font-mono text-xs font-semibold">•</span>
                  <span>Persistent cloud records with low-latency sync</span>
                </li>
              </ul>
            </div>
          </div>

          {/* Side Margin Note Column (4 cols) */}
          <aside className="lg:col-span-4 bg-[#FAF9F6] border-l-2 border-[#0F5C4D] p-6 text-left space-y-4">
            <h3 className="font-serif text-lg font-medium text-[#14181F]">
              Engineering Discipline
            </h3>
            <p className="text-xs sm:text-sm text-[#4B535E] leading-relaxed">
              Structured with clean separation between UI widgets and data models. State changes trigger targeted widget updates rather than costly full-tree rebuilds.
            </p>

            <div className="pt-4 border-t border-[#DDD9CE] space-y-2">
              <span className="text-[10px] font-mono uppercase tracking-wider text-[#76808D] block">
                Target User Profile
              </span>
              <p className="text-xs font-mono text-[#14181F]">
                {project.infoGrid.find(i => i.label === "Target Users")?.value || "Personal Finance"}
              </p>
            </div>
          </aside>

        </div>

      </div>
    </section>
  );
}
