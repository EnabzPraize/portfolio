import React from 'react';
import { developerInfo } from '../data/portfolioData';
import { Link } from '../router';

export default function Footer() {
  const scrollToTop = () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const hasGithub = Boolean(developerInfo.socials.github && developerInfo.socials.github.trim() !== "");

  return (
    <footer className="bg-[#F2F1EC] border-t border-[#DDD9CE] py-10 text-xs font-mono text-[#76808D]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex flex-col sm:flex-row items-baseline justify-between gap-4">
          
          {/* One line colophon */}
          <p className="text-left">
            © {new Date().getFullYear()} {developerInfo.name}. Software Developer & UI/UX Designer.
          </p>

          {/* Shared navigation & contact links */}
          <div className="flex flex-wrap items-center gap-5 sm:gap-6 text-[#14181F]">
            <Link to="/projects" className="hover:text-[#0F5C4D] hover:underline transition-colors">
              Projects
            </Link>
            <Link to="/design" className="hover:text-[#0F5C4D] hover:underline transition-colors">
              Design
            </Link>
            <Link to="/about" className="hover:text-[#0F5C4D] hover:underline transition-colors">
              About
            </Link>
            <Link to="/contact" className="hover:text-[#0F5C4D] hover:underline transition-colors">
              Contact
            </Link>

            {hasGithub && (
              <a 
                href={developerInfo.socials.github}
                target="_blank"
                rel="noopener noreferrer"
                className="hover:text-[#0F5C4D] hover:underline transition-colors"
              >
                GitHub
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
