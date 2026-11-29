import React from 'react';
import { ExternalLink } from 'lucide-react';
import { projects } from '../data/portfolioData';
import ImageWithFallback from './ImageWithFallback';

export default function ProjectsGrid({ activeProjectId, onSelectProject }) {
  const scrollToCaseStudy = (projectId) => {
    onSelectProject(projectId);
    const element = document.querySelector('#case-study');
    if (element) {
      const offsetTop = element.getBoundingClientRect().top + window.pageYOffset - 70;
      window.scrollTo({ top: offsetTop, behavior: 'smooth' });
    }
  };

  return (
    <section id="projects" className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Editorial Section Header */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Index / 01
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            Selected Case Studies
          </h2>
          <p className="mt-2 text-base text-[#4B535E] max-w-[65ch]">
            In-depth documentation of completed applications, architectural decisions, and technical implementations.
          </p>
        </div>

        {/* Editorial Case Study Cards */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-8 lg:gap-12">
          {projects.map((project, idx) => {
            const isActive = project.id === activeProjectId;

            return (
              <article
                key={project.id}
                className={`p-6 sm:p-8 bg-[#FAF9F6] border text-left transition-colors duration-200 flex flex-col justify-between ${
                  isActive 
                    ? 'border-[#14181F] ring-1 ring-[#14181F]' 
                    : 'border-[#DDD9CE] hover:border-[#76808D]'
                }`}
              >
                <div>
                  {/* Card Header Info */}
                  <div className="flex items-center justify-between pb-4 border-b border-[#DDD9CE] mb-6 text-xs font-mono">
                    <span className="text-[#0F5C4D] font-medium uppercase tracking-wider">
                      Study 0{idx + 1} • {project.category}
                    </span>
                    {isActive ? (
                      <span className="text-[#14181F] font-semibold uppercase tracking-wider bg-[#E5EFEA] text-[#0F5C4D] px-2 py-0.5 border border-[#0F5C4D]/20">
                        Active Study
                      </span>
                    ) : (
                      <span className="text-[#76808D]">Available</span>
                    )}
                  </div>

                  {/* Thumbnail Plate */}
                  <div 
                    onClick={() => scrollToCaseStudy(project.id)}
                    className="cursor-pointer mb-6 border border-[#DDD9CE] bg-white p-2 hover:border-[#14181F] transition-colors"
                  >
                    <ImageWithFallback
                      src={project.heroImage}
                      alt={project.title}
                      caption={project.subtitle}
                      tag={project.category}
                      isHero={true}
                      objectFit={project.heroObjectFit || "cover"}
                      className="w-full h-56 sm:h-64"
                    />
                  </div>

                  {/* Title & Description */}
                  <h3 
                    onClick={() => scrollToCaseStudy(project.id)}
                    className="font-serif text-2xl font-normal text-[#14181F] hover:text-[#0F5C4D] transition-colors cursor-pointer mb-3"
                  >
                    {project.title}
                  </h3>

                  <p className="text-sm text-[#4B535E] leading-relaxed max-w-[65ch] mb-6">
                    {project.shortDescription}
                  </p>

                  {/* Tech Stack Tags */}
                  <div className="flex flex-wrap items-center gap-1.5 mb-6">
                    {project.techStack.slice(0, 4).map((tech, techIdx) => (
                      <span
                        key={techIdx}
                        className="px-2 py-0.5 bg-[#E8E6DF] border border-[#DDD9CE] text-[11px] font-mono text-[#14181F]"
                      >
                        {tech.name}
                      </span>
                    ))}
                    {project.techStack.length > 4 && (
                      <span className="px-1.5 py-0.5 text-[11px] font-mono text-[#76808D]">
                        +{project.techStack.length - 4} more
                      </span>
                    )}
                  </div>
                </div>

                {/* Card Action Strip */}
                <div className="pt-4 border-t border-[#DDD9CE] flex items-center justify-between">
                  <button
                    type="button"
                    onClick={() => scrollToCaseStudy(project.id)}
                    className={`inline-flex items-center text-xs font-mono uppercase tracking-wider px-4 py-2 transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D] ${
                      isActive
                        ? 'bg-[#14181F] text-[#F2F1EC] hover:bg-[#0F5C4D]'
                        : 'border border-[#14181F] text-[#14181F] hover:bg-[#14181F] hover:text-[#F2F1EC]'
                    }`}
                  >
                    {isActive ? "Reading Current Case Study" : "Open Case Study"}
                  </button>

                  {project.links?.github && project.links.github !== '#' && project.links.github !== 'YOUR_GITHUB_REPOSITORY_URL' && (
                    <a
                      href={project.links.github}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-1.5 text-xs font-mono text-[#4B535E] hover:text-[#0F5C4D] transition-colors"
                      title="GitHub Repository"
                    >
                      <span>Repository</span>
                      <ExternalLink className="w-3.5 h-3.5" />
                    </a>
                  )}
                </div>
              </article>
            );
          })}
        </div>

      </div>
    </section>
  );
}
