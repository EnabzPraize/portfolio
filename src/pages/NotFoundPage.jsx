import React from 'react';
import { ArrowLeft } from 'lucide-react';
import { Link } from '../router';

export default function NotFoundPage() {
  return (
    <section className="pt-32 pb-24 sm:pt-40 sm:pb-32 page-reveal">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-left">
        <div className="max-w-2xl space-y-6">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block">
            Error 404
          </span>

          <h1 className="font-serif text-4xl sm:text-6xl font-normal text-[#14181F] tracking-tight leading-[1.08]">
            Page not found
          </h1>

          <p className="text-base sm:text-lg text-[#4B535E] max-w-[55ch] leading-relaxed">
            The page you are looking for does not exist or may have been moved.
          </p>

          <div className="pt-4 flex flex-wrap items-center gap-4">
            <Link
              to="/"
              className="inline-flex items-center gap-2 px-6 py-3 bg-[#0F5C4D] text-white text-xs font-mono uppercase tracking-wider hover:bg-[#0A4338] transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
            >
              <ArrowLeft className="w-4 h-4" />
              <span>Back to Home</span>
            </Link>

            <Link
              to="/projects"
              className="inline-flex items-center px-5 py-3 border border-[#DDD9CE] bg-[#FAF9F6] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:border-[#14181F] transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
            >
              View Projects
            </Link>
          </div>
        </div>
      </div>
    </section>
  );
}
