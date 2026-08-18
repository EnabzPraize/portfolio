import React, { useState } from 'react';
import { Smartphone, Image as ImageIcon, Sparkles } from 'lucide-react';

/**
 * ImageWithFallback
 * Tries to render the local image path provided (e.g. /assets/hero1.jpg).
 * If the image is not yet loaded or fails, gracefully displays a sleek mockup card.
 */
export default function ImageWithFallback({ 
  src, 
  alt, 
  caption, 
  tag,
  className = "", 
  objectFit = "cover",
  isHero = false 
}) {
  const [imageError, setImageError] = useState(false);
  const [imageLoaded, setImageLoaded] = useState(false);

  const isContain = objectFit === "contain";

  return (
    <div className={`relative ${isContain ? '' : 'overflow-hidden rounded-2xl border border-slate-800 bg-slate-900/90 shadow-md'} transition-all duration-300 group ${className}`}>
      {!imageError ? (
        <img
          src={src}
          alt={alt || "Expense Tracker Mobile App"}
          onError={() => setImageError(true)}
          onLoad={() => setImageLoaded(true)}
          className={`w-full ${isContain ? 'h-auto object-contain rounded-2xl shadow-sm' : 'h-full object-cover rounded-2xl'} transition-transform duration-500 ${
            imageLoaded ? 'opacity-100' : 'opacity-0 absolute inset-0'
          }`}
        />
      ) : null}

      {/* Fallback Graphic UI Mockup when image file isn't uploaded yet */}
      {(imageError || !imageLoaded) && (
        <div className={`w-full ${isHero ? 'h-[400px] md:h-[500px]' : 'h-full min-h-[360px]'} flex flex-col justify-between p-6 bg-gradient-to-b from-slate-900 via-slate-900/95 to-slate-950 text-slate-100 relative rounded-2xl border border-slate-800`}>
          {/* Subtle grid background pattern */}
          <div className="absolute inset-0 bg-[radial-gradient(#334155_1px,transparent_1px)] [background-size:16px_16px] opacity-20 rounded-2xl" />
          
          {/* Header Bar inside Mobile Frame */}
          <div className="relative z-10 flex items-center justify-between border-b border-slate-800 pb-3">
            <div className="flex items-center gap-2">
              <div className="w-2.5 h-2.5 rounded-full bg-emerald-500/80 animate-pulse" />
              <span className="text-xs font-mono tracking-wider text-slate-400 uppercase">
                {tag || "Flutter App"}
              </span>
            </div>
            <span className="text-[10px] font-mono px-2 py-0.5 rounded bg-slate-800 text-slate-400">
              iOS / Android
            </span>
          </div>

          {/* Center Graphic */}
          <div className="relative z-10 my-auto flex flex-col items-center text-center p-4">
            <div className="w-16 h-16 rounded-2xl bg-indigo-600/10 border border-indigo-500/20 flex items-center justify-center text-indigo-400 mb-4 shadow-inner group-hover:scale-110 transition-transform">
              {isHero ? <Sparkles className="w-8 h-8" /> : <Smartphone className="w-8 h-8" />}
            </div>

            <h4 className="text-base font-semibold text-white mb-1">
              {alt || "Expense Tracker Screen"}
            </h4>
            <p className="text-xs text-slate-400 max-w-[240px] leading-relaxed mb-4">
              {caption || "Flutter Mobile UI Showcase"}
            </p>

            <div className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full bg-slate-800/80 border border-slate-700/50 text-[11px] font-mono text-slate-300">
              <ImageIcon className="w-3.5 h-3.5 text-indigo-400" />
              <span>{src}</span>
            </div>
          </div>

          {/* Footer Bar inside Mobile Frame */}
          <div className="relative z-10 pt-3 border-t border-slate-800 flex items-center justify-between text-[11px] text-slate-500 font-mono">
            <span>Firebase Backend</span>
            <span className="text-indigo-400 font-medium">Provider State</span>
          </div>
        </div>
      )}
    </div>
  );
}
