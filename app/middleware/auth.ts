// middleware/auth.ts
import { defineNuxtRouteMiddleware } from '#app'

// Cache para evitar consultas repetidas en corto tiempo
const profileCache = new Map()
const CACHE_DURATION = 5 * 60 * 1000 // 5 minutos

export default defineNuxtRouteMiddleware(async (to, from) => {
  const user = useSupabaseUser()
  const supabase = useSupabaseClient()

  // If not authenticated, redirect to login
  if (!user.value) {
    return navigateTo('/login')
  }

  // Get user ID correctly from Supabase (using 'sub' from JWT)
  const userId = user.value.sub

  // Ensure userId is valid
  if (!userId || typeof userId !== 'string') {
    return navigateTo('/login')
  }

  // Route patterns
  const isAdminPath = to.path.startsWith('/admin')
  const isClientPath = to.path.startsWith('/client')
  const isPublicPath = ['/', '/login', '/shapa'].includes(to.path)

  // Allow public paths for all authenticated users
  if (isPublicPath) {
    return
  }

  // Check cache first
  let userRole = null
  const cached = profileCache.get(userId)

  if (cached && Date.now() - cached.timestamp < CACHE_DURATION) {
    userRole = cached.user_role
  } else {
    // Fetch profile data only if not cached
    try {
      const { data, error } = await supabase
        .from('profiles')
        .select('user_role')
        .eq('id', userId)
        .single()

      if (error || !data) {
        console.error('Error fetching profile:', error)
        return navigateTo('/login')
      }

      userRole = data.user_role
      // Update cache
      profileCache.set(userId, { user_role: userRole, timestamp: Date.now() })
    } catch (error) {
      console.error('Error fetching profile:', error)
      return navigateTo('/login')
    }
  }

  // Don't validate routes if role is not set
  if (!userRole) {
    return navigateTo('/login')
  }

  // Check role-based access
  const adminRoles = ['company_admin', 'branch_manager', 'employee']
  const isAdminRole = adminRoles.includes(userRole)
  const isClientRole = userRole === 'client'

  // Route access validation
  if (isAdminPath && !isAdminRole) {
    return navigateTo('/client')
  }

  if (isClientPath && !isClientRole) {
    return navigateTo('/admin')
  }
})
