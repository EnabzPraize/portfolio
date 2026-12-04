import React, { useState } from 'react';
import { Mail, ExternalLink, Copy, Check } from 'lucide-react';
import { developerInfo } from '../data/portfolioData';
import { GithubIcon, LinkedinIcon } from '../components/Icons';

export default function ContactPage() {
  const [copied, setCopied] = useState(false);

  const hasRealLinkedin =
    developerInfo.socials.linkedin &&
    !developerInfo.socials.linkedin.startsWith('[PLACEHOLDER') &&
    developerInfo.socials.linkedin.trim() !== '';

  const handleCopyEmail = async () => {
    try {
      await navigator.clipboard.writeText(developerInfo.email);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Fallback if clipboard API is unavailable
      window.location.href = `mailto:${developerInfo.email}`;
    }
  };

  return (
    <div className="pt-28 pb-20 sm:pt-36 sm:pb-28 page-reveal">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Page Header */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Contact
          </span>
          <h1 className="font-serif text-4xl sm:text-5xl font-normal text-[#14181F] tracking-tight">
            Get in Touch
          </h1>
          <p className="mt-3 text-base text-[#4B535E] max-w-[65ch]">
            Available for web and mobile development projects, UI/UX design collaborations, and full-time or freelance roles.
          </p>
        </div>

        {/* Contact Channels */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-8 text-left">
          
          {/* Email */}
          <div className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between pb-4 border-b border-[#DDD9CE] mb-5">
                <Mail className="w-5 h-5 text-[#0F5C4D]" />
                <span className="font-mono text-[11px] uppercase tracking-wider text-[#76808D]">
                  Direct Email
                </span>
              </div>
              <h2 className="font-serif text-xl font-normal text-[#14181F] mb-2">
                Email
              </h2>
              <p className="text-sm text-[#4B535E] mb-6 break-all">
                {developerInfo.email}
              </p>
            </div>

            <div className="flex flex-wrap gap-2">
              <a
                href={`mailto:${developerInfo.email}`}
                className="flex-1 inline-flex items-center justify-center gap-2 px-4 py-3 bg-[#0F5C4D] text-white text-xs font-mono uppercase tracking-wider hover:bg-[#0A4338] transition-colors"
              >
                <span>Send Email</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </a>

              <button
                type="button"
                onClick={handleCopyEmail}
                className="inline-flex items-center justify-center gap-1.5 px-4 py-3 border border-[#14181F] bg-white text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-[#14181F] hover:text-[#F2F1EC] transition-colors cursor-pointer"
                title="Copy email address"
              >
                {copied ? <Check className="w-3.5 h-3.5 text-[#0F5C4D]" /> : <Copy className="w-3.5 h-3.5" />}
                <span>{copied ? 'Copied' : 'Copy'}</span>
              </button>
            </div>
          </div>

          {/* LinkedIn */}
          <div className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between pb-4 border-b border-[#DDD9CE] mb-5">
                <LinkedinIcon className="w-5 h-5 text-[#14181F]" />
                <span className="font-mono text-[11px] uppercase tracking-wider text-[#76808D]">
                  Professional
                </span>
              </div>
              <h2 className="font-serif text-xl font-normal text-[#14181F] mb-2">
                LinkedIn
              </h2>
              <p className="text-sm text-[#4B535E] mb-6 break-all">
                {hasRealLinkedin
                  ? developerInfo.socials.linkedin
                  : developerInfo.socials.linkedin || '[PLACEHOLDER: Add your LinkedIn URL in portfolioData.js]'}
              </p>
            </div>

            {hasRealLinkedin ? (
              <a
                href={developerInfo.socials.linkedin}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center justify-center gap-2 px-5 py-3 border border-[#14181F] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-[#14181F] hover:text-[#F2F1EC] transition-colors"
              >
                <span>Open LinkedIn</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </a>
            ) : (
              <span className="inline-flex items-center justify-center px-5 py-3 border border-dashed border-[#C6C1B3] text-xs font-mono uppercase tracking-wider text-[#76808D]">
                Placeholder URL
              </span>
            )}
          </div>

          {/* GitHub */}
          <div className="p-6 sm:p-8 bg-[#FAF9F6] border border-[#DDD9CE] flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between pb-4 border-b border-[#DDD9CE] mb-5">
                <GithubIcon className="w-5 h-5 text-[#14181F]" />
                <span className="font-mono text-[11px] uppercase tracking-wider text-[#76808D]">
                  Code & Repos
                </span>
              </div>
              <h2 className="font-serif text-xl font-normal text-[#14181F] mb-2">
                GitHub
              </h2>
              <p className="text-sm text-[#4B535E] mb-6 break-all">
                {developerInfo.socials.github}
              </p>
            </div>

            <a
              href={developerInfo.socials.github}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center justify-center gap-2 px-5 py-3 bg-[#14181F] text-[#F2F1EC] text-xs font-mono uppercase tracking-wider hover:bg-[#0F5C4D] transition-colors"
            >
              <span>View GitHub</span>
              <ExternalLink className="w-3.5 h-3.5" />
            </a>
          </div>

        </div>

      </div>
    </div>
  );
}
