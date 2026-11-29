import React from 'react';
import { projects } from '../data/portfolioData';

export default function ProjectInfo({ project = projects[0] }) {
  return (
    <section className="py-8 bg-[#FAF9F6] border-b border-[#DDD9CE]">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <dl className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-6 sm:gap-8 text-left">
          {project.infoGrid.map((item, idx) => (
            <div key={idx} className="border-l border-[#DDD9CE] pl-4">
              <dt className="text-[11px] font-mono uppercase tracking-wider text-[#76808D] mb-1">
                {item.label}
              </dt>
              <dd className="text-sm font-medium text-[#14181F]">
                {item.value}
              </dd>
            </div>
          ))}
        </dl>
      </div>
    </section>
  );
}
