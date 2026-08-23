import React from 'react';
import { ExternalLink, Link2 } from 'lucide-react';
import { projects } from '../data/portfolioData';
import { GithubIcon } from './Icons';

export default function ProjectLinks({ project = projects[0] }) {
  const hasGithub = Boolean(project.links?.github && project.links.github !== '');
  const hasLiveDemo = Boolean(project.links?.liveDemo && project.links.liveDemo !== '');

  if (!hasGithub && !hasLiveDemo) return null;

  return (
    <section className="py-20 lg:py-28 bg-slate-950 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Header */}
        <div className="max-w-3xl mx-auto text-center mb-12">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <Link2 className="w-3.5 h-3.5" />
            <span>Project Resources</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Project Links & Source
          </h2>
          <p className="mt-4 text-base text-slate-400">
            Access the code repository or preview links for {project.title}.
          </p>
        </div>

        {/* Link Cards Container */}
        <div className={`grid grid-cols-1 ${hasGithub && hasLiveDemo ? 'md:grid-cols-2' : 'max-w-xl mx-auto'} gap-6 lg:gap-8`}>
          
          {/* GitHub Repository Card */}
          {hasGithub && (
            <div className="p-8 rounded-2xl bg-slate-900/80 border border-slate-800 hover:border-indigo-500/40 transition-all duration-300 text-left flex flex-col justify-between group shadow-xl">
              <div>
                <div className="flex items-center justify-between mb-6">
                  <div className="w-12 h-12 rounded-xl bg-slate-800 border border-slate-700 flex items-center justify-center group-hover:scale-110 transition-transform">
                    <GithubIcon className="w-6 h-6 text-white" />
                  </div>
                  <span className="text-[10px] font-mono px-2.5 py-1 rounded-full bg-indigo-500/10 text-indigo-400 border border-indigo-500/20 font-semibold">
                    Repository
                  </span>
                </div>

                <h3 className="text-xl font-bold text-white mb-2 group-hover:text-indigo-300 transition-colors">
                  GitHub Repository
                </h3>

                <p className="text-sm text-slate-400 leading-relaxed mb-6">
                  Explore the source code, component structure, and implementation logic.
                </p>
              </div>

              <a
                href={project.links.github}
                target={project.links.github === 'YOUR_GITHUB_REPOSITORY_URL' || project.links.github === '#' ? '_self' : '_blank'}
                rel="noopener noreferrer"
                className="w-full inline-flex items-center justify-center gap-2 px-5 py-3.5 rounded-xl bg-indigo-600 hover:bg-indigo-500 text-white font-medium text-sm transition-all duration-300 shadow-lg shadow-indigo-600/20"
              >
                <span>View Source on GitHub</span>
                <ExternalLink className="w-4 h-4" />
              </a>
            </div>
          )}

          {/* Live Demo Card (if present) */}
          {hasLiveDemo && (
            <div className="p-8 rounded-2xl bg-slate-900/80 border border-slate-800 hover:border-indigo-500/40 transition-all duration-300 text-left flex flex-col justify-between group shadow-xl">
              <div>
                <div className="flex items-center justify-between mb-6">
                  <div className="w-12 h-12 rounded-xl bg-slate-800 border border-slate-700 flex items-center justify-center group-hover:scale-110 transition-transform">
                    <ExternalLink className="w-6 h-6 text-cyan-400" />
                  </div>
                  <span className="text-[10px] font-mono px-2.5 py-1 rounded-full bg-cyan-500/10 text-cyan-400 border border-cyan-500/20 font-semibold">
                    Live Demo
                  </span>
                </div>

                <h3 className="text-xl font-bold text-white mb-2 group-hover:text-cyan-300 transition-colors">
                  Web Application Preview
                </h3>

                <p className="text-sm text-slate-400 leading-relaxed mb-6">
                  Launch the live interactive demonstration of the web platform.
                </p>
              </div>

              <a
                href={project.links.liveDemo}
                target={project.links.liveDemo === '#' ? '_self' : '_blank'}
                rel="noopener noreferrer"
                className="w-full inline-flex items-center justify-center gap-2 px-5 py-3.5 rounded-xl bg-slate-800 hover:bg-cyan-600 border border-slate-700 hover:border-cyan-500 text-white font-medium text-sm transition-all duration-300 shadow-lg"
              >
                <span>Launch Live Demo</span>
                <ExternalLink className="w-4 h-4" />
              </a>
            </div>
          )}

        </div>

      </div>
    </section>
  );
}
