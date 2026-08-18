import React, { useState, useEffect } from 'react';
import { Layout, Maximize2, X, ChevronLeft, ChevronRight, Image as ImageIcon, Sparkles } from 'lucide-react';
import { projectData } from '../data/portfolioData';
import ImageWithFallback from './ImageWithFallback';

export default function AppShowcase() {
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
        prev === 0 ? projectData.screenshots.length - 1 : prev - 1
      );
    }
  };

  const nextImage = () => {
    if (activeModalIndex !== null) {
      setActiveModalIndex((prev) => 
        prev === projectData.screenshots.length - 1 ? 0 : prev + 1
      );
    }
  };

  useEffect(() => {
    const handleKeyDown = (e) => {
      if (activeModalIndex === null) return;
      if (e.key === 'Escape') closeLightbox();
      if (e.key === 'ArrowLeft') prevImage();
      if (e.key === 'ArrowRight') nextImage();
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [activeModalIndex]);

  return (
    <section id="showcase" className="py-20 lg:py-28 bg-slate-950/90 border-t border-slate-900 relative">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        
        {/* Section Title & Subtitle */}
        <div className="max-w-3xl mx-auto text-center mb-16">
          <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-slate-900 border border-slate-800 text-indigo-400 font-mono text-xs font-semibold uppercase tracking-wider mb-4">
            <Layout className="w-3.5 h-3.5" />
            <span>Visual Interface</span>
          </div>
          <h2 className="text-3xl sm:text-4xl font-extrabold text-white tracking-tight">
            Application Showcase
          </h2>
          <p className="mt-4 text-base text-slate-400">
            Explore some of the key screens and features of the Expense Tracker application.
          </p>
        </div>

        {/* Gallery Grid */}
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 lg:gap-8">
          {projectData.screenshots.map((screen, idx) => (
            <div 
              key={screen.id} 
              className="flex flex-col group cursor-pointer"
              onClick={() => openLightbox(idx)}
            >
              <div className="relative mb-3">
                <ImageWithFallback
                  src={screen.path}
                  alt={screen.title}
                  caption={screen.caption}
                  tag={screen.tag}
                  aspectRatio="aspect-[9/16]"
                  className="w-full"
                />

                {/* Hover Lightbox Overlay Button */}
                <div className="absolute inset-0 bg-indigo-950/60 backdrop-blur-[2px] opacity-0 group-hover:opacity-100 transition-opacity duration-300 rounded-2xl flex items-center justify-center">
                  <div className="px-4 py-2 rounded-xl bg-slate-900/90 border border-indigo-400/30 text-white font-medium text-xs flex items-center gap-2 shadow-xl transform translate-y-2 group-hover:translate-y-0 transition-transform">
                    <Maximize2 className="w-4 h-4 text-indigo-400" />
                    <span>Expand Preview</span>
                  </div>
                </div>
              </div>

              {/* Screenshot Caption below card */}
              <div className="text-left px-1">
                <div className="flex items-center justify-between gap-2 mb-1">
                  <h3 className="text-sm font-bold text-white group-hover:text-indigo-400 transition-colors">
                    {screen.title}
                  </h3>
                  <span className="text-[10px] font-mono text-slate-500">{screen.tag}</span>
                </div>
                <p className="text-xs text-slate-400 line-clamp-2 leading-relaxed">
                  {screen.caption}
                </p>
              </div>
            </div>
          ))}
        </div>

      </div>

      {/* Lightbox Modal */}
      {activeModalIndex !== null && (
        <div className="fixed inset-0 z-50 bg-slate-950/90 backdrop-blur-xl flex items-center justify-center p-4 sm:p-6 animate-in fade-in duration-200">
          
          {/* Close Button */}
          <button
            onClick={closeLightbox}
            className="absolute top-5 right-5 z-50 p-2.5 rounded-full bg-slate-900/90 border border-slate-800 text-slate-400 hover:text-white hover:bg-slate-800 transition-colors"
            aria-label="Close modal"
          >
            <X className="w-6 h-6" />
          </button>

          {/* Previous Button */}
          <button
            onClick={prevImage}
            className="absolute left-4 sm:left-8 top-1/2 -translate-y-1/2 z-50 p-3 rounded-full bg-slate-900/90 border border-slate-800 text-slate-300 hover:text-white hover:bg-slate-800 transition-colors"
            aria-label="Previous screenshot"
          >
            <ChevronLeft className="w-6 h-6" />
          </button>

          {/* Next Button */}
          <button
            onClick={nextImage}
            className="absolute right-4 sm:right-8 top-1/2 -translate-y-1/2 z-50 p-3 rounded-full bg-slate-900/90 border border-slate-800 text-slate-300 hover:text-white hover:bg-slate-800 transition-colors"
            aria-label="Next screenshot"
          >
            <ChevronRight className="w-6 h-6" />
          </button>

          {/* Modal Content */}
          <div className="max-w-md w-full bg-slate-900 border border-slate-800 rounded-3xl overflow-hidden shadow-2xl flex flex-col max-h-[90vh]">
            
            <div className="p-4 bg-slate-950 border-b border-slate-800 flex items-center justify-between">
              <div>
                <h3 className="text-base font-bold text-white">
                  {projectData.screenshots[activeModalIndex].title}
                </h3>
                <p className="text-xs text-slate-400">
                  {projectData.screenshots[activeModalIndex].tag} • Screen {activeModalIndex + 1} of {projectData.screenshots.length}
                </p>
              </div>

              <div className="px-2.5 py-1 rounded bg-slate-800 border border-slate-700 text-[11px] font-mono text-indigo-400">
                {projectData.screenshots[activeModalIndex].path}
              </div>
            </div>

            <div className="p-4 overflow-y-auto flex justify-center">
              <div className="w-full max-w-[320px]">
                <ImageWithFallback
                  src={projectData.screenshots[activeModalIndex].path}
                  alt={projectData.screenshots[activeModalIndex].title}
                  caption={projectData.screenshots[activeModalIndex].caption}
                  tag={projectData.screenshots[activeModalIndex].tag}
                  aspectRatio="aspect-[9/16]"
                  className="w-full shadow-2xl"
                />
              </div>
            </div>

            <div className="p-4 bg-slate-950 border-t border-slate-800 text-left">
              <p className="text-sm text-slate-300">
                {projectData.screenshots[activeModalIndex].caption}
              </p>
            </div>

          </div>

        </div>
      )}
    </section>
  );
}
