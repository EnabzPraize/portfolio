import React from 'react';
import { FileText, Shield, Sparkles, Check } from 'lucide-react';
import { projectData } from '../data/portfolioData';

export default function ProjectOverview() {
  return (
    <section id="overview" className="py-20 lg:py-28 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        <div className="max-w-3xl mx-auto text-center mb-12">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <FileText className="w-3.5 h-3.5" />
            <span>Core Summary</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            {projectData.overview.title}
          </h2>
        </div>

        <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-stretch">
          
          {/* Main Description Card */}
          <div className="lg:col-span-8 p-8 sm:p-10 rounded-2xl bg-slate-900/60 border border-slate-800/80 backdrop-blur-sm space-y-6 text-left relative overflow-hidden">
            <div className="absolute top-0 right-0 w-48 h-48 bg-indigo-500/5 rounded-full blur-3xl pointer-events-none" />
            
            {projectData.overview.paragraphs.map((paragraph, idx) => (
              <p key={idx} className="text-slate-300 text-base sm:text-lg leading-relaxed">
                {paragraph}
              </p>
            ))}

            <div className="pt-4 grid grid-cols-1 sm:grid-cols-2 gap-4 border-t border-slate-800/80">
              <div className="flex items-start gap-3">
                <div className="p-1.5 rounded-md bg-indigo-500/10 text-indigo-400 mt-0.5">
                  <Check className="w-4 h-4" />
                </div>
                <p className="text-sm text-slate-300 font-medium">Cross-platform iOS & Android support</p>
              </div>
              <div className="flex items-start gap-3">
                <div className="p-1.5 rounded-md bg-indigo-500/10 text-indigo-400 mt-0.5">
                  <Check className="w-4 h-4" />
                </div>
                <p className="text-sm text-slate-300 font-medium">Firebase cloud synchronization</p>
              </div>
              <div className="flex items-start gap-3">
                <div className="p-1.5 rounded-md bg-indigo-500/10 text-indigo-400 mt-0.5">
                  <Check className="w-4 h-4" />
                </div>
                <p className="text-sm text-slate-300 font-medium">Provider state reactive architecture</p>
              </div>
              <div className="flex items-start gap-3">
                <div className="p-1.5 rounded-md bg-indigo-500/10 text-indigo-400 mt-0.5">
                  <Check className="w-4 h-4" />
                </div>
                <p className="text-sm text-slate-300 font-medium">Categorized Debit & Credit auditing</p>
              </div>
            </div>
          </div>

          {/* Quick Highlight Panel */}
          <div className="lg:col-span-4 p-8 rounded-2xl bg-gradient-to-b from-indigo-950/40 to-slate-900/80 border border-indigo-500/20 flex flex-col justify-between text-left">
            <div>
              <div className="w-12 h-12 rounded-xl bg-indigo-600/20 border border-indigo-500/30 flex items-center justify-center text-indigo-400 mb-6">
                <Shield className="w-6 h-6" />
              </div>
              <h3 className="text-xl font-bold text-white mb-3">
                Client-Ready Architecture
              </h3>
              <p className="text-sm text-slate-300 leading-relaxed mb-6">
                Engineered with modular code organization, scalable state containers, and decoupled Firebase service handlers to ensure production reliability and easy future feature expansion.
              </p>
            </div>

            <div className="p-4 rounded-xl bg-slate-900/80 border border-slate-800 space-y-2">
              <span className="text-xs font-mono text-indigo-400 uppercase tracking-wider block">Target Audience</span>
              <p className="text-xs text-slate-300">
                Individuals, freelancers, and small business owners seeking effortless personal expense tracking and financial clarity.
              </p>
            </div>
          </div>

        </div>

      </div>
    </section>
  );
}
