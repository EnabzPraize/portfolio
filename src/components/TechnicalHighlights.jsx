import React from 'react';
import { projects } from '../data/portfolioData';

export default function TechnicalHighlights({ project = projects[0] }) {
  return (
    <section id="technical" className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Heading */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 05 • Architectural Decisions
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            Technical Highlights & Implementation
          </h2>
          <p className="mt-2 text-base text-[#4B535E] max-w-[65ch]">
            Engineering details and design choices made during the development of {project.title}.
          </p>
        </div>

        {/* Editorial Architecture Notes Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 gap-8 lg:gap-12 text-left">
          {project.technicalHighlights.map((item, idx) => (
            <div 
              key={idx}
              className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] space-y-4"
            >
              <div className="flex items-center justify-between pb-3 border-b border-[#DDD9CE]">
                <span className="font-mono text-xs text-[#0F5C4D] font-medium">
                  Note 0{idx + 1}
                </span>
                <span className="font-mono text-[11px] uppercase tracking-wider text-[#76808D]">
                  {item.badge}
                </span>
              </div>

              <h3 className="font-serif text-xl font-normal text-[#14181F]">
                {item.title}
              </h3>

              <p className="text-xs sm:text-sm text-[#4B535E] leading-relaxed max-w-[60ch]">
                {item.description}
              </p>
            </div>
          ))}
        </div>

      </div>
    </section>
  );
}
