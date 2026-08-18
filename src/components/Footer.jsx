import React from 'react';
import { Smartphone, Mail, ExternalLink, ArrowUp } from 'lucide-react';
import { developerInfo } from '../data/portfolioData';
import { GithubIcon, LinkedinIcon } from './Icons';

export default function Footer() {
  const scrollToTop = () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const hasUpwork = Boolean(developerInfo.socials.upwork && developerInfo.socials.upwork.trim() !== "");
  const hasGithub = Boolean(developerInfo.socials.github && developerInfo.socials.github.trim() !== "");
  const hasLinkedin = Boolean(developerInfo.socials.linkedin && developerInfo.socials.linkedin.trim() !== "");

  return (
    <footer className="bg-slate-950 border-t border-slate-900 pt-16 pb-12 text-slate-400 text-sm">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        <div className="grid grid-cols-1 md:grid-cols-12 gap-10 pb-12 border-b border-slate-900">
          
          {/* Col 1: Brand & Short Desc */}
          <div className="md:col-span-5 space-y-4 text-left">
            <div className="flex items-center gap-2.5">
              <div className="w-8 h-8 rounded-lg bg-indigo-600 flex items-center justify-center text-white font-bold text-sm">
                <Smartphone className="w-4 h-4" />
              </div>
              <span className="font-bold text-lg text-white tracking-tight">
                {developerInfo.name}
              </span>
            </div>
            <p className="text-slate-400 text-sm max-w-sm leading-relaxed">
              Mobile application developer specializing in cross-platform Flutter engineering, Firebase cloud backends, and responsive software solutions.
            </p>
          </div>

          {/* Col 2: Navigation Links */}
          <div className="md:col-span-3 space-y-3 text-left">
            <h4 className="text-xs font-mono font-bold uppercase tracking-wider text-slate-200">
              Quick Navigation
            </h4>
            <ul className="space-y-2 text-xs">
              <li><a href="#overview" className="hover:text-indigo-400 transition-colors">Project Overview</a></li>
              <li><a href="#features" className="hover:text-indigo-400 transition-colors">Key Features</a></li>
              <li><a href="#tech-stack" className="hover:text-indigo-400 transition-colors">Technology Stack</a></li>
              <li><a href="#showcase" className="hover:text-indigo-400 transition-colors">App Showcase</a></li>
              <li><a href="#technical" className="hover:text-indigo-400 transition-colors">Technical Highlights</a></li>
              <li><a href="#challenges" className="hover:text-indigo-400 transition-colors">Challenges & Solutions</a></li>
            </ul>
          </div>

          {/* Col 3: Social & Contact */}
          <div className="md:col-span-4 space-y-3 text-left">
            <h4 className="text-xs font-mono font-bold uppercase tracking-wider text-slate-200">
              Connect & Direct Contact
            </h4>
            <div className="flex flex-wrap items-center gap-3 pt-1">
              {hasGithub && (
                <a
                  href={developerInfo.socials.github}
                  target={developerInfo.socials.github === 'YOUR_GITHUB_REPOSITORY_URL' ? '_self' : '_blank'}
                  rel="noopener noreferrer"
                  className="p-2.5 rounded-xl bg-slate-900 border border-slate-800 text-slate-300 hover:text-white hover:border-indigo-500/50 hover:bg-slate-800 transition-all"
                  title="GitHub Profile"
                >
                  <GithubIcon className="w-5 h-5" />
                </a>
              )}

              {hasLinkedin && (
                <a
                  href={developerInfo.socials.linkedin}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="p-2.5 rounded-xl bg-slate-900 border border-slate-800 text-slate-300 hover:text-white hover:border-indigo-500/50 hover:bg-slate-800 transition-all"
                  title="LinkedIn Profile"
                >
                  <LinkedinIcon className="w-5 h-5" />
                </a>
              )}

              {hasUpwork && (
                <a
                  href={developerInfo.socials.upwork}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="px-3 py-2 rounded-xl bg-slate-900 border border-slate-800 text-xs font-medium text-slate-300 hover:text-white hover:border-indigo-500/50 hover:bg-slate-800 transition-all inline-flex items-center gap-1.5"
                  title="Upwork Profile"
                >
                  <span>Upwork Profile</span>
                  <ExternalLink className="w-3.5 h-3.5 text-slate-400" />
                </a>
              )}

              <a
                href={`mailto:${developerInfo.email}`}
                className="p-2.5 rounded-xl bg-slate-900 border border-slate-800 text-slate-300 hover:text-white hover:border-indigo-500/50 hover:bg-slate-800 transition-all"
                title="Email Contact"
              >
                <Mail className="w-5 h-5" />
              </a>
            </div>
            <p className="text-xs text-slate-500 font-mono pt-1">
              Direct Email: {developerInfo.email}
            </p>
          </div>

        </div>

        {/* Bottom Bar & Copyright */}
        <div className="pt-8 flex flex-col sm:flex-row items-center justify-between gap-4">
          <p className="text-xs text-slate-500">
            © {new Date().getFullYear()} {developerInfo.name}. Built with React, Tailwind CSS, Flutter & Firebase. All rights reserved.
          </p>

          <button
            onClick={scrollToTop}
            className="inline-flex items-center gap-2 px-3 py-1.5 rounded-lg bg-slate-900 border border-slate-800 text-xs text-slate-400 hover:text-white hover:border-slate-700 transition-colors"
          >
            <span>Back to top</span>
            <ArrowUp className="w-3.5 h-3.5" />
          </button>
        </div>

      </div>
    </footer>
  );
}
