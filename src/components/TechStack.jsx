import React from 'react';
import { projects } from '../data/portfolioData';

export default function TechStack({ project = projects[0] }) {
  return (
    <section id="tech-stack" className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Heading */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 03 • Technology Index
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            Technology Stack & Tools
          </h2>
          <p className="mt-2 text-base text-[#4B535E] max-w-[65ch]">
            The libraries, languages, and services powering the {project.title} codebase.
          </p>
        </div>

        {/* Editorial Architecture Directory */}
        <div className="border-t border-[#DDD9CE]">
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-0 text-left">
            {project.techStack.map((tech, idx) => (
              <div
                key={idx}
                className="py-5 px-4 sm:px-6 border-b border-[#DDD9CE] hover:bg-[#FAF9F6] transition-colors duration-150"
              >
                <div className="flex items-baseline justify-between gap-2 mb-1.5">
                  <h3 className="font-mono text-sm font-semibold text-[#14181F]">
                    {tech.name}
                  </h3>
                  <span className="font-mono text-[10px] uppercase tracking-wider text-[#0F5C4D] bg-[#E5EFEA] px-2 py-0.5 border border-[#0F5C4D]/20">
                    {tech.category}
                  </span>
                </div>
                <p className="text-xs text-[#4B535E] leading-normal">
                  {tech.desc}
                </p>
              </div>
            ))}
          </div>
        </div>

      </div>
    </section>
  );
}
