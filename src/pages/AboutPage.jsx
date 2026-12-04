import React from 'react';
import { Download } from 'lucide-react';
import { aboutData, developerInfo } from '../data/portfolioData';
import { Link } from '../router';
import ImageWithFallback from '../components/ImageWithFallback';

export default function AboutPage() {
  const hasCv = Boolean(aboutData.cvUrl && aboutData.cvUrl.trim() !== '');

  return (
    <div className="pt-28 pb-20 sm:pt-36 sm:pb-28 page-reveal">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Page Header */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Profile
          </span>
          <h1 className="font-serif text-4xl sm:text-5xl font-normal text-[#14181F] tracking-tight">
            About Me
          </h1>
        </div>

        {/* Story & Photo */}
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-10 lg:gap-14 items-start text-left pb-16 border-b border-[#DDD9CE]">
          <div className="lg:col-span-7 space-y-6">
            <h2 className="font-serif text-2xl sm:text-3xl font-normal text-[#14181F]">
              {developerInfo.name}
            </h2>

            {aboutData.story.map((paragraph, idx) => (
              <p
                key={idx}
                className="text-base sm:text-lg text-[#4B535E] max-w-[65ch] leading-relaxed"
              >
                {paragraph}
              </p>
            ))}

            {/* Download CV & Contact */}
            <div className="pt-4 flex flex-wrap items-center gap-4">
              {hasCv ? (
                <a
                  href={aboutData.cvUrl}
                  download
                  className="inline-flex items-center gap-2 px-6 py-3 bg-[#0F5C4D] text-white text-xs font-mono uppercase tracking-wider hover:bg-[#0A4338] transition-colors"
                >
                  <Download className="w-4 h-4" />
                  <span>Download CV</span>
                </a>
              ) : (
                <button
                  type="button"
                  disabled
                  title={aboutData.cvNote}
                  className="inline-flex items-center gap-2 px-6 py-3 border border-dashed border-[#C6C1B3] bg-[#FAF9F6] text-[#76808D] text-xs font-mono uppercase tracking-wider cursor-not-allowed"
                >
                  <Download className="w-4 h-4" />
                  <span>Download CV [Placeholder]</span>
                </button>
              )}

              <Link
                to="/contact"
                className="inline-flex items-center px-5 py-3 border border-[#14181F] bg-[#FAF9F6] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-[#14181F] hover:text-[#F2F1EC] transition-colors"
              >
                Get in Touch
              </Link>
            </div>

            {!hasCv && (
              <p className="text-xs font-mono text-[#76808D]">
                {aboutData.cvNote}
              </p>
            )}
          </div>

          {/* Photo Frame */}
          <div className="lg:col-span-5">
            <figure>
              <div className="bg-[#FAF9F6] p-3 border border-[#DDD9CE]">
                <ImageWithFallback
                  src={aboutData.photo}
                  alt={developerInfo.name}
                  caption={aboutData.photoNote}
                  tag="Portrait"
                  objectFit="cover"
                  className="w-full"
                />
              </div>
              <figcaption className="mt-3 text-xs font-mono text-[#76808D]">
                {aboutData.photoNote}
              </figcaption>
            </figure>
          </div>
        </div>

        {/* Skills Grid */}
        <div className="pt-16 text-left">
          <div className="mb-10">
            <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
              Capabilities
            </span>
            <h2 className="font-serif text-3xl font-normal text-[#14181F]">
              Skills & Tools
            </h2>
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8">
            {aboutData.skills.map((category, idx) => (
              <div key={idx} className="p-6 bg-[#FAF9F6] border border-[#DDD9CE] space-y-4">
                <h3 className="font-serif text-lg font-medium text-[#14181F] pb-3 border-b border-[#DDD9CE]">
                  {category.group}
                </h3>
                <ul className="space-y-2 text-xs sm:text-sm text-[#4B535E]">
                  {category.items.map((skill, sIdx) => (
                    <li key={sIdx} className="flex items-baseline gap-2">
                      <span className="text-[#0F5C4D] font-mono text-xs">•</span>
                      <span>{skill}</span>
                    </li>
                  ))}
                </ul>
              </div>
            ))}
          </div>
        </div>

      </div>
    </div>
  );
}
