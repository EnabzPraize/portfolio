import React from 'react';
import { 
  ShieldCheck, 
  TrendingUp, 
  ListFilter, 
  History, 
  PieChart, 
  BarChart3, 
  Wallet, 
  Cloud, 
  Cpu, 
  Sparkles,
  Briefcase,
  Search,
  FileText,
  Code2,
  Smartphone
} from 'lucide-react';
import { projects } from '../data/portfolioData';

export default function KeyFeatures({ project = projects[0] }) {
  const iconMap = {
    ShieldCheck: <ShieldCheck className="w-6 h-6 text-indigo-400" />,
    TrendingUp: <TrendingUp className="w-6 h-6 text-emerald-400" />,
    ListFilter: <ListFilter className="w-6 h-6 text-cyan-400" />,
    History: <History className="w-6 h-6 text-amber-400" />,
    PieChart: <PieChart className="w-6 h-6 text-violet-400" />,
    BarChart3: <BarChart3 className="w-6 h-6 text-blue-400" />,
    Wallet: <Wallet className="w-6 h-6 text-emerald-400" />,
    Cloud: <Cloud className="w-6 h-6 text-sky-400" />,
    Cpu: <Cpu className="w-6 h-6 text-indigo-400" />,
    Briefcase: <Briefcase className="w-6 h-6 text-indigo-400" />,
    Search: <Search className="w-6 h-6 text-cyan-400" />,
    FileText: <FileText className="w-6 h-6 text-amber-400" />,
    Code2: <Code2 className="w-6 h-6 text-emerald-400" />,
    Smartphone: <Smartphone className="w-6 h-6 text-violet-400" />,
  };

  return (
    <section id="features" className="py-20 lg:py-28 bg-slate-950/80 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Title */}
        <div className="max-w-3xl mx-auto text-center mb-16">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <Sparkles className="w-3.5 h-3.5" />
            <span>Platform Capabilities</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Key Features
          </h2>
          <p className="mt-4 text-base text-slate-400">
            Comprehensive functionalities built for seamless interaction and performance.
          </p>
        </div>

        {/* Features Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 sm:gap-8">
          {project.features.map((feature) => (
            <div 
              key={feature.id}
              className="p-6 sm:p-8 rounded-2xl bg-slate-900/50 border border-slate-800/80 hover:border-indigo-500/40 hover:bg-slate-900/90 transition-all duration-300 group text-left flex flex-col justify-between"
            >
              <div>
                <div className="w-12 h-12 rounded-xl bg-slate-800/80 border border-slate-700/60 flex items-center justify-center mb-6 group-hover:scale-110 group-hover:border-indigo-500/50 transition-all">
                  {iconMap[feature.icon] || <Sparkles className="w-6 h-6 text-indigo-400" />}
                </div>

                <h3 className="text-xl font-bold text-white mb-3 group-hover:text-indigo-300 transition-colors">
                  {feature.title}
                </h3>

                <p className="text-sm text-slate-400 leading-relaxed">
                  {feature.description}
                </p>
              </div>

              <div className="mt-6 pt-4 border-t border-slate-800/60 flex items-center text-xs font-mono text-slate-500 group-hover:text-indigo-400 transition-colors">
                <span>Verified Feature Module</span>
              </div>
            </div>
          ))}
        </div>

      </div>
    </section>
  );
}
