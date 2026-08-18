import React from 'react';
import { ExternalLink, Download, Link2, Sparkles } from 'lucide-react';
import { projectData } from '../data/portfolioData';
import { GithubIcon } from './Icons';

export default function ProjectLinks() {
  const linkCards = [
    {
      title: "GitHub Repository",
      description: "Inspect mobile Flutter source code, database structures, and Provider models.",
      url: projectData.links.github,
      icon: <GithubIcon className="w-6 h-6 text-white" />,
      cta: "View Source",
      badge: "Open Source / Public"
    },
    {
      title: "Live Demo",
      description: "Interactive browser demonstration or web build preview of Expense Tracker.",
      url: projectData.links.liveDemo,
      icon: <ExternalLink className="w-6 h-6 text-cyan-400" />,
      cta: "Launch Demo",
      badge: "Interactive Preview"
    },
    {
      title: "App Download",
      description: "Download APK or test build for Android / iOS mobile testing.",
      url: projectData.links.appDownload,
      icon: <Download className="w-6 h-6 text-emerald-400" />,
      cta: "Download APK",
      badge: "Mobile Build"
    }
  ];

  return (
    <section className="py-20 lg:py-28 bg-slate-950 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Header */}
        <div className="max-w-3xl mx-auto text-center mb-16">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <Link2 className="w-3.5 h-3.5" />
            <span>Direct Access</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Project Links
          </h2>
          <p className="mt-4 text-base text-slate-400">
            Access the code repository, live interactive demo, or mobile application packages.
          </p>
        </div>

        {/* Link Cards */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6 lg:gap-8">
          {linkCards.map((card, idx) => (
            <div 
              key={idx}
              className="p-8 rounded-2xl bg-slate-900/60 border border-slate-800 hover:border-indigo-500/40 hover:bg-slate-900 transition-all duration-300 text-left flex flex-col justify-between group"
            >
              <div>
                <div className="flex items-center justify-between mb-6">
                  <div className="w-12 h-12 rounded-xl bg-slate-800 border border-slate-700 flex items-center justify-center group-hover:scale-110 transition-transform">
                    {card.icon}
                  </div>
                  <span className="text-[10px] font-mono px-2.5 py-1 rounded-full bg-slate-800 text-slate-400 border border-slate-700/50">
                    {card.badge}
                  </span>
                </div>

                <h3 className="text-xl font-bold text-white mb-2 group-hover:text-indigo-300 transition-colors">
                  {card.title}
                </h3>

                <p className="text-sm text-slate-400 leading-relaxed mb-6">
                  {card.description}
                </p>
              </div>

              <a
                href={card.url}
                target={card.url === '#' ? '_self' : '_blank'}
                rel="noopener noreferrer"
                className="w-full inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-slate-800 hover:bg-indigo-600 border border-slate-700 hover:border-indigo-500 text-white font-medium text-sm transition-all duration-300 shadow-md group-hover:shadow-indigo-600/20"
              >
                <span>{card.cta}</span>
                <ExternalLink className="w-4 h-4" />
              </a>
            </div>
          ))}
        </div>

      </div>
    </section>
  );
}
