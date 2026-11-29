import React from 'react';
import { Mail, ExternalLink } from 'lucide-react';
import { developerInfo } from '../data/portfolioData';

export default function FinalCTA() {
  const hasUpworkLink = Boolean(developerInfo.socials.upwork && developerInfo.socials.upwork.trim() !== "");

  return (
    <section id="contact" className="py-20 sm:py-28 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        <div className="max-w-3xl text-left space-y-6">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block">
            Colophon & Contact
          </span>

          <h2 className="font-serif text-3xl sm:text-5xl font-normal text-[#14181F] tracking-tight leading-[1.12]">
            Available for mobile & web engineering engagements.
          </h2>

          <p className="text-base sm:text-lg text-[#4B535E] max-w-[65ch] leading-relaxed">
            I build mobile applications in Flutter and Dart, backed by Firebase cloud databases and structured reactive architectures. Direct inquiries and project scopes are welcome.
          </p>

          <div className="flex flex-wrap items-center gap-4 pt-4">
            <a
              href={`mailto:${developerInfo.email}`}
              className="inline-flex items-center gap-2 px-6 py-3.5 bg-[#0F5C4D] text-white text-xs font-mono uppercase tracking-wider hover:bg-[#0A4338] active:translate-y-[1px] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
            >
              <Mail className="w-4 h-4" />
              <span>{developerInfo.email}</span>
            </a>

            {hasUpworkLink && (
              <a
                href={developerInfo.socials.upwork}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-2 px-5 py-3.5 border border-[#DDD9CE] bg-[#FAF9F6] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:border-[#14181F] active:translate-y-[1px] transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
              >
                <span>Hire on Upwork</span>
                <ExternalLink className="w-3.5 h-3.5 text-[#76808D]" />
              </a>
            )}
          </div>

          <div className="pt-6 border-t border-[#DDD9CE] text-xs font-mono text-[#76808D]">
            <span>Location: {developerInfo.location} • Status: Available</span>
          </div>
        </div>

      </div>
    </section>
  );
}
