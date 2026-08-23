import React from 'react';
import { Smartphone, Layers, Code2, Database, UserCheck, CheckCircle2, Globe, Search, Briefcase } from 'lucide-react';
import { projects } from '../data/portfolioData';

export default function ProjectInfo({ project = projects[0] }) {
  const iconMap = {
    Smartphone: <Smartphone className="w-5 h-5 text-indigo-400" />,
    Globe: <Globe className="w-5 h-5 text-cyan-400" />,
    Layers: <Layers className="w-5 h-5 text-cyan-400" />,
    Code2: <Code2 className="w-5 h-5 text-indigo-400" />,
    Database: <Database className="w-5 h-5 text-amber-400" />,
    UserCheck: <UserCheck className="w-5 h-5 text-emerald-400" />,
    CheckCircle2: <CheckCircle2 className="w-5 h-5 text-emerald-400" />,
    Briefcase: <Briefcase className="w-5 h-5 text-indigo-400" />,
  };

  return (
    <section className="py-12 border-y border-slate-900 bg-slate-950/60">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-4 sm:gap-6">
          {project.infoGrid.map((item, idx) => (
            <div 
              key={idx}
              className="p-4 rounded-xl bg-slate-900/60 border border-slate-800/80 hover:border-indigo-500/30 hover:bg-slate-900 transition-all duration-300 group"
            >
              <div className="flex items-center gap-3 mb-2">
                <div className="p-2 rounded-lg bg-slate-800/80 group-hover:scale-110 transition-transform">
                  {iconMap[item.icon] || <CheckCircle2 className="w-5 h-5 text-indigo-400" />}
                </div>
                <span className="text-xs font-mono text-slate-400 uppercase tracking-wider">
                  {item.label}
                </span>
              </div>
              <p className="text-base font-bold text-white group-hover:text-indigo-300 transition-colors">
                {item.value}
              </p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
