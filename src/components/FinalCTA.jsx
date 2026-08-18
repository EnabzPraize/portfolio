import React from 'react';
import { ArrowRight, Mail, ExternalLink, MessageSquare } from 'lucide-react';
import { developerInfo } from '../data/portfolioData';

export default function FinalCTA() {
  const hasUpworkLink = Boolean(developerInfo.socials.upwork && developerInfo.socials.upwork.trim() !== "");

  return (
    <section id="contact" className="py-20 lg:py-28 bg-slate-950/90 border-t border-slate-900 relative overflow-hidden">
      
      {/* Background Accent Gradients */}
      <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[700px] h-[350px] bg-indigo-600/10 blur-[130px] rounded-full pointer-events-none" />

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-10">
        
        <div className="max-w-4xl mx-auto rounded-3xl bg-slate-900/80 border border-slate-800 p-8 sm:p-14 text-center space-y-8 shadow-2xl backdrop-blur-xl">
          
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-indigo-500/10 border border-indigo-500/20 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider">
            <MessageSquare className="w-4 h-4" />
            <span>Open for Software Development Projects</span>
          </div>

          <h2 className="text-3xl sm:text-5xl font-extrabold text-white tracking-tight leading-tight">
            Have a project in mind?
          </h2>

          <p className="text-base sm:text-xl text-slate-300 max-w-2xl mx-auto leading-relaxed">
            I'm available to work on mobile applications, web applications, Firebase integrations, and other software development projects.
          </p>

          <div className="flex flex-wrap items-center justify-center gap-4 pt-4">
            <a
              href={`mailto:${developerInfo.email}`}
              className="inline-flex items-center gap-2.5 px-8 py-4 rounded-xl bg-gradient-to-r from-indigo-600 to-indigo-500 hover:from-indigo-500 hover:to-indigo-400 text-white font-bold text-base transition-all shadow-xl shadow-indigo-600/30 active:scale-95"
            >
              <Mail className="w-5 h-5" />
              <span>Let's Work Together</span>
              <ArrowRight className="w-5 h-5" />
            </a>

            {/* Conditionally render Upwork button only when a real URL is provided */}
            {hasUpworkLink && (
              <a
                href={developerInfo.socials.upwork}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-2 px-6 py-4 rounded-xl bg-slate-800 hover:bg-slate-700 border border-slate-700 text-slate-200 hover:text-white font-semibold text-base transition-all active:scale-95"
              >
                <span>Hire on Upwork</span>
                <ExternalLink className="w-4 h-4 text-slate-400" />
              </a>
            )}
          </div>

          <div className="pt-6 border-t border-slate-800/80 flex flex-wrap items-center justify-center gap-6 text-xs font-mono text-slate-400">
            <span className="flex items-center gap-2">
              <span className="w-2 h-2 rounded-full bg-emerald-400" />
              Clean Code & Scalable Architecture
            </span>
            <span className="flex items-center gap-2">
              <span className="w-2 h-2 rounded-full bg-cyan-400" />
              Flutter & Firebase Specialist
            </span>
          </div>

        </div>

      </div>
    </section>
  );
}
