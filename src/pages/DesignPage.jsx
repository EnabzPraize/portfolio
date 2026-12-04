import React from 'react';
import { ExternalLink } from 'lucide-react';
import { projects } from '../data/portfolioData';
import { Link } from '../router';
import ImageWithFallback from '../components/ImageWithFallback';

export default function DesignPage() {
  const designProjects = projects.filter((p) => p.category === 'UI/UX Design');

  return (
    <div className="pt-28 pb-20 sm:pt-36 sm:pb-28 page-reveal">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Page Header */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            UI/UX Design
          </span>
          <h1 className="font-serif text-4xl sm:text-5xl font-normal text-[#14181F] tracking-tight">
            Interface Prototypes & Design Work
          </h1>
          <p className="mt-3 text-base text-[#4B535E] max-w-[65ch]">
            Wireframes, user flows, and interactive Figma prototypes created with a focus on clarity and usability.
          </p>
        </div>

        {/* Prototypes List */}
        <div className="space-y-12 text-left">
          {designProjects.map((project, idx) => {
            const hasRealFigma =
              project.links?.figma &&
              !project.links.figma.startsWith('[PLACEHOLDER') &&
              project.links.figma !== '';

            return (
              <article
                key={project.id}
                className="p-6 sm:p-10 bg-[#FAF9F6] border border-[#DDD9CE] grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-12 items-start"
              >
                {/* Left: Preview Plate */}
                <div className="lg:col-span-5">
                  <Link
                    to={`/projects/${project.id}`}
                    className="block border border-[#DDD9CE] bg-white p-2 hover:border-[#14181F] transition-colors"
                  >
                    <ImageWithFallback
                      src={project.heroImage}
                      alt={project.title}
                      caption={project.subtitle}
                      tag={project.category}
                      isHero={true}
                      objectFit={project.heroObjectFit || 'cover'}
                      className="w-full h-60 sm:h-72"
                    />
                  </Link>
                </div>

                {/* Right: Design Notes & Links */}
                <div className="lg:col-span-7 space-y-5">
                  <div className="flex items-center justify-between pb-3 border-b border-[#DDD9CE] text-xs font-mono">
                    <span className="text-[#0F5C4D] font-medium uppercase tracking-wider">
                      Prototype 0{idx + 1}
                    </span>
                    <span className="text-[#76808D]">Figma</span>
                  </div>

                  <h2 className="font-serif text-3xl font-normal text-[#14181F]">
                    <Link to={`/projects/${project.id}`} className="hover:text-[#0F5C4D] transition-colors">
                      {project.title}
                    </Link>
                  </h2>

                  <p className="text-sm sm:text-base text-[#4B535E] leading-relaxed max-w-[65ch]">
                    {project.shortDescription}
                  </p>

                  {/* Short Note */}
                  <div className="border-l-2 border-[#0F5C4D] pl-4 py-1 bg-[#F2F1EC]/60">
                    <span className="font-mono text-[10px] uppercase tracking-wider text-[#76808D] block mb-1">
                      Design Note
                    </span>
                    <p className="text-xs sm:text-sm text-[#14181F] leading-relaxed">
                      {project.designNote || project.whatILearned}
                    </p>
                  </div>

                  {/* Tools */}
                  <div className="flex flex-wrap gap-1.5 pt-1">
                    {project.techStack.map((tech, tIdx) => (
                      <span
                        key={tIdx}
                        className="px-2 py-0.5 bg-[#E8E6DF] border border-[#DDD9CE] text-[11px] font-mono text-[#14181F]"
                      >
                        {tech.name}
                      </span>
                    ))}
                  </div>

                  {/* Actions */}
                  <div className="pt-4 border-t border-[#DDD9CE] flex flex-wrap items-center gap-4">
                    <Link
                      to={`/projects/${project.id}`}
                      className="inline-flex items-center px-5 py-2.5 bg-[#14181F] text-[#F2F1EC] text-xs font-mono uppercase tracking-wider hover:bg-[#0F5C4D] transition-colors"
                    >
                      View Case Study
                    </Link>

                    {hasRealFigma ? (
                      project.links.figma.startsWith('/') ? (
                        <Link
                          to={project.links.figma}
                          className="inline-flex items-center gap-1.5 px-4 py-2.5 border border-[#14181F] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-[#14181F] hover:text-[#F2F1EC] transition-colors"
                        >
                          <span>Open in Figma</span>
                        </Link>
                      ) : (
                        <a
                          href={project.links.figma}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="inline-flex items-center gap-1.5 px-4 py-2.5 border border-[#14181F] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-[#14181F] hover:text-[#F2F1EC] transition-colors"
                        >
                          <span>Open in Figma</span>
                          <ExternalLink className="w-3.5 h-3.5" />
                        </a>
                      )
                    ) : (
                      <span className="text-xs font-mono text-[#76808D]">
                        Figma: {project.links?.figma || '[PLACEHOLDER: Add Figma link]'}
                      </span>
                    )}
                  </div>
                </div>
              </article>
            );
          })}
        </div>

      </div>
    </div>
  );
}
