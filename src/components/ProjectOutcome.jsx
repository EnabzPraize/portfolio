import React from 'react';
import { Award, CheckCircle2 } from 'lucide-react';
import { projectData } from '../data/portfolioData';

export default function ProjectOutcome() {
  return (
    <section className="py-20 lg:py-28 bg-slate-950/80 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        <div className="max-w-4xl mx-auto rounded-3xl bg-gradient-to-b from-indigo-950/50 via-slate-900 to-slate-950 p-8 sm:p-12 border border-indigo-500/20 shadow-2xl text-center space-y-8 relative overflow-hidden">
          <div className="absolute -top-24 -right-24 w-64 h-64 bg-indigo-500/10 rounded-full blur-3xl pointer-events-none" />

          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-indigo-500/10 border border-indigo-500/20 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider">
            <Award className="w-4 h-4" />
            <span>{projectData.outcome.statusBadge}</span>
          </div>

          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            {projectData.outcome.title}
          </h2>

          <p className="text-lg sm:text-xl text-slate-300 max-w-3xl mx-auto leading-relaxed font-normal">
            "{projectData.outcome.summary}"
          </p>

          {/* Honest Project Details (Non-numerical architecture & status cards) */}
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-4 pt-6 border-t border-slate-800/80">
            {projectData.outcome.details.map((detail, idx) => (
              <div key={idx} className="p-4 rounded-xl bg-slate-900/80 border border-slate-800/80 text-center">
                <div className="flex items-center justify-center gap-1.5 text-indigo-400 font-mono font-bold text-base mb-1">
                  <CheckCircle2 className="w-4 h-4 text-emerald-400" />
                  <span>{detail.value}</span>
                </div>
                <p className="text-xs font-semibold text-slate-300">{detail.label}</p>
                <p className="text-[10px] text-slate-500 font-mono mt-1">{detail.note}</p>
              </div>
            ))}
          </div>

        </div>

      </div>
    </section>
  );
}
