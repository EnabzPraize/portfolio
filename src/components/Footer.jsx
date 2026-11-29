import React from 'react';
import { developerInfo } from '../data/portfolioData';

export default function Footer() {
  const scrollToTop = () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const hasGithub = Boolean(developerInfo.socials.github && developerInfo.socials.github.trim() !== "");
  const hasUpwork = Boolean(developerInfo.socials.upwork && developerInfo.socials.upwork.trim() !== "");

  return (
    <footer className="bg-[#F2F1EC] py-10 text-xs font-mono text-[#76808D]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex flex-col sm:flex-row items-baseline justify-between gap-4">
          
          {/* One line colophon */}
          <p className="text-left">
            © {new Date().getFullYear()} {developerInfo.name}. Designed as an editorial case study.
          </p>

          {/* A few real links */}
          <div className="flex flex-wrap items-center gap-6 text-[#14181F]">
            <a 
              href={`mailto:${developerInfo.email}`}
              className="hover:text-[#0F5C4D] hover:underline transition-colors"
            >
              Email
            </a>

            {hasGithub && (
              <a 
                href={developerInfo.socials.github}
                target={developerInfo.socials.github === 'YOUR_GITHUB_REPOSITORY_URL' ? '_self' : '_blank'}
                rel="noopener noreferrer"
                className="hover:text-[#0F5C4D] hover:underline transition-colors"
              >
                GitHub
              </a>
            )}

            {hasUpwork && (
              <a 
                href={developerInfo.socials.upwork}
                target="_blank"
                rel="noopener noreferrer"
                className="hover:text-[#0F5C4D] hover:underline transition-colors"
              >
                Upwork
              </a>
            )}

            <button
              type="button"
              onClick={scrollToTop}
              className="hover:text-[#0F5C4D] hover:underline transition-colors cursor-pointer"
            >
              Back to top ↑
            </button>
          </div>

        </div>
      </div>
    </footer>
  );
}
