import React from 'react';
import { RouterProvider, useRouter } from './router';
import Navbar from './components/Navbar';
import Footer from './components/Footer';
import HomePage from './pages/HomePage';
import ProjectsPage from './pages/ProjectsPage';
import ProjectDetailPage from './pages/ProjectDetailPage';
import DesignPage from './pages/DesignPage';
import AboutPage from './pages/AboutPage';
import ContactPage from './pages/ContactPage';
import NotFoundPage from './pages/NotFoundPage';

function PageView() {
  const { currentPath } = useRouter();
  const path = currentPath.replace(/\/+$/, '') || '/';

  if (path === '/') {
    return <HomePage />;
  }
  if (path === '/projects') {
    return <ProjectsPage />;
  }
  if (path.startsWith('/projects/')) {
    const projectId = path.replace('/projects/', '');
    return <ProjectDetailPage projectId={projectId} />;
  }
  if (path === '/design') {
    return <DesignPage />;
  }
  if (path === '/about') {
    return <AboutPage />;
  }
  if (path === '/contact') {
    return <ContactPage />;
  }

  return <NotFoundPage />;
}

export default function App() {
  return (
    <RouterProvider>
      <div className="min-h-screen flex flex-col bg-[#F2F1EC] text-[#14181F] antialiased font-sans">
        <Navbar />
        <main className="flex-1">
          <PageView />
        </main>
        <Footer />
      </div>
    </RouterProvider>
  );
}
