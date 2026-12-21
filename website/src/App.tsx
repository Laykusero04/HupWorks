import { BrowserRouter, Navigate, Route, Routes } from 'react-router-dom'
import { AuthProvider } from './auth/AuthContext'
import { RequireAdmin } from './auth/RequireAdmin'
import { AdminLayout } from './components/AdminLayout'
import { CategoriesPage } from './pages/CategoriesPage'
import { ContractsPage } from './pages/ContractsPage'
import { HomePage } from './pages/HomePage'
import { LoginPage } from './pages/LoginPage'
import { PeoplePage } from './pages/PeoplePage'
import { ReportsPage } from './pages/ReportsPage'
import { UsersPage } from './pages/UsersPage'

export default function App() {
  return (
    <BrowserRouter>
      <AuthProvider>
      <Routes>
        <Route path="login" element={<LoginPage />} />
        <Route element={<RequireAdmin />}>
        <Route element={<AdminLayout />}>
          <Route index element={<HomePage />} />
          <Route path="people" element={<PeoplePage />} />
          <Route path="reports" element={<ReportsPage />} />
          <Route path="contracts" element={<ContractsPage />} />
          <Route path="users" element={<UsersPage />} />
          <Route path="categories" element={<CategoriesPage />} />
          {/* Old addresses, kept for bookmarks */}
          <Route path="verification" element={<Navigate to="/people" replace />} />
          <Route path="employer-verification" element={<Navigate to="/people" replace />} />
          <Route path="jobs" element={<Navigate to="/contracts" replace />} />
          <Route path="catalog" element={<Navigate to="/categories" replace />} />
          <Route path="*" element={<Navigate to="/" replace />} />
        </Route>
        </Route>
      </Routes>
      </AuthProvider>
    </BrowserRouter>
  )
}
