import React from 'react';
import { ExternalLink } from 'lucide-react';
import { projects } from '../data/portfolioData';
import ImageWithFallback from './ImageWithFallback';
import { GithubIcon } from './Icons';

export default function Hero({ project = projects[0] }) {
  const scrollToShowcase = (e) => {
    e.preventDefault();
    const element = document.querySelector('#showcase');
    if (element) {
      const offsetTop = element.getBoundingClientRect().top + window.pageYOffset - 70;
      window.scrollTo({ top: offsetTop, behavior: 'smooth' });
    }
  };

  const isExpenseTracker = project.id === 'expense-tracker';

  return (
    <section id="hero" className="relative pt-28 pb-16 sm:pt-36 sm:pb-24 border-b border-[#DDD9CE] page-reveal">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Top Editorial Folio Header */}
        <div className="flex flex-wrap items-center justify-between gap-2 pb-6 border-b border-[#DDD9CE] text-[11px] font-mono uppercase tracking-widest text-[#76808D] mb-10">
          <span>{project.label || "Case Study • Production Build"}</span>
          <span>Archival Index / {project.category}</span>
        </div>

        {/* Off-center Editorial Grid */}
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-10 lg:gap-14 items-start">
          
          {/* Left Column: Big Type-Led Story (7 cols) */}
          <div className="lg:col-span-7 space-y-6 text-left">
            
            <h1 className="font-serif text-4xl sm:text-6xl lg:text-7xl font-normal text-[#14181F] tracking-tight leading-[1.08]">
              {project.title}
            </h1>

            <p className="font-serif text-xl sm:text-2xl text-[#14181F] font-normal leading-snug">
              {project.subtitle}
            </p>

            <div className="pt-1">
              <p className="text-base sm:text-lg text-[#4B535E] max-w-[65ch] leading-relaxed">
                {project.shortDescription}
              </p>
            </div>

            {/* Editorial Metadata Specification Strip */}
            <div className="pt-4 border-t border-[#DDD9CE] grid grid-cols-2 sm:grid-cols-3 gap-4">
              <div>
                <dt className="text-[10px] font-mono uppercase tracking-wider text-[#76808D]">Primary Stack</dt>
                <dd className="text-xs font-mono font-medium text-[#14181F] mt-0.5">
                  {project.techStack.slice(0, 2).map(t => t.name).join(' & ')}
                </dd>
              </div>
              <div>
                <dt className="text-[10px] font-mono uppercase tracking-wider text-[#76808D]">State Model</dt>
                <dd className="text-xs font-mono font-medium text-[#14181F] mt-0.5">
                  {isExpenseTracker ? "Provider & ChangeNotifier" : "React State Hooks"}
                </dd>
              </div>
              <div>
                <dt className="text-[10px] font-mono uppercase tracking-wider text-[#76808D]">Deployment</dt>
                <dd className="text-xs font-mono font-medium text-[#14181F] mt-0.5">
                  {isExpenseTracker ? "Android & iOS" : "Web Platform"}
                </dd>
              </div>
            </div>

            {/* Action Buttons */}
            <div className="flex flex-wrap items-center gap-4 pt-4">
              <a
                href="#showcase"
                onClick={scrollToShowcase}
                className="inline-flex items-center justify-center px-6 py-3 bg-[#0F5C4D] text-white text-xs font-medium tracking-wide uppercase hover:bg-[#0A4338] active:translate-y-[1px] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
              >
                Inspect Screenshots
              </a>

              {project.links?.github && (
                <a
                  href={project.links.github}
                  target={project.links.github === 'YOUR_GITHUB_REPOSITORY_URL' || project.links.github === '#' ? '_self' : '_blank'}
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-2 px-5 py-3 border border-[#DDD9CE] bg-white text-[#14181F] text-xs font-medium tracking-wide uppercase hover:border-[#14181F] hover:bg-[#FAF9F6] active:translate-y-[1px] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
                >
                  <GithubIcon className="w-4 h-4 text-[#14181F]" />
                  <span>View Repository</span>
                  <ExternalLink className="w-3.5 h-3.5 text-[#76808D]" />
                </a>
              )}
            </div>

          </div>

          {/* Right Column: Plain Screenshot Plate (5 cols) */}
          <div className="lg:col-span-5">
            <figure className="text-left">
              <div className="bg-[#FAF9F6] p-3 sm:p-4 border border-[#DDD9CE]">
                <ImageWithFallback
                  src={project.heroImage}
                  alt={`${project.title} Interface Plate`}
                  caption={project.subtitle}
                  tag={project.category}
                  isHero={true}
                  objectFit={project.heroObjectFit || "contain"}
                  className="w-full"
                />
              </div>
              <figcaption className="mt-3 text-xs text-[#4B535E] leading-normal flex items-start gap-2">
                <span className="font-mono text-[11px] text-[#0F5C4D] font-semibold shrink-0">Plate 01.</span>
                <span>
                  {isExpenseTracker 
                    ? "Full interface overview on physical device: ledger balance, budget utilization, and recent debit/credit entries."
                    : "Desktop viewport overview: job catalog search, categorical filters, and remote company listings."}
                </span>
              </figcaption>
            </figure>
          </div>

        </div>

      </div>
    </section>
  );
}
