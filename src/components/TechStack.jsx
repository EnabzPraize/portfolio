import React from 'react';
import { Layers, Terminal, Database, KeyRound, Workflow, Globe, CreditCard, GitBranch, Sparkles, Code2 } from 'lucide-react';
import { projects } from '../data/portfolioData';
import { GithubIcon } from './Icons';

export default function TechStack({ project = projects[0] }) {
  const iconMap = {
    "Flutter": <Layers className="w-5 h-5 text-cyan-400" />,
    "Dart": <Terminal className="w-5 h-5 text-indigo-400" />,
    "React.js": <Code2 className="w-5 h-5 text-cyan-400" />,
    "Tailwind CSS": <Layers className="w-5 h-5 text-sky-400" />,
    "JavaScript": <Terminal className="w-5 h-5 text-amber-400" />,
    "Firebase Authentication": <KeyRound className="w-5 h-5 text-amber-400" />,
    "Firebase Realtime Database": <Database className="w-5 h-5 text-amber-500" />,
    "Provider": <Workflow className="w-5 h-5 text-emerald-400" />,
    "REST APIs": <Globe className="w-5 h-5 text-blue-400" />,
    "[Backend / Database]": <Database className="w-5 h-5 text-slate-400" />,
    "[API / External Services]": <Globe className="w-5 h-5 text-slate-400" />,
    "Flutterwave": <CreditCard className="w-5 h-5 text-violet-400" />,
    "Git": <GitBranch className="w-5 h-5 text-orange-400" />,
    "GitHub": <GithubIcon className="w-5 h-5 text-slate-200" />,
  };

  return (
    <section id="tech-stack" className="py-20 lg:py-28 bg-slate-950 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        <div className="max-w-3xl mx-auto text-center mb-16">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <Sparkles className="w-3.5 h-3.5" />
            <span>Tech Architecture</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Technology Stack
          </h2>
          <p className="mt-4 text-base text-slate-400">
            Tools and frameworks powering the {project.title} project.
          </p>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
          {project.techStack.map((tech, idx) => (
            <div
              key={idx}
              className="p-5 rounded-xl bg-slate-900/60 border border-slate-800 hover:border-indigo-500/40 hover:bg-slate-900 transition-all duration-300 flex items-center gap-4 text-left group"
            >
              <div className="p-3 rounded-xl bg-slate-800/80 border border-slate-700/50 group-hover:scale-110 transition-transform">
                {iconMap[tech.name] || <Layers className="w-5 h-5 text-indigo-400" />}
              </div>
              <div className="flex-1 min-w-0">
                <div className="flex items-center justify-between gap-2 mb-1">
                  <h3 className="text-base font-bold text-white truncate group-hover:text-indigo-300 transition-colors">
                    {tech.name}
                  </h3>
                  <span className="text-[10px] font-mono px-2 py-0.5 rounded bg-slate-800 text-slate-400 border border-slate-700/50">
                    {tech.category}
                  </span>
                </div>
                <p className="text-xs text-slate-400 truncate">
                  {tech.desc}
                </p>
              </div>
            </div>
          ))}
        </div>

      </div>
    </section>
  );
}
