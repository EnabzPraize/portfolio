import React from 'react';
import { ArrowLeft, ExternalLink } from 'lucide-react';
import { projects } from '../data/portfolioData';
import { Link } from '../router';
import ImageWithFallback from '../components/ImageWithFallback';
import ProjectInfo from '../components/ProjectInfo';
import ProjectOverview from '../components/ProjectOverview';
import KeyFeatures from '../components/KeyFeatures';
import TechStack from '../components/TechStack';
import AppShowcase from '../components/AppShowcase';
import TechnicalHighlights from '../components/TechnicalHighlights';
import DevelopmentProcess from '../components/DevelopmentProcess';
import ChallengesSolutions from '../components/ChallengesSolutions';
import ProjectOutcome from '../components/ProjectOutcome';
import ProjectLinks from '../components/ProjectLinks';

function isRealUrl(url) {
  return Boolean(url && url.trim() !== '' && !url.startsWith('[PLACEHOLDER') && url !== '#');
}

export default function ProjectDetailPage({ projectId }) {
  const project = projects.find((p) => p.id === projectId);

  if (!project) {
    return (
      <div className="pt-32 pb-24 max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-left page-reveal">
        <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] block mb-2">
          404 • Not Found
        </span>
        <h1 className="font-serif text-4xl text-[#14181F] mb-4">Project not found</h1>
        <p className="text-base text-[#4B535E] mb-8">
          The project page you requested does not exist.
        </p>
        <Link
          to="/projects"
          className="inline-flex items-center gap-2 px-5 py-3 bg-[#14181F] text-[#F2F1EC] text-xs font-mono uppercase tracking-wider hover:bg-[#0F5C4D] transition-colors"
        >
          <ArrowLeft className="w-4 h-4" />
          <span>Back to Projects</span>
        </Link>
      </div>
    );
  }

  const hasLiveDemo = Boolean(project.links?.liveDemo && project.links.liveDemo.trim() !== '');
  const hasGithub = Boolean(project.links?.github && project.links.github.trim() !== '');
  const hasFigma = Boolean(project.links?.figma && project.links.figma.trim() !== '');

  return (
    <div className="page-reveal">
      {/* Top Hero & Core Case Study Brief */}
      <section className="pt-28 pb-16 sm:pt-36 sm:pb-20 border-b border-[#DDD9CE]">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          
          {/* Back Breadcrumb */}
          <div className="pb-6 border-b border-[#DDD9CE] mb-10 flex flex-wrap items-center justify-between gap-4">
            <Link
              to="/projects"
              className="inline-flex items-center gap-2 text-xs font-mono uppercase tracking-wider text-[#4B535E] hover:text-[#0F5C4D] transition-colors"
            >
              <ArrowLeft className="w-3.5 h-3.5" />
              <span>Back to Projects</span>
            </Link>
            <span className="font-mono text-[11px] uppercase tracking-widest text-[#76808D]">
              {project.label || project.category}
            </span>
          </div>

          <div className="grid grid-cols-1 lg:grid-cols-12 gap-10 lg:gap-14 items-start text-left">
            {/* Left: Summary, Role, Tools, Links */}
            <div className="lg:col-span-7 space-y-6">
              <h1 className="font-serif text-4xl sm:text-5xl lg:text-6xl font-normal text-[#14181F] tracking-tight leading-[1.08]">
                {project.title}
              </h1>

              <p className="font-serif text-xl text-[#14181F] font-normal leading-snug">
                {project.subtitle}
              </p>

              <p className="text-base sm:text-lg text-[#4B535E] max-w-[65ch] leading-relaxed">
                {project.shortDescription}
              </p>

              {/* Role & Tools Summary */}
              <div className="pt-6 border-t border-[#DDD9CE] grid grid-cols-1 sm:grid-cols-2 gap-6">
                <div>
                  <dt className="text-[10px] font-mono uppercase tracking-wider text-[#76808D]">My Role</dt>
                  <dd className="text-sm font-medium text-[#14181F] mt-1">
                    {project.role || "Developer & Designer"}
                  </dd>
                </div>
                <div>
                  <dt className="text-[10px] font-mono uppercase tracking-wider text-[#76808D]">Tools Used</dt>
                  <dd className="text-xs font-mono text-[#14181F] mt-1 leading-relaxed">
                    {project.techStack.map((t) => t.name).join(', ')}
                  </dd>
                </div>
              </div>

              {/* Direct Links (Live Site, Code, Figma) */}
              <div className="pt-4 flex flex-wrap items-center gap-3">
                {hasLiveDemo && (
                  isRealUrl(project.links.liveDemo) ? (
                    <a
                      href={project.links.liveDemo}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-2 px-5 py-3 bg-[#0F5C4D] text-white text-xs font-mono uppercase tracking-wider hover:bg-[#0A4338] transition-colors"
                    >
                      <span>Live Site</span>
                      <ExternalLink className="w-3.5 h-3.5" />
                    </a>
                  ) : (
                    <span className="px-4 py-2.5 border border-dashed border-[#C6C1B3] bg-[#FAF9F6] text-xs font-mono text-[#76808D]">
                      Live Site: {project.links.liveDemo}
                    </span>
                  )
                )}

                {hasGithub && (
                  isRealUrl(project.links.github) ? (
                    <a
                      href={project.links.github}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="inline-flex items-center gap-2 px-5 py-3 border border-[#14181F] bg-[#FAF9F6] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-[#14181F] hover:text-[#F2F1EC] transition-colors"
                    >
                      <span>Source Code</span>
                      <ExternalLink className="w-3.5 h-3.5" />
                    </a>
                  ) : (
                    <span className="px-4 py-2.5 border border-dashed border-[#C6C1B3] bg-[#FAF9F6] text-xs font-mono text-[#76808D]">
                      Code: {project.links.github}
                    </span>
                  )
                )}

                {hasFigma && (
                  isRealUrl(project.links.figma) ? (
                    project.links.figma.startsWith('/') ? (
                      <Link
                        to={project.links.figma}
                        className="inline-flex items-center gap-2 px-5 py-3 bg-[#0F5C4D] text-white text-xs font-mono uppercase tracking-wider hover:bg-[#0A4338] transition-colors"
                      >
                        <span>Figma Prototype</span>
                      </Link>
                    ) : (
                      <a
                        href={project.links.figma}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="inline-flex items-center gap-2 px-5 py-3 bg-[#0F5C4D] text-white text-xs font-mono uppercase tracking-wider hover:bg-[#0A4338] transition-colors"
                      >
                        <span>Figma Prototype</span>
                        <ExternalLink className="w-3.5 h-3.5" />
                      </a>
                    )
                  ) : (
                    <span className="px-4 py-2.5 border border-dashed border-[#C6C1B3] bg-[#FAF9F6] text-xs font-mono text-[#76808D]">
                      Figma: {project.links.figma}
                    </span>
                  )
                )}
              </div>
            </div>

            {/* Right: Hero Plate */}
            <div className="lg:col-span-5">
              <figure>
                <div className="bg-[#FAF9F6] p-3 sm:p-4 border border-[#DDD9CE]">
                  <ImageWithFallback
                    src={project.heroImage}
                    alt={`${project.title} Preview`}
                    caption={project.subtitle}
                    tag={project.category}
                    isHero={true}
                    objectFit={project.heroObjectFit || 'contain'}
                    className="w-full"
                  />
                </div>
                <figcaption className="mt-3 text-xs text-[#4B535E] leading-normal">
                  <span className="font-mono text-[11px] text-[#0F5C4D] font-semibold mr-2">Plate 01.</span>
                  {project.subtitle}
                </figcaption>
              </figure>
            </div>
          </div>
        </div>
      </section>

      {/* Info Strip */}
      {project.infoGrid && <ProjectInfo project={project} />}

      {/* The Problem & What I Learned */}
      {(project.problem || project.whatILearned) && (
        <section className="py-16 sm:py-20 border-b border-[#DDD9CE]">
          <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div className="grid grid-cols-1 md:grid-cols-2 gap-8 lg:gap-12 text-left">
              {project.problem && (
                <div className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] space-y-3">
                  <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block">
                    The Problem
                  </span>
                  <h2 className="font-serif text-2xl font-normal text-[#14181F]">
                    What needed solving
                  </h2>
                  <p className="text-sm sm:text-base text-[#4B535E] leading-relaxed max-w-[60ch]">
                    {project.problem}
                  </p>
                </div>
              )}

              {project.whatILearned && (
                <div className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] space-y-3">
                  <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block">
                    Reflection
                  </span>
                  <h2 className="font-serif text-2xl font-normal text-[#14181F]">
                    What I learned
                  </h2>
                  <p className="text-sm sm:text-base text-[#4B535E] leading-relaxed max-w-[60ch]">
                    {project.whatILearned}
                  </p>
                </div>
              )}
            </div>
          </div>
        </section>
      )}

      {/* Existing Deep-Dive Case Study Sections (Preserved for Expense Tracker & Job Board) */}
      {project.overview && <ProjectOverview project={project} />}
      {project.features && <KeyFeatures project={project} />}
      {project.techStack && <TechStack project={project} />}
      {project.screenshots && <AppShowcase project={project} />}
      {project.technicalHighlights && <TechnicalHighlights project={project} />}
      {project.processSteps && <DevelopmentProcess project={project} />}
      {project.challenges && <ChallengesSolutions project={project} />}
      {project.outcome && <ProjectOutcome project={project} />}
      <ProjectLinks project={project} />
    </div>
  );
}
