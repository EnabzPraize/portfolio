import React from 'react';
import { projects } from '../data/portfolioData';

export default function DevelopmentProcess({ project = projects[0] }) {
  if (!project.processSteps || project.processSteps.length === 0) return null;

  return (
    <section id="process" className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Heading */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 06 • Implementation Milestones
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            Development Milestones
          </h2>
          <p className="mt-2 text-base text-[#4B535E] max-w-[65ch]">
            Chronological stages of architecture, integration, and release for {project.title}.
          </p>
        </div>

        {/* Editorial Milestone Sequence */}
        <div className="border-t border-[#DDD9CE]">
          {project.processSteps.map((step, idx) => (
            <div 
              key={idx}
              className="py-5 border-b border-[#DDD9CE] grid grid-cols-1 sm:grid-cols-12 gap-4 text-left items-baseline"
            >
              <div className="sm:col-span-2">
                <span className="font-mono text-xs text-[#0F5C4D] font-medium">
                  Stage {step.step || String(idx + 1).padStart(2, '0')}
                </span>
              </div>
              <div className="sm:col-span-3">
                <h3 className="font-serif text-lg font-medium text-[#14181F]">
                  {step.title}
                </h3>
              </div>
              <div className="sm:col-span-7">
                <p className="text-xs sm:text-sm text-[#4B535E] leading-relaxed max-w-[60ch]">
                  {step.description}
                </p>
              </div>
            </div>
          ))}
        </div>

      </div>
    </section>
  );
}
