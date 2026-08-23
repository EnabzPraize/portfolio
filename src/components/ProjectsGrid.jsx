import React from 'react';
import { Layers, ArrowRight, Sparkles, Smartphone, Globe, ExternalLink } from 'lucide-react';
import { projects } from '../data/portfolioData';
import ImageWithFallback from './ImageWithFallback';

export default function ProjectsGrid({ activeProjectId, onSelectProject }) {
  const scrollToCaseStudy = (projectId) => {
    onSelectProject(projectId);
    const element = document.querySelector('#case-study');
    if (element) {
      const offsetTop = element.getBoundingClientRect().top + window.pageYOffset - 80;
      window.scrollTo({ top: offsetTop, behavior: 'smooth' });
    }
  };

  return (
    <section id="projects" className="py-20 lg:py-28 bg-slate-950 border-b border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Title */}
        <div className="max-w-3xl mx-auto text-center mb-16">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-indigo-500/10 border border-indigo-500/20 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <Layers className="w-3.5 h-3.5" />
            <span>Developer Portfolio</span>
          </div>
          <h2 className="text-3xl sm:text-5xl font-extrabold text-white tracking-tight">
            Featured Projects Showcase
          </h2>
          <p className="mt-4 text-base sm:text-lg text-slate-400">
            Explore case studies of mobile applications and web platforms engineered for performance and clean user experience.
          </p>
        </div>

        {/* Projects Grid: 2 Columns on Desktop & Tablet, 1 Column on Mobile */}
        <div className="grid grid-cols-1 md:grid-cols-2 gap-8 lg:gap-10">
          {projects.map((project) => {
            const isActive = project.id === activeProjectId;
            const isMobile = project.category === "Mobile Application";

            return (
              <div
                key={project.id}
                className={`p-6 sm:p-8 rounded-3xl bg-slate-900/70 border transition-all duration-300 flex flex-col justify-between group ${
                  isActive 
                    ? 'border-indigo-500 shadow-2xl shadow-indigo-600/10 bg-slate-900' 
                    : 'border-slate-800 hover:border-indigo-500/40 hover:bg-slate-900/90'
                }`}
              >
                <div>
                  {/* Thumbnail Image Container */}
                  <div 
                    onClick={() => scrollToCaseStudy(project.id)}
                    className="relative mb-6 cursor-pointer overflow-hidden rounded-2xl border border-slate-800 bg-slate-950/80 group-hover:border-indigo-500/30 transition-colors"
                  >
                    <ImageWithFallback
                      src={project.heroImage}
                      alt={project.title}
                      caption={project.subtitle}
                      tag={project.category}
                      isHero={true}
                      objectFit={project.heroObjectFit || "cover"}
                      className="w-full h-64 sm:h-72"
                    />

                    <div className="absolute top-4 left-4 z-10">
                      <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-slate-950/90 backdrop-blur-md border border-slate-800 text-xs font-mono font-medium text-slate-300">
                        {isMobile ? <Smartphone className="w-3.5 h-3.5 text-indigo-400" /> : <Globe className="w-3.5 h-3.5 text-cyan-400" />}
                        {project.category}
                      </span>
                    </div>

                    {isActive && (
                      <div className="absolute top-4 right-4 z-10">
                        <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-full bg-indigo-600 text-white text-[11px] font-mono font-semibold shadow-lg">
                          <Sparkles className="w-3 h-3" />
                          Viewing Case Study
                        </span>
                      </div>
                    )}
                  </div>

                  {/* Project Title */}
                  <h3 
                    onClick={() => scrollToCaseStudy(project.id)}
                    className="text-2xl font-bold text-white mb-3 group-hover:text-indigo-300 transition-colors cursor-pointer text-left"
                  >
                    {project.title}
                  </h3>

                  {/* Short Description */}
                  <p className="text-sm text-slate-400 leading-relaxed text-left mb-6 line-clamp-3">
                    {project.shortDescription}
                  </p>

                  {/* Tech Tags */}
                  <div className="flex flex-wrap items-center gap-2 mb-6">
                    {project.techStack.slice(0, 4).map((tech, idx) => (
                      <span
                        key={idx}
                        className="px-2.5 py-1 rounded-lg bg-slate-800/80 border border-slate-700/60 text-xs font-mono text-slate-300"
                      >
                        {tech.name}
                      </span>
                    ))}
                    {project.techStack.length > 4 && (
                      <span className="px-2 py-1 text-xs font-mono text-slate-500">
                        +{project.techStack.length - 4} more
                      </span>
                    )}
                  </div>
                </div>

                {/* Card Actions */}
                <div className="pt-4 border-t border-slate-800/60 flex items-center justify-between">
                  <button
                    onClick={() => scrollToCaseStudy(project.id)}
                    className={`inline-flex items-center gap-2 px-5 py-2.5 rounded-xl font-semibold text-xs transition-all ${
                      isActive
                        ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/20'
                        : 'bg-slate-800 hover:bg-indigo-600 text-slate-200 hover:text-white border border-slate-700 hover:border-indigo-500'
                    }`}
                  >
                    <span>View Case Study</span>
                    <ArrowRight className="w-3.5 h-3.5" />
                  </button>

                  {project.links?.github && project.links.github !== '#' && project.links.github !== 'YOUR_GITHUB_REPOSITORY_URL' && (
                    <a
                      href={project.links.github}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="p-2 rounded-lg text-slate-400 hover:text-white hover:bg-slate-800 transition-colors"
                      title="GitHub Repository"
                    >
                      <ExternalLink className="w-4 h-4" />
                    </a>
                  )}
                </div>
              </div>
            );
          })}
        </div>

      </div>
    </section>
  );
}
