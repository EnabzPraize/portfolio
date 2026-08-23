import React from 'react';
import { ExternalLink, Sparkles, Layers, ShieldCheck, ArrowRight, Code2 } from 'lucide-react';
import { projects } from '../data/portfolioData';
import ImageWithFallback from './ImageWithFallback';
import { GithubIcon } from './Icons';

export default function Hero({ project = projects[0] }) {
  const scrollToShowcase = (e) => {
    e.preventDefault();
    const element = document.querySelector('#showcase');
    if (element) {
      const offsetTop = element.getBoundingClientRect().top + window.pageYOffset - 80;
      window.scrollTo({ top: offsetTop, behavior: 'smooth' });
    }
  };

  const isMobile = project.category === "Mobile Application";

  return (
    <section id="hero" className="relative pt-32 pb-20 lg:pt-40 lg:pb-28 overflow-hidden">
      {/* Background Ambient Glow Effects */}
      <div className="absolute top-1/4 left-1/2 -translate-x-1/2 w-[600px] h-[350px] bg-indigo-600/15 blur-[120px] rounded-full pointer-events-none -z-10" />
      <div className="absolute top-1/3 right-10 w-[300px] h-[300px] bg-emerald-500/10 blur-[100px] rounded-full pointer-events-none -z-10" />

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-12 lg:gap-10 items-center">
          
          {/* Left Column: Text & CTAs */}
          <div className="lg:col-span-6 space-y-6 text-left">
            
            {/* Small Label */}
            <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-indigo-500/10 border border-indigo-500/20 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider">
              <Sparkles className="w-3.5 h-3.5" />
              <span>{project.label}</span>
            </div>

            {/* Large Heading */}
            <h1 className="text-4xl sm:text-5xl lg:text-6xl font-extrabold text-white tracking-tight leading-[1.15]">
              {project.title}
            </h1>

            {/* Subtitle */}
            <p className="text-xl sm:text-2xl font-medium text-slate-300 leading-relaxed">
              {project.subtitle}
            </p>

            {/* Intro Paragraph */}
            <p className="text-base text-slate-400 max-w-2xl leading-relaxed">
              {project.shortDescription}
            </p>

            {/* Feature Badges */}
            <div className="flex flex-wrap items-center gap-3 pt-2">
              {project.techStack.slice(0, 3).map((tech, idx) => (
                <div key={idx} className="flex items-center gap-1.5 px-3 py-1 rounded-lg bg-slate-900 border border-slate-800 text-xs font-mono text-slate-300">
                  <span className={`w-2 h-2 rounded-full ${idx === 0 ? 'bg-cyan-400' : idx === 1 ? 'bg-amber-400' : 'bg-emerald-400'}`} />
                  {tech.name}
                </div>
              ))}
            </div>

            {/* CTA Buttons */}
            <div className="flex flex-wrap items-center gap-4 pt-4">
              <a
                href="#showcase"
                onClick={scrollToShowcase}
                className="inline-flex items-center gap-2.5 px-6 py-3.5 rounded-xl bg-indigo-600 hover:bg-indigo-500 text-white font-semibold text-sm transition-all shadow-lg shadow-indigo-600/25 active:scale-95"
              >
                <span>Explore Showcase</span>
                <ArrowRight className="w-4 h-4" />
              </a>

              {project.links?.github && (
                <a
                  href={project.links.github}
                  target={project.links.github === 'YOUR_GITHUB_REPOSITORY_URL' || project.links.github === '#' ? '_self' : '_blank'}
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-2.5 px-6 py-3.5 rounded-xl bg-slate-900 hover:bg-slate-800 border border-slate-800 text-slate-200 hover:text-white font-semibold text-sm transition-all active:scale-95"
                >
                  <GithubIcon className="w-4 h-4" />
                  <span>View GitHub</span>
                  <ExternalLink className="w-3.5 h-3.5 text-slate-400" />
                </a>
              )}
            </div>

          </div>

          {/* Right Column: Prominent Showcase Image Display */}
          <div className="lg:col-span-6 relative flex justify-center w-full">
            
            {/* Technical Floating Badge Top-Right */}
            <div className="absolute -top-6 right-0 z-20 hidden sm:flex items-center gap-3 p-3 rounded-xl glass-panel shadow-sm">
              <div className="w-8 h-8 rounded-lg bg-cyan-500/20 border border-cyan-500/30 flex items-center justify-center text-cyan-400">
                <Layers className="w-4 h-4" />
              </div>
              <div>
                <p className="text-[10px] font-mono text-slate-400 uppercase">Category</p>
                <p className="text-xs font-bold text-white">{project.category}</p>
              </div>
            </div>

            {/* Technical Floating Badge Bottom-Left */}
            <div className="absolute -bottom-6 left-0 z-20 hidden sm:flex items-center gap-3 p-3 rounded-xl glass-panel shadow-sm">
              <div className="w-8 h-8 rounded-lg bg-indigo-500/20 border border-indigo-500/30 flex items-center justify-center text-indigo-400">
                <Code2 className="w-4 h-4" />
              </div>
              <div>
                <p className="text-[10px] font-mono text-slate-400 uppercase">Architecture</p>
                <p className="text-xs font-bold text-white">{project.techStack[0]?.name || "Component Based"}</p>
              </div>
            </div>

            {/* Spacious Container preserving original aspect ratio */}
            <div className="w-full max-w-xl lg:max-w-2xl p-2 sm:p-4 rounded-3xl bg-slate-900/40 border border-slate-800/60 shadow-sm backdrop-blur-sm flex items-center justify-center">
              <ImageWithFallback
                src={project.heroImage}
                alt={`${project.title} Preview`}
                caption={project.subtitle}
                tag={project.label}
                isHero={true}
                objectFit={project.heroObjectFit || "contain"}
                className="w-full h-auto max-h-[550px]"
              />
            </div>

          </div>

        </div>
      </div>
    </section>
  );
}
