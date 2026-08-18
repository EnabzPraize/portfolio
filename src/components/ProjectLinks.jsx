import React from 'react';
import { ExternalLink, Link2, Code2 } from 'lucide-react';
import { projectData } from '../data/portfolioData';
import { GithubIcon } from './Icons';

export default function ProjectLinks() {
  const hasGithubLink = Boolean(projectData.links.github);

  if (!hasGithubLink) return null;

  return (
    <section className="py-20 lg:py-28 bg-slate-950 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Header */}
        <div className="max-w-3xl mx-auto text-center mb-12">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <Link2 className="w-3.5 h-3.5" />
            <span>Source Code Access</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Source Code Repository
          </h2>
          <p className="mt-4 text-base text-slate-400">
            Inspect the mobile application architecture, Flutter widget tree, and Firebase data models.
          </p>
        </div>

        {/* GitHub Repository Card */}
        <div className="max-w-xl mx-auto">
          <div className="p-8 rounded-2xl bg-slate-900/80 border border-slate-800 hover:border-indigo-500/40 transition-all duration-300 text-left flex flex-col justify-between group shadow-xl">
            <div>
              <div className="flex items-center justify-between mb-6">
                <div className="w-12 h-12 rounded-xl bg-slate-800 border border-slate-700 flex items-center justify-center group-hover:scale-110 transition-transform">
                  <GithubIcon className="w-6 h-6 text-white" />
                </div>
                <span className="text-[10px] font-mono px-2.5 py-1 rounded-full bg-indigo-500/10 text-indigo-400 border border-indigo-500/20 font-semibold">
                  Source Code
                </span>
              </div>

              <h3 className="text-xl font-bold text-white mb-2 group-hover:text-indigo-300 transition-colors">
                GitHub Repository
              </h3>

              <p className="text-sm text-slate-400 leading-relaxed mb-6">
                Explore the complete codebase including state management models, Firebase security rules, and Flutter UI widgets.
              </p>
            </div>

            <a
              href={projectData.links.github}
              target={projectData.links.github === 'YOUR_GITHUB_REPOSITORY_URL' ? '_self' : '_blank'}
              rel="noopener noreferrer"
              className="w-full inline-flex items-center justify-center gap-2 px-5 py-3.5 rounded-xl bg-indigo-600 hover:bg-indigo-500 text-white font-medium text-sm transition-all duration-300 shadow-lg shadow-indigo-600/20"
            >
              <span>View Source on GitHub</span>
              <ExternalLink className="w-4 h-4" />
            </a>
          </div>
        </div>

      </div>
    </section>
  );
}
