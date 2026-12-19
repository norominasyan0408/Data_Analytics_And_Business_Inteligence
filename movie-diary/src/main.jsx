import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import { BrowserRouter } from 'react-router-dom';
import AppRoutes from './App.jsx';
import { MoviesProvider } from './context/MoviesContext.jsx';
import './styles.css';

createRoot(document.getElementById('root')).render(
  <StrictMode>
    <BrowserRouter>
      <MoviesProvider>
        <AppRoutes />
      </MoviesProvider>
    </BrowserRouter>
  </StrictMode>,
);
