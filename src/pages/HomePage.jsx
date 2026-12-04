import React from 'react';
import { developerInfo, projects } from '../data/portfolioData';
import { Link } from '../router';
import ImageWithFallback from '../components/ImageWithFallback';

export default function HomePage() {
  const featuredProjects = projects.slice(0, 4);

  return (
    <div className="page-reveal">
      {/* 1. Editorial Hero */}
      <section className="pt-28 pb-16 sm:pt-36 sm:pb-24 border-b border-[#DDD9CE]">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex flex-wrap items-center justify-between gap-2 pb-6 border-b border-[#DDD9CE] text-[11px] font-mono uppercase tracking-widest text-[#76808D] mb-10">
            <span>{developerInfo.location}</span>
            <span>Web • Mobile • UI/UX</span>
          </div>

          <div className="max-w-3xl text-left space-y-6">
            <h1 className="font-serif text-4xl sm:text-6xl lg:text-7xl font-normal text-[#14181F] tracking-tight leading-[1.08]">
              {developerInfo.name}
            </h1>

            <p className="font-serif text-xl sm:text-2xl text-[#14181F] font-normal leading-snug">
              {developerInfo.tagline}
            </p>

            <p className="text-base sm:text-lg text-[#4B535E] max-w-[65ch] leading-relaxed">
              {developerInfo.bio}
            </p>

            <div className="flex flex-wrap items-center gap-4 pt-4">
              <Link
                to="/contact"
                className="inline-flex items-center justify-center px-6 py-3 bg-[#0F5C4D] text-white text-xs font-mono uppercase tracking-wider hover:bg-[#0A4338] active:translate-y-[1px] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
              >
                Contact Me
              </Link>

              <Link
                to="/projects"
                className="inline-flex items-center justify-center px-5 py-3 border border-[#DDD9CE] bg-[#FAF9F6] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:border-[#14181F] active:translate-y-[1px] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
              >
                All Projects
              </Link>
            </div>
          </div>
        </div>
      </section>

      {/* 2. Featured Projects (3 to 4 projects) */}
      <section className="py-16 sm:py-24">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 mb-12 pb-6 border-b border-[#DDD9CE] text-left">
            <div>
              <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
                Selected Work
              </span>
              <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
                Featured Projects
              </h2>
            </div>

            <Link
              to="/projects"
              className="text-xs font-mono uppercase tracking-wider text-[#0F5C4D] hover:underline underline-offset-4"
            >
              View full index ({projects.length})
            </Link>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 gap-8 lg:gap-12 text-left">
            {featuredProjects.map((project, idx) => (
              <article
                key={project.id}
                className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] hover:border-[#14181F] transition-colors duration-150 flex flex-col justify-between"
              >
                <div>
                  <div className="flex items-center justify-between pb-4 border-b border-[#DDD9CE] mb-6 text-xs font-mono">
                    <span className="text-[#0F5C4D] font-medium uppercase tracking-wider">
                      0{idx + 1} • {project.category}
                    </span>
                    <span className="text-[#76808D]">Case Study</span>
                  </div>

                  <Link to={`/projects/${project.id}`} className="block mb-6 border border-[#DDD9CE] bg-white p-2 hover:border-[#14181F] transition-colors">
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

                  <h3 className="font-serif text-2xl font-normal text-[#14181F] mb-2">
                    <Link to={`/projects/${project.id}`} className="hover:text-[#0F5C4D] transition-colors">
                      {project.title}
                    </Link>
                  </h3>

                  <p className="text-sm text-[#4B535E] leading-relaxed max-w-[65ch] mb-6">
                    {project.shortDescription}
                  </p>
                </div>

                <div className="pt-4 border-t border-[#DDD9CE] flex items-center justify-between">
                  <div className="flex flex-wrap gap-1.5">
                    {project.techStack.slice(0, 3).map((tech, tIdx) => (
                      <span
                        key={tIdx}
                        className="px-2 py-0.5 bg-[#E8E6DF] border border-[#DDD9CE] text-[11px] font-mono text-[#14181F]"
                      >
                        {tech.name}
                      </span>
                    ))}
                  </div>

                  <Link
                    to={`/projects/${project.id}`}
                    className="text-xs font-mono uppercase tracking-wider text-[#0F5C4D] hover:underline underline-offset-4 shrink-0 ml-3"
                  >
                    Read Study
                  </Link>
                </div>
              </article>
            ))}
          </div>
        </div>
      </section>
    </div>
  );
}
