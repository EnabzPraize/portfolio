import React from 'react';
import { ExternalLink, Sparkles, Layers, ShieldCheck, ArrowRight } from 'lucide-react';
import { projectData } from '../data/portfolioData';
import ImageWithFallback from './ImageWithFallback';
import { GithubIcon } from './Icons';

export default function Hero() {
  const scrollToShowcase = (e) => {
    e.preventDefault();
    const element = document.querySelector('#showcase');
    if (element) {
      const offsetTop = element.getBoundingClientRect().top + window.pageYOffset - 80;
      window.scrollTo({ top: offsetTop, behavior: 'smooth' });
    }
  };

  return (
    <section id="hero" className="relative pt-32 pb-20 lg:pt-40 lg:pb-28 overflow-hidden">
      {/* Background Ambient Glow Effects */}
      <div className="absolute top-1/4 left-1/2 -translate-x-1/2 w-[600px] h-[350px] bg-indigo-600/15 blur-[120px] rounded-full pointer-events-none -z-10" />
      <div className="absolute top-1/3 right-10 w-[300px] h-[300px] bg-emerald-500/10 blur-[100px] rounded-full pointer-events-none -z-10" />

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-12 lg:gap-8 items-center">
          
          {/* Left Column: Text & CTAs */}
          <div className="lg:col-span-7 space-y-6 text-left">
            
            {/* Small Label */}
            <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-indigo-500/10 border border-indigo-500/20 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider">
              <Sparkles className="w-3.5 h-3.5" />
              <span>{projectData.label}</span>
            </div>

            {/* Large Heading */}
            <h1 className="text-4xl sm:text-5xl lg:text-6xl font-extrabold text-white tracking-tight leading-[1.15]">
              {projectData.title}
            </h1>

            {/* Subtitle */}
            <p className="text-xl sm:text-2xl font-medium text-slate-300 leading-relaxed">
              {projectData.subtitle}
            </p>

            {/* Intro Paragraph */}
            <p className="text-base text-slate-400 max-w-2xl leading-relaxed">
              {projectData.shortDescription}
            </p>

            {/* Feature Badges */}
            <div className="flex flex-wrap items-center gap-3 pt-2">
              <div className="flex items-center gap-1.5 px-3 py-1 rounded-lg bg-slate-900 border border-slate-800 text-xs font-mono text-slate-300">
                <span className="w-2 h-2 rounded-full bg-cyan-400" />
                Flutter & Dart
              </div>
              <div className="flex items-center gap-1.5 px-3 py-1 rounded-lg bg-slate-900 border border-slate-800 text-xs font-mono text-slate-300">
                <span className="w-2 h-2 rounded-full bg-amber-400" />
                Firebase Cloud Sync
              </div>
              <div className="flex items-center gap-1.5 px-3 py-1 rounded-lg bg-slate-900 border border-slate-800 text-xs font-mono text-slate-300">
                <span className="w-2 h-2 rounded-full bg-emerald-400" />
                Provider State
              </div>
            </div>

            {/* CTA Buttons (Only Explore Showcase & GitHub repository placeholder) */}
            <div className="flex flex-wrap items-center gap-4 pt-4">
              <a
                href="#showcase"
                onClick={scrollToShowcase}
                className="inline-flex items-center gap-2.5 px-6 py-3.5 rounded-xl bg-indigo-600 hover:bg-indigo-500 text-white font-semibold text-sm transition-all shadow-lg shadow-indigo-600/25 active:scale-95"
              >
                <span>Explore Showcase</span>
                <ArrowRight className="w-4 h-4" />
              </a>

              {projectData.links.github && (
                <a
                  href={projectData.links.github}
                  target={projectData.links.github === 'YOUR_GITHUB_REPOSITORY_URL' ? '_self' : '_blank'}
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

          {/* Right Column: App Mockup Preview Area with Floating Technical Cards */}
          <div className="lg:col-span-5 relative flex justify-center">
            
            {/* Technical Floating Card Top-Right */}
            <div className="absolute -top-4 -right-2 sm:-right-4 z-20 hidden sm:flex items-center gap-3 p-3.5 rounded-xl glass-panel shadow-2xl animate-float-slow">
              <div className="w-9 h-9 rounded-lg bg-cyan-500/20 border border-cyan-500/30 flex items-center justify-center text-cyan-400">
                <Layers className="w-5 h-5" />
              </div>
              <div>
                <p className="text-[11px] font-mono text-slate-400 uppercase">Architecture</p>
                <p className="text-sm font-bold text-white">Flutter & Dart</p>
              </div>
            </div>

            {/* Technical Floating Card Bottom-Left */}
            <div className="absolute -bottom-6 -left-2 sm:-left-4 z-20 hidden sm:flex items-center gap-3 p-3.5 rounded-xl glass-panel shadow-2xl animate-float-slow [animation-delay:2s]">
              <div className="w-9 h-9 rounded-lg bg-amber-500/20 border border-amber-500/30 flex items-center justify-center text-amber-400">
                <ShieldCheck className="w-5 h-5" />
              </div>
              <div>
                <p className="text-[11px] font-mono text-slate-400 uppercase">Backend Services</p>
                <p className="text-sm font-bold text-white">Firebase Auth & DB</p>
              </div>
            </div>

            {/* Main Mobile Screen Mockup Container */}
            <div className="w-full max-w-[340px] sm:max-w-[380px] p-2 bg-gradient-to-b from-slate-800/80 to-slate-900/90 rounded-[2.5rem] border border-slate-700/60 shadow-2xl shadow-indigo-950/50">
              {/* Device Bezel Top Notch */}
              <div className="relative pt-2 pb-1 flex justify-center mb-1">
                <div className="w-24 h-4 bg-slate-950 rounded-full border border-slate-800" />
              </div>
              
              <ImageWithFallback
                src={projectData.heroImage}
                alt="Expense Tracker Mobile Application Preview"
                caption="Main Dashboard & Real-Time Expense Analytics"
                tag="Flutter App Showcase"
                isHero={true}
                className="w-full rounded-[2rem] border-slate-800"
              />
            </div>

          </div>

        </div>
      </div>
    </section>
  );
}
