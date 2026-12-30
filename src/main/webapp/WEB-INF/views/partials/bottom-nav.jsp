<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="lang" value="${empty sessionScope.lang ? 'EN' : sessionScope.lang}" />
<c:set var="prefs" value="${not empty sessionScope.currentUser ? sessionScope.currentUser.preferences : ''}" />
<c:set var="isDark" value="${fn:contains(prefs, 'theme=DARK')}" />

    </main>

    <!-- Mobile-Only Bottom Navigation (hidden on md and larger screens) -->
    <nav class="md:hidden fixed bottom-0 inset-x-0 border-t ${isDark ? 'bg-neutral-900 border-neutral-700' : 'bg-white border-neutral-300'} z-20">
        <c:choose>
            <c:when test="${not empty sessionScope.currentUser and sessionScope.currentUser.moderator}">
                <div class="grid grid-cols-3 h-14 text-xs text-center">
                    <a href="${pageContext.request.contextPath}/moderator"
                       class="flex items-center justify-center border-r ${isDark ? 'border-neutral-700' : 'border-neutral-300'} ${activeTab == 'materials' ? (isDark ? 'bg-white text-neutral-900 font-bold' : 'bg-neutral-900 text-white font-bold') : ''}">
                        ${lang == 'BM' ? 'Bahan' : 'Materials'}
                    </a>
                    <span title="Scheduled for next milestone"
                          class="flex items-center justify-center border-r ${isDark ? 'border-neutral-700 text-neutral-500' : 'border-neutral-300 text-neutral-400'} cursor-not-allowed">
                        ${lang == 'BM' ? 'Sinkron' : 'Sync'}
                    </span>
                    <a href="${pageContext.request.contextPath}/account"
                       class="flex items-center justify-center ${activeTab == 'account' ? (isDark ? 'bg-white text-neutral-900 font-bold' : 'bg-neutral-900 text-white font-bold') : ''}">
                        ${lang == 'BM' ? 'Akaun' : 'Account'}
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="grid grid-cols-4 h-14 text-xs text-center">
                    <a href="${pageContext.request.contextPath}/learn"
                       class="flex items-center justify-center border-r ${isDark ? 'border-neutral-700' : 'border-neutral-300'} ${activeTab == 'learn' ? (isDark ? 'bg-white text-neutral-900 font-bold' : 'bg-neutral-900 text-white font-bold') : ''}">
                        ${lang == 'BM' ? 'Ilmu' : 'Learn'}
                    </a>
                    <span title="Scheduled for next milestone"
                          class="flex items-center justify-center border-r ${isDark ? 'border-neutral-700 text-neutral-500' : 'border-neutral-300 text-neutral-400'} cursor-not-allowed">
                        ${lang == 'BM' ? 'Ibadah' : 'Track'}
                    </span>
                    <span title="Scheduled for next milestone"
                          class="flex items-center justify-center border-r ${isDark ? 'border-neutral-700 text-neutral-500' : 'border-neutral-300 text-neutral-400'} cursor-not-allowed">
                        AI Chat
                    </span>
                    <a href="${pageContext.request.contextPath}/${not empty sessionScope.currentUser ? 'account' : 'login'}"
                       class="flex items-center justify-center ${activeTab == 'account' ? (isDark ? 'bg-white text-neutral-900 font-bold' : 'bg-neutral-900 text-white font-bold') : ''}">
                        ${lang == 'BM' ? 'Akaun' : 'Account'}
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </nav>

</body>
</html>
