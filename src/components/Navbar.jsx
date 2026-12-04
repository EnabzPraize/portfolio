import React, { useState, useEffect } from 'react';
import { Menu, X } from 'lucide-react';
import { developerInfo } from '../data/portfolioData';
import { Link, useRouter } from '../router';

export default function Navbar() {
  const [isScrolled, setIsScrolled] = useState(false);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const { currentPath } = useRouter();

  useEffect(() => {
    const handleScroll = () => {
      setIsScrolled(window.scrollY > 15);
    };
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

  const navLinks = [
    { name: 'Home', to: '/' },
    { name: 'Projects', to: '/projects' },
    { name: 'Design', to: '/design' },
    { name: 'About', to: '/about' },
    { name: 'Contact', to: '/contact' },
  ];

  const isActive = (to) => {
    if (to === '/') return currentPath === '/';
    return currentPath === to || currentPath.startsWith(`${to}/`);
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
          <Link 
            to="/" 
            onClick={() => setMobileMenuOpen(false)}
            className="flex items-baseline gap-3 text-left group focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
          >
            <span className="font-serif text-lg sm:text-xl font-semibold tracking-tight text-[#14181F] group-hover:text-[#0F5C4D] transition-colors">
              {developerInfo.name}
            </span>
            <span className="hidden md:inline-block font-mono text-[11px] uppercase tracking-wider text-[#76808D] border-l border-[#DDD9CE] pl-3">
              Portfolio
            </span>
          </Link>

          {/* Desktop Navigation Links */}
          <nav className="hidden md:flex items-center gap-7" aria-label="Main navigation">
            {navLinks.map((link) => {
              const active = isActive(link.to);
              return (
                <Link
                  key={link.to}
                  to={link.to}
                  aria-current={active ? 'page' : undefined}
                  className={`text-xs font-medium tracking-normal py-1 transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D] ${
                    active
                      ? 'text-[#0F5C4D] underline underline-offset-4 decoration-[#0F5C4D] decoration-2 font-semibold'
                      : 'text-[#4B535E] hover:text-[#14181F] hover:underline underline-offset-4 decoration-[#0F5C4D] decoration-1'
                  }`}
                >
                  {link.name}
                </Link>
              );
            })}
          </nav>

          {/* Contact Direct Action */}
          <div className="hidden md:flex items-center">
            <Link
              to="/contact"
              className={`inline-flex items-center text-xs font-medium px-3.5 py-1.5 border transition-colors duration-150 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D] ${
                isActive('/contact')
                  ? 'bg-[#0F5C4D] border-[#0F5C4D] text-white'
                  : 'border-[#14181F] text-[#14181F] hover:bg-[#14181F] hover:text-[#F2F1EC]'
              }`}
            >
              Get in Touch
            </Link>
          </div>

          {/* Mobile Menu Button */}
          <button
            type="button"
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            className="md:hidden p-1.5 border border-[#DDD9CE] text-[#14181F] hover:bg-[#E8E6DF] transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-[#0F5C4D]"
            aria-label="Toggle navigation menu"
            aria-expanded={mobileMenuOpen}
          >
            {mobileMenuOpen ? <X className="w-5 h-5" /> : <Menu className="w-5 h-5" />}
          </button>
        </div>
      </div>

      {/* Mobile Menu Drawer */}
      {mobileMenuOpen && (
        <div className="md:hidden bg-[#F2F1EC] border-b border-[#DDD9CE] px-4 pt-3 pb-6">
          <nav className="flex flex-col space-y-2" aria-label="Mobile navigation">
            {navLinks.map((link) => {
              const active = isActive(link.to);
              return (
                <Link
                  key={link.to}
                  to={link.to}
                  onClick={() => setMobileMenuOpen(false)}
                  aria-current={active ? 'page' : undefined}
                  className={`text-sm font-medium py-2 px-2 border-b border-[#DDD9CE]/60 transition-colors ${
                    active
                      ? 'text-[#0F5C4D] bg-[#E5EFEA] font-semibold'
                      : 'text-[#14181F] hover:text-[#0F5C4D]'
                  }`}
                >
                  {link.name}
                </Link>
              );
            })}
          </nav>
        </div>
      )}
    </header>
  );
}
