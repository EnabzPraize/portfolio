import React, { useState, useEffect } from 'react';
import { ChevronLeft, ChevronRight } from 'lucide-react';
import { projects } from '../data/portfolioData';
import ImageWithFallback from './ImageWithFallback';

export default function AppShowcase({ project = projects[0] }) {
  const [activeModalIndex, setActiveModalIndex] = useState(null);

  const openLightbox = (index) => {
    setActiveModalIndex(index);
  };

  const closeLightbox = () => {
    setActiveModalIndex(null);
  };

  const prevImage = () => {
    if (activeModalIndex !== null) {
      setActiveModalIndex((prev) => 
        prev === 0 ? project.screenshots.length - 1 : prev - 1
      );
    }
  };

  const nextImage = () => {
    if (activeModalIndex !== null) {
      setActiveModalIndex((prev) => 
        prev === project.screenshots.length - 1 ? 0 : prev + 1
      );
    }
  };

  useEffect(() => {
    const handleKeyDown = (e) => {
      if (activeModalIndex === null) return;
      if (e.key === 'Escape') closeLightbox();
      if (e.key === 'ArrowLeft') {
        setActiveModalIndex((prev) => 
          prev === 0 ? project.screenshots.length - 1 : prev - 1
        );
      }
      if (e.key === 'ArrowRight') {
        setActiveModalIndex((prev) => 
          prev === project.screenshots.length - 1 ? 0 : prev + 1
        );
      }
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [activeModalIndex, project.screenshots.length]);

  return (
    <section id="showcase" className="py-16 sm:py-24 border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Editorial Section Heading */}
        <div className="text-left mb-12 pb-6 border-b border-[#DDD9CE]">
          <span className="font-mono text-xs uppercase tracking-widest text-[#0F5C4D] font-medium block mb-2">
            Section 04 • Visual Catalog
          </span>
          <h2 className="font-serif text-3xl sm:text-4xl font-normal text-[#14181F] tracking-tight">
            Interface Plates & Screenshots
          </h2>
          <p className="mt-2 text-base text-[#4B535E] max-w-[65ch]">
            Direct interface captures from physical device test runs of {project.title}.
          </p>
        </div>

        {/* Wider Plate Gallery (Plain screenshots, no glow, no tilt) */}
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 lg:gap-8 text-left">
          {project.screenshots.map((screen, idx) => {
            const figureNumber = String(idx + 1).padStart(2, '0');

            return (
              <figure 
                key={screen.id} 
                className="flex flex-col cursor-pointer group"
                onClick={() => openLightbox(idx)}
              >
                {/* Plate Frame */}
                <div className="relative mb-3 bg-[#FAF9F6] border border-[#DDD9CE] p-2 group-hover:border-[#14181F] transition-colors duration-150">
                  <ImageWithFallback
                    src={screen.path}
                    alt={screen.title}
                    caption={screen.caption}
                    tag={screen.tag}
                    objectFit="cover"
                    className="w-full"
                  />
                  <div className="absolute top-3 right-3 opacity-0 group-hover:opacity-100 transition-opacity duration-150">
                    <span className="bg-[#14181F] text-[#F2F1EC] text-[10px] font-mono px-2 py-0.5 uppercase tracking-wider">
                      Expand
                    </span>
                  </div>
                </div>

                {/* Editorial Caption */}
                <figcaption className="space-y-1">
                  <div className="flex items-baseline justify-between gap-2">
                    <span className="font-mono text-[11px] font-semibold text-[#0F5C4D]">
                      Fig. {figureNumber}
                    </span>
                    <span className="font-mono text-[10px] text-[#76808D] uppercase tracking-wider">
                      {screen.tag}
                    </span>
                  </div>
                  <h3 className="font-serif text-base font-normal text-[#14181F] group-hover:text-[#0F5C4D] transition-colors">
                    {screen.title}
                  </h3>
                  <p className="text-xs text-[#4B535E] leading-relaxed line-clamp-2">
                    {screen.caption}
                  </p>
                </figcaption>
              </figure>
            );
          })}
        </div>

      </div>

      {/* Lightbox Modal (Clean, restrained, AA contrast) */}
      {activeModalIndex !== null && (
        <div className="fixed inset-0 z-50 bg-[#14181F]/85 flex items-center justify-center p-4 sm:p-6 animate-in fade-in duration-150">
          
          {/* Close Button */}
          <button
            onClick={closeLightbox}
            className="absolute top-5 right-5 z-50 px-3 py-1.5 bg-[#FAF9F6] border border-[#DDD9CE] text-[#14181F] text-xs font-mono uppercase tracking-wider hover:bg-white transition-colors"
            aria-label="Close image modal"
          >
            Close [Esc]
          </button>

          {/* Previous Button */}
          <button
            onClick={prevImage}
            className="absolute left-4 sm:left-8 top-1/2 -translate-y-1/2 z-50 p-2.5 bg-[#FAF9F6] border border-[#DDD9CE] text-[#14181F] hover:bg-white transition-colors"
            aria-label="Previous plate"
          >
            <ChevronLeft className="w-5 h-5" />
          </button>

          {/* Next Button */}
          <button
            onClick={nextImage}
            className="absolute right-4 sm:right-8 top-1/2 -translate-y-1/2 z-50 p-2.5 bg-[#FAF9F6] border border-[#DDD9CE] text-[#14181F] hover:bg-white transition-colors"
            aria-label="Next plate"
          >
            <ChevronRight className="w-5 h-5" />
          </button>

          {/* Modal Container */}
          <div className="max-w-2xl w-full bg-[#FAF9F6] border border-[#DDD9CE] overflow-hidden flex flex-col max-h-[90vh] text-left">
            
            <div className="p-4 border-b border-[#DDD9CE] flex items-center justify-between">
              <div>
                <span className="font-mono text-xs text-[#0F5C4D] font-semibold mr-2">
                  Plate {activeModalIndex + 1} of {project.screenshots.length}
                </span>
                <span className="font-serif text-base text-[#14181F]">
                  {project.screenshots[activeModalIndex].title}
                </span>
              </div>
              <span className="font-mono text-[10px] text-[#76808D] uppercase">
                {project.screenshots[activeModalIndex].tag}
              </span>
            </div>

            <div className="p-4 overflow-y-auto flex justify-center bg-white">
              <div className="w-full max-w-md">
                <ImageWithFallback
                  src={project.screenshots[activeModalIndex].path}
                  alt={project.screenshots[activeModalIndex].title}
                  caption={project.screenshots[activeModalIndex].caption}
                  tag={project.screenshots[activeModalIndex].tag}
                  objectFit="contain"
                  className="w-full"
                />
              </div>
            </div>

            <div className="p-4 border-t border-[#DDD9CE] bg-[#FAF9F6]">
              <p className="text-xs text-[#4B535E] leading-relaxed">
                {project.screenshots[activeModalIndex].caption}
              </p>
            </div>

          </div>

        </div>
      )}
    </section>
  );
}
