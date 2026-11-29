import React, { useState, useEffect } from 'react';
import { Menu, X } from 'lucide-react';
import { developerInfo } from '../data/portfolioData';

export default function Navbar() {
  const [isScrolled, setIsScrolled] = useState(false);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);

  useEffect(() => {
    const handleScroll = () => {
      setIsScrolled(window.scrollY > 15);
    };
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

  const navLinks = [
    { name: 'Projects', href: '#projects' },
    { name: 'Overview', href: '#overview' },
    { name: 'Features', href: '#features' },
    { name: 'Architecture', href: '#tech-stack' },
    { name: 'Screenshots', href: '#showcase' },
    { name: 'Engineering Notes', href: '#technical' },
    { name: 'Outcomes', href: '#challenges' },
  ];

  const scrollToSection = (e, href) => {
    e.preventDefault();
    setMobileMenuOpen(false);
    const element = document.querySelector(href);
    if (element) {
      const offsetTop = element.getBoundingClientRect().top + window.pageYOffset - 70;
      window.scrollTo({
        top: offsetTop,
        behavior: 'smooth'
      });
    }
  };

  return (
    <header 
      className={`fixed top-0 left-0 right-0 z-50 transition-colors duration-200 ${
        isScrolled 
          ? 'bg-[#F2F1EC]/95 backdrop-blur-xs border-b border-[#DDD9CE] py-3.5 shadow-[0_1px_2px_rgba(20,24,31,0.03)]' 
          : 'bg-[#F2F1EC] border-b border-[#DDD9CE] py-4'
      }`}
    >
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center justify-between">
          
          {/* Masthead Branding */}
          <a 
            href="#hero" 
            onClick={(e) => scrollToSection(e, '#hero')}
            className="flex items-baseline gap-3 text-left group focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
          >
            <span className="font-serif text-lg sm:text-xl font-semibold tracking-tight text-[#14181F] group-hover:text-[#0F5C4D] transition-colors">
              {developerInfo.name}
            </span>
            <span className="hidden md:inline-block font-mono text-[11px] uppercase tracking-wider text-[#76808D] border-l border-[#DDD9CE] pl-3">
              Case Study Portfolio
            </span>
          </a>

          {/* Desktop Navigation Links */}
          <nav className="hidden lg:flex items-center gap-7">
            {navLinks.map((link) => (
              <a
                key={link.name}
                href={link.href}
                onClick={(e) => scrollToSection(e, link.href)}
                className="text-xs font-medium tracking-normal text-[#4B535E] hover:text-[#14181F] hover:underline underline-offset-4 decoration-[#0F5C4D] decoration-1 transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
              >
                {link.name}
              </a>
            ))}
          </nav>

          {/* Contact Direct Action */}
          <div className="hidden lg:flex items-center">
            <a
              href="#contact"
              onClick={(e) => scrollToSection(e, '#contact')}
              className="inline-flex items-center text-xs font-medium px-3.5 py-1.5 border border-[#14181F] text-[#14181F] hover:bg-[#14181F] hover:text-[#F2F1EC] active:bg-[#0F5C4D] active:border-[#0F5C4D] active:text-white transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
            >
              Get in Touch
            </a>
          </div>

          {/* Mobile Menu Button */}
          <button
            type="button"
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            className="lg:hidden p-1.5 border border-[#DDD9CE] text-[#14181F] hover:bg-[#E8E6DF] transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
            aria-label="Toggle navigation menu"
          >
            {mobileMenuOpen ? <X className="w-5 h-5" /> : <Menu className="w-5 h-5" />}
          </button>
        </div>
      </div>

      {/* Mobile Menu Drawer */}
      {mobileMenuOpen && (
        <div className="lg:hidden bg-[#F2F1EC] border-b border-[#DDD9CE] px-4 pt-3 pb-6">
          <div className="flex flex-col space-y-3">
            {navLinks.map((link) => (
              <a
                key={link.name}
                href={link.href}
                onClick={(e) => scrollToSection(e, link.href)}
                className="text-sm font-medium text-[#14181F] hover:text-[#0F5C4D] py-1.5 border-b border-[#DDD9CE]/60"
              >
                {link.name}
              </a>
            ))}
            <div className="pt-2">
              <a
                href="#contact"
                onClick={(e) => scrollToSection(e, '#contact')}
                className="w-full inline-flex items-center justify-center text-xs font-medium px-4 py-2.5 border border-[#14181F] bg-[#14181F] text-[#F2F1EC] hover:bg-[#0F5C4D] hover:border-[#0F5C4D] transition-colors"
              >
                Get in Touch
              </a>
            </div>
          </div>
        </div>
      )}
    </header>
  );
}
