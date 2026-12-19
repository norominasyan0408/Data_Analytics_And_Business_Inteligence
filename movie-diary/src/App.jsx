import { Route, Routes } from 'react-router-dom';
import Layout from './components/Layout.jsx';
import MovieCreatePage from './pages/MovieCreatePage.jsx';
import MovieDetailsPage from './pages/MovieDetailsPage.jsx';
import MovieEditPage from './pages/MovieEditPage.jsx';
import MovieListPage from './pages/MovieListPage.jsx';
import NotFoundPage from './pages/NotFoundPage.jsx';
import SummaryPage from './pages/SummaryPage.jsx';

export default function AppRoutes() {
  return (
    <Routes>
      <Route element={<Layout />}>
        <Route index element={<MovieListPage />} />
        <Route path="movies/new" element={<MovieCreatePage />} />
        <Route path="movies/:id" element={<MovieDetailsPage />} />
        <Route path="movies/:id/edit" element={<MovieEditPage />} />
        <Route path="summary" element={<SummaryPage />} />
        <Route path="*" element={<NotFoundPage />} />
      </Route>
    </Routes>
  );
}
