import React from 'react';
import { AlertCircle, CheckCircle2, ShieldAlert } from 'lucide-react';
import { projects } from '../data/portfolioData';

export default function ChallengesSolutions({ project = projects[0] }) {
  return (
    <section id="challenges" className="py-20 lg:py-28 bg-slate-950 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Header */}
        <div className="max-w-3xl mx-auto text-center mb-16">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <ShieldAlert className="w-3.5 h-3.5" />
            <span>Problem Solving</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Challenges & Solutions
          </h2>
          <p className="mt-4 text-base text-slate-400">
            Technical hurdles encountered during the development of {project.title} and how they were resolved.
          </p>
        </div>

        {/* Challenges & Solutions Cards List */}
        <div className="space-y-6">
          {project.challenges.map((item) => (
            <div 
              key={item.id}
              className="p-6 sm:p-8 rounded-2xl bg-slate-900/60 border border-slate-800 hover:border-indigo-500/30 transition-all duration-300 grid grid-cols-1 lg:grid-cols-2 gap-6 lg:gap-8 text-left"
            >
              {/* Left Column: Challenge */}
              <div className="space-y-3 p-5 rounded-xl bg-slate-950/60 border border-slate-800/80">
                <div className="flex items-center gap-2.5 text-amber-400 font-bold text-base">
                  <AlertCircle className="w-5 h-5" />
                  <span>Challenge</span>
                </div>
                <h3 className="text-lg font-bold text-white">
                  {item.challengeTitle}
                </h3>
                <p className="text-sm text-slate-400 leading-relaxed">
                  {item.challengeDesc}
                </p>
              </div>

              {/* Right Column: Solution */}
              <div className="space-y-3 p-5 rounded-xl bg-indigo-950/20 border border-indigo-500/30">
                <div className="flex items-center gap-2.5 text-emerald-400 font-bold text-base">
                  <CheckCircle2 className="w-5 h-5" />
                  <span>Solution: {item.solutionTitle}</span>
                </div>
                <p className="text-sm text-slate-300 leading-relaxed">
                  {item.solutionDesc}
                </p>
              </div>
            </div>
          ))}
        </div>

      </div>
    </section>
  );
}
