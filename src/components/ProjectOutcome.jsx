import React from 'react';
import { projects } from '../data/portfolioData';

export default function ProjectOutcome({ project = projects[0] }) {
  return (
    <section className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Editorial Section Heading */}
        <div className="text-left mb-10 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 07 • Project Conclusion
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            {project.outcome.title}
          </h2>
        </div>

        <div className="text-left space-y-8">
          <p className="font-serif text-xl sm:text-2xl text-[#14181F] font-normal leading-relaxed max-w-[65ch]">
            "{project.outcome.summary}"
          </p>

          {/* Project Outcome Specifications Strip */}
          <div className="pt-6 border-t border-[#DDD9CE] grid grid-cols-1 sm:grid-cols-3 gap-6">
            {project.outcome.details.map((detail, idx) => (
              <div key={idx} className="border-l border-[#DDD9CE] pl-4">
                <span className="text-[11px] font-mono uppercase tracking-wider text-[#76808D] block mb-1">
                  {detail.label}
                </span>
                <p className="text-base font-serif font-medium text-[#14181F]">
                  {detail.value}
                </p>
                <p className="text-xs font-mono text-[#4B535E] mt-0.5">
                  {detail.note}
                </p>
              </div>
            ))}
          </div>
        </div>

      </div>
    </section>
  );
}
