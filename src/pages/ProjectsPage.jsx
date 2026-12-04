import React from 'react';
import { ExternalLink } from 'lucide-react';
import { developerInfo, projects } from '../data/portfolioData';
import { Link } from '../router';
import ImageWithFallback from '../components/ImageWithFallback';

export default function ProjectsPage() {
  return (
    <div className="pt-28 pb-20 sm:pt-36 sm:pb-28 page-reveal">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Page Header */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Work Archive
          </span>
          <h1 className="font-serif text-4xl sm:text-5xl font-normal text-[#14181F] tracking-tight">
            All Projects
          </h1>
          <p className="mt-3 text-base text-[#4B535E] max-w-[65ch]">
            Mobile applications, web platforms, and UI/UX design prototypes. Select any project to read its full breakdown.
          </p>
        </div>

        {/* Projects Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 gap-8 lg:gap-12 text-left">
          {projects.map((project, idx) => (
            <article
              key={project.id}
              className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] hover:border-[#14181F] transition-colors duration-150 flex flex-col justify-between"
            >
              <div>
                <div className="flex items-center justify-between pb-4 border-b border-[#DDD9CE] mb-6 text-xs font-mono">
                  <span className="text-[#0F5C4D] font-medium uppercase tracking-wider">
                    0{idx + 1} • {project.category}
                  </span>
                  <span className="text-[#76808D]">
                    {project.infoGrid?.find((i) => i.label === 'Status')?.value || 'Completed'}
                  </span>
                </div>

                <Link
                  to={`/projects/${project.id}`}
                  className="block mb-6 border border-[#DDD9CE] bg-white p-2 hover:border-[#14181F] transition-colors"
                >
                  <ImageWithFallback
                    src={project.heroImage}
                    alt={project.title}
                    caption={project.subtitle}
                    tag={project.category}
                    isHero={true}
                    objectFit={project.heroObjectFit || 'cover'}
                    className="w-full h-56 sm:h-64"
                  />
                </Link>

                <h2 className="font-serif text-2xl font-normal text-[#14181F] mb-2">
                  <Link
                    to={`/projects/${project.id}`}
                    className="hover:text-[#0F5C4D] transition-colors"
                  >
                    {project.title}
                  </Link>
                </h2>

                <p className="text-sm text-[#4B535E] leading-relaxed max-w-[65ch] mb-6">
                  {project.shortDescription}
                </p>

                <div className="flex flex-wrap items-center gap-1.5 mb-6">
                  {project.techStack.slice(0, 4).map((tech, techIdx) => (
                    <span
                      key={techIdx}
                      className="px-2 py-0.5 bg-[#E8E6DF] border border-[#DDD9CE] text-[11px] font-mono text-[#14181F]"
                    >
                      {tech.name}
                    </span>
                  ))}
                </div>
              </div>

              <div className="pt-4 border-t border-[#DDD9CE] flex items-center justify-between">
                <Link
                  to={`/projects/${project.id}`}
                  className="inline-flex items-center text-xs font-mono uppercase tracking-wider px-4 py-2 bg-[#14181F] text-[#F2F1EC] hover:bg-[#0F5C4D] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
                >
                  Open Project Page
                </Link>

                {project.links?.github && !project.links.github.startsWith('[PLACEHOLDER') && (
                  <a
                    href={project.links.github}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="inline-flex items-center gap-1.5 text-xs font-mono text-[#4B535E] hover:text-[#0F5C4D] transition-colors"
                  >
                    <span>Code</span>
                    <ExternalLink className="w-3.5 h-3.5" />
                  </a>
                )}
              </div>
            </article>
          ))}
        </div>

        {/* Bottom GitHub Link */}
        <div className="mt-16 pt-8 border-t border-[#DDD9CE] text-left flex flex-col sm:flex-row sm:items-center justify-between gap-4">
          <p className="text-sm text-[#4B535E]">
            Want to browse more repositories, experiments, and source code?
          </p>
          <a
            href={developerInfo.socials.github}
            target="_blank"
            rel="noopener noreferrer"
            className="inline-flex items-center gap-2 px-5 py-3 border border-[#14181F] bg-[#FAF9F6] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-[#14181F] hover:text-[#F2F1EC] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D] self-start sm:self-auto"
          >
            <span>See more projects on GitHub</span>
            <ExternalLink className="w-3.5 h-3.5" />
          </a>
        </div>

      </div>
    </div>
  );
}
