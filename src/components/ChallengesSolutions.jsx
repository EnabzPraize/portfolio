import React from 'react';
import { projects } from '../data/portfolioData';

export default function ChallengesSolutions({ project = projects[0] }) {
  return (
    <section id="challenges" className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Heading */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 06 • Problem Solving
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            Challenges & Solutions
          </h2>
          <p className="mt-2 text-base text-[#4B535E] max-w-[65ch]">
            Technical hurdles encountered during the development of {project.title} and the specific approaches used to address them.
          </p>
        </div>

        {/* Editorial Challenge & Solution Pairs */}
        <div className="space-y-8 text-left">
          {project.challenges.map((item, idx) => (
            <article 
              key={item.id}
              className="border border-[#DDD9CE] bg-[#FAF9F6] p-6 sm:p-8"
            >
              <div className="flex items-center justify-between pb-3 border-b border-[#DDD9CE] mb-6">
                <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium">
                  Case 0{idx + 1}
                </span>
                <span className="font-mono text-[11px] text-[#76808D]">
                  Engineering Resolution
                </span>
              </div>

              <div className="grid grid-cols-1 lg:grid-cols-2 gap-8 items-start">
                {/* Challenge Column */}
                <div className="space-y-2">
                  <span className="font-mono text-[11px] uppercase tracking-wider text-[#76808D] block">
                    The Problem
                  </span>
                  <h3 className="font-serif text-xl font-normal text-[#14181F]">
                    {item.challengeTitle}
                  </h3>
                  <p className="text-xs sm:text-sm text-[#4B535E] leading-relaxed max-w-[60ch]">
                    {item.challengeDesc}
                  </p>
                </div>

                {/* Solution Column */}
                <div className="space-y-2 lg:border-l lg:border-[#DDD9CE] lg:pl-8">
                  <span className="font-mono text-[11px] uppercase tracking-wider text-[#0F5C4D] font-medium block">
                    Resolution: {item.solutionTitle}
                  </span>
                  <p className="text-xs sm:text-sm text-[#14181F] leading-relaxed max-w-[60ch]">
                    {item.solutionDesc}
                  </p>
                </div>
              </div>
            </article>
          ))}
        </div>

      </div>
    </section>
  );
}
