import React from 'react';
import { GitCommit, Sparkles, CheckCircle2 } from 'lucide-react';
import { projectData } from '../data/portfolioData';

export default function DevelopmentProcess() {
  return (
    <section id="process" className="py-20 lg:py-28 bg-slate-950/80 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Header */}
        <div className="max-w-3xl mx-auto text-center mb-16">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <GitCommit className="w-3.5 h-3.5" />
            <span>Workflow Lifecycle</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Development Process
          </h2>
          <p className="mt-4 text-base text-slate-400">
            A structured, step-by-step approach ensuring clean architecture and client satisfaction.
          </p>
        </div>

        {/* Responsive Process Timeline */}
        <div className="grid grid-cols-1 md:grid-cols-5 gap-6 relative">
          
          {/* Connector line for desktop */}
          <div className="hidden md:block absolute top-12 left-[10%] right-[10%] h-0.5 bg-slate-800 -z-0" />

          {projectData.processSteps.map((step, idx) => (
            <div 
              key={idx}
              className="relative z-10 p-6 rounded-2xl bg-slate-900/90 border border-slate-800/90 hover:border-indigo-500/40 hover:bg-slate-900 transition-all duration-300 text-left flex flex-col justify-between group"
            >
              <div>
                <div className="flex items-center justify-between mb-4">
                  <span className="w-10 h-10 rounded-xl bg-gradient-to-br from-indigo-600 to-indigo-800 text-white font-mono font-bold text-sm flex items-center justify-center shadow-lg shadow-indigo-600/20 group-hover:scale-110 transition-transform">
                    {step.step}
                  </span>
                  <CheckCircle2 className="w-4 h-4 text-emerald-400 opacity-60" />
                </div>

                <h3 className="text-lg font-bold text-white mb-2 group-hover:text-indigo-300 transition-colors">
                  {step.title}
                </h3>

                <p className="text-xs text-slate-400 leading-relaxed">
                  {step.description}
                </p>
              </div>

              <div className="mt-4 pt-3 border-t border-slate-800/60 text-[10px] font-mono text-slate-500">
                Phase Completed
              </div>
            </div>
          ))}

        </div>

      </div>
    </section>
  );
}
