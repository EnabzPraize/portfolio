import React from 'react';
import { ExternalLink } from 'lucide-react';
import { projects } from '../data/portfolioData';
import { GithubIcon } from './Icons';

export default function ProjectLinks({ project = projects[0] }) {
  const hasGithub = Boolean(project.links?.github && project.links.github !== '');
  const hasLiveDemo = Boolean(project.links?.liveDemo && project.links.liveDemo !== '');

  if (!hasGithub && !hasLiveDemo) return null;

  return (
    <section className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Heading */}
        <div className="text-left mb-10 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 08 • References
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            Repository & External Resources
          </h2>
          <p className="mt-2 text-base text-[#4B535E] max-w-[65ch]">
            Access the codebase repository and live deployments for {project.title}.
          </p>
        </div>

        {/* Resources Grid */}
        <div className={`grid grid-cols-1 ${hasGithub && hasLiveDemo ? 'md:grid-cols-2' : 'max-w-2xl'} gap-8 text-left`}>
          
          {/* GitHub Card */}
          {hasGithub && (
            <div className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] flex flex-col justify-between">
              <div>
                <div className="flex items-center justify-between pb-4 border-b border-[#DDD9CE] mb-4">
                  <div className="flex items-center gap-2">
                    <GithubIcon className="w-5 h-5 text-[#14181F]" />
                    <span className="font-mono text-xs uppercase tracking-wider text-[#14181F] font-medium">
                      Code Hosting
                    </span>
                  </div>
                  <span className="font-mono text-[11px] text-[#76808D]">Public Access</span>
                </div>

                <h3 className="font-serif text-xl font-normal text-[#14181F] mb-2">
                  GitHub Repository
                </h3>

                <p className="text-xs sm:text-sm text-[#4B535E] leading-relaxed mb-6">
                  Inspect the Dart source files, Firebase configuration schema, Provider view-models, and commit history.
                </p>
              </div>

              <a
                href={project.links.github}
                target={project.links.github === 'YOUR_GITHUB_REPOSITORY_URL' || project.links.github === '#' ? '_self' : '_blank'}
                rel="noopener noreferrer"
                className="inline-flex items-center justify-center gap-2 px-5 py-3 bg-[#14181F] text-[#F2F1EC] text-xs font-mono uppercase tracking-wider hover:bg-[#0F5C4D] active:translate-y-[1px] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
              >
                <span>Browse Source Code</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </a>
            </div>
          )}

          {/* Live Demo Card (if present) */}
          {hasLiveDemo && (
            <div className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] flex flex-col justify-between">
              <div>
                <div className="flex items-center justify-between pb-4 border-b border-[#DDD9CE] mb-4">
                  <div className="flex items-center gap-2">
                    <ExternalLink className="w-5 h-5 text-[#0F5C4D]" />
                    <span className="font-mono text-xs uppercase tracking-wider text-[#14181F] font-medium">
                      Production Web
                    </span>
                  </div>
                  <span className="font-mono text-[11px] text-[#76808D]">Live Build</span>
                </div>

                <h3 className="font-serif text-xl font-normal text-[#14181F] mb-2">
                  Live Platform Deployment
                </h3>

                <p className="text-xs sm:text-sm text-[#4B535E] leading-relaxed mb-6">
                  Launch the live production build of the web application in a browser window.
                </p>
              </div>

              <a
                href={project.links.liveDemo}
                target={project.links.liveDemo === '#' ? '_self' : '_blank'}
                rel="noopener noreferrer"
                className="inline-flex items-center justify-center gap-2 px-5 py-3 border border-[#14181F] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-[#14181F] hover:text-[#F2F1EC] active:translate-y-[1px] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
              >
                <span>Launch Application</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </a>
            </div>
          )}

        </div>

      </div>
    </section>
  );
}
