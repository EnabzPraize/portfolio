import React, { useState } from 'react';

/**
 * ImageWithFallback
 * Renders plain, un-tilted screenshots with 1px hairline border and no fake glare or glow.
 * Fallback provides an editorial plate placeholder if the asset cannot be reached.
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
  const isContain = objectFit === "contain";

  if (imageError) {
    return (
      <div 
        className={`w-full ${isHero ? 'min-h-[380px] md:min-h-[460px]' : 'min-h-[320px]'} flex flex-col justify-between p-6 bg-[#FAF9F6] border border-[#DDD9CE] text-[#14181F] ${className}`}
      >
        <div className="flex items-center justify-between border-b border-[#DDD9CE] pb-2 text-[11px] font-mono uppercase tracking-wider text-[#76808D]">
          <span>{tag || "Figure Plate"}</span>
          <span>Asset Reference</span>
        </div>

        <div className="my-auto py-8 text-left">
          <p className="font-serif text-lg font-medium text-[#14181F] mb-1">
            {alt || "Application Interface"}
          </p>
          <p className="text-xs text-[#4B535E] max-w-[50ch] mb-4">
            {caption || "Interface screenshot capture."}
          </p>
          <span className="inline-block text-[10px] font-mono bg-[#E8E6DF] px-2 py-0.5 text-[#4B535E] border border-[#DDD9CE]">
            {src}
          </span>
        </div>

        <div className="pt-2 border-t border-[#DDD9CE] text-[10px] font-mono text-[#76808D] flex justify-between">
          <span>Plate Archive</span>
          <span>Cross-Platform Build</span>
        </div>
      </div>
    );
  }

  return (
    <div className={`relative overflow-hidden bg-white border border-[#DDD9CE] p-1.5 sm:p-2 ${className}`}>
      <img
        src={src}
        alt={alt || "Application screenshot"}
        onError={() => setImageError(true)}
        className={`w-full block ${isContain ? 'h-full max-h-[560px] object-contain mx-auto' : 'h-full object-cover object-top'}`}
        loading="lazy"
      />
    </div>
  );
}
