import React from 'react';
import { CloudLightning, Workflow, DatabaseBackup, Globe, CreditCard, Sparkles, Cpu, Smartphone } from 'lucide-react';
import { projects } from '../data/portfolioData';

export default function TechnicalHighlights({ project = projects[0] }) {
  const iconMap = {
    CloudLightning: <CloudLightning className="w-6 h-6 text-amber-400" />,
    Workflow: <Workflow className="w-6 h-6 text-indigo-400" />,
    DatabaseBackup: <DatabaseBackup className="w-6 h-6 text-cyan-400" />,
    Globe: <Globe className="w-6 h-6 text-blue-400" />,
    CreditCard: <CreditCard className="w-6 h-6 text-emerald-400" />,
    Smartphone: <Smartphone className="w-6 h-6 text-cyan-400" />,
    Cpu: <Cpu className="w-6 h-6 text-indigo-400" />,
  };

  return (
    <section id="technical" className="py-20 lg:py-28 bg-slate-950 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Title */}
        <div className="max-w-3xl mx-auto text-center mb-16">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <Cpu className="w-3.5 h-3.5" />
            <span>Architecture & Code</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Technical Highlights
          </h2>
          <p className="mt-4 text-base text-slate-400">
            A technical breakdown of how {project.title} is engineered for speed, responsiveness, and clean architecture.
          </p>
        </div>

        {/* Highlights Cards */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 lg:gap-8">
          {project.technicalHighlights.map((item, idx) => (
            <div 
              key={idx}
              className="p-8 rounded-2xl bg-slate-900/60 border border-slate-800 hover:border-indigo-500/30 hover:bg-slate-900 transition-all duration-300 text-left flex flex-col justify-between group"
            >
              <div>
                <div className="flex items-center justify-between gap-2 mb-6">
                  <div className="w-12 h-12 rounded-xl bg-slate-800/80 border border-slate-700/60 flex items-center justify-center group-hover:scale-110 transition-transform">
                    {iconMap[item.icon] || <Sparkles className="w-6 h-6 text-indigo-400" />}
                  </div>
                  <span className="text-[10px] font-mono px-2.5 py-1 rounded-full bg-indigo-500/10 border border-indigo-500/20 text-indigo-400 font-semibold">
                    {item.badge}
                  </span>
                </div>

                <h3 className="text-xl font-bold text-white mb-3 group-hover:text-indigo-300 transition-colors">
                  {item.title}
                </h3>

                <p className="text-sm text-slate-400 leading-relaxed">
                  {item.description}
                </p>
              </div>

              <div className="mt-6 pt-4 border-t border-slate-800/60 flex items-center gap-2 text-xs font-mono text-slate-500">
                <span className="w-1.5 h-1.5 rounded-full bg-emerald-400" />
                <span>Production Standard</span>
              </div>
            </div>
          ))}
        </div>

      </div>
    </section>
  );
}
