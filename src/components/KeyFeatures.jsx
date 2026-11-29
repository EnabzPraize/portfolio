import React from 'react';
import { projects } from '../data/portfolioData';

export default function KeyFeatures({ project = projects[0] }) {
  return (
    <section id="features" className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Heading */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 02 • Functional Scope
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            Key Features & System Capabilities
          </h2>
          <p className="mt-2 text-base text-[#4B535E] max-w-[65ch]">
            Core capabilities implemented in the application architecture, from transaction entry to cloud synchronization.
          </p>
        </div>

        {/* Editorial Two-Column Feature Index (Replacing 3-identical-cards grid) */}
        <div className="grid grid-cols-1 md:grid-cols-2 gap-x-12 gap-y-0 text-left">
          {project.features.map((feature, idx) => {
            const indexString = String(idx + 1).padStart(2, '0');

            return (
              <div 
                key={feature.id}
                className="py-6 border-b border-[#DDD9CE] flex items-start gap-5"
              >
                <span className="font-mono text-xs text-[#0F5C4D] font-medium pt-0.5 shrink-0">
                  {indexString}.
                </span>
                <div className="space-y-1.5">
                  <h3 className="font-serif text-lg font-medium text-[#14181F]">
                    {feature.title}
                  </h3>
                  <p className="text-xs sm:text-sm text-[#4B535E] leading-relaxed max-w-[55ch]">
                    {feature.description}
                  </p>
                </div>
              </div>
            );
          })}
        </div>

      </div>
    </section>
  );
}
