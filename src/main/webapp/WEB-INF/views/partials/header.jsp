<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="lang" value="${empty sessionScope.lang ? 'EN' : sessionScope.lang}" />
<c:set var="prefs" value="${not empty sessionScope.currentUser ? sessionScope.currentUser.preferences : ''}" />
<c:set var="isDark" value="${fn:contains(prefs, 'theme=DARK')}" />
<c:set var="textSizeClass" value="${fn:contains(prefs, 'text=S') ? 'text-xs' : (fn:contains(prefs, 'text=L') ? 'text-base' : 'text-sm')}" />

<c:set var="currentUri" value="${empty requestScope['javax.servlet.forward.request_uri'] ? pageContext.request.requestURI : requestScope['javax.servlet.forward.request_uri']}" />
<c:set var="langQueryPrefix" value="${not empty param.id ? '?id='.concat(param.id).concat('&setLang=') : '?setLang='}" />

<!DOCTYPE html>
<html lang="${lang == 'BM' ? 'ms' : 'en'}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${empty pageTitle ? 'Rawda' : pageTitle}" /></title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="${isDark ? 'bg-neutral-950 text-neutral-100' : 'bg-neutral-100 text-neutral-900'} ${textSizeClass} antialiased min-h-screen flex flex-col">

    <!-- Sticky Responsive Header -->
    <header class="border-b ${isDark ? 'bg-neutral-900 border-neutral-700' : 'bg-white border-neutral-300'} sticky top-0 z-20">
        <div class="max-w-5xl mx-auto h-14 px-4 md:px-6 flex items-center justify-between gap-4">

            <!-- Brand + Desktop Navigation -->
            <div class="flex items-center gap-6">
                <a href="${pageContext.request.contextPath}/${not empty sessionScope.currentUser and sessionScope.currentUser.moderator ? 'moderator' : 'learn'}"
                   class="font-bold tracking-wider text-base uppercase shrink-0">
                    <c:choose>
                        <c:when test="${not empty sessionScope.currentUser and sessionScope.currentUser.moderator}">RAWDA MOD</c:when>
                        <c:otherwise>RAWDA</c:otherwise>
                    </c:choose>
                </a>

                <!-- Desktop Top Nav (hidden on mobile) -->
                <nav class="hidden md:flex items-center gap-1 text-xs font-medium">
                    <c:choose>
                        <c:when test="${not empty sessionScope.currentUser and sessionScope.currentUser.moderator}">
                            <a href="${pageContext.request.contextPath}/moderator"
                               class="px-3 py-1.5 border ${activeTab == 'materials' ? (isDark ? 'bg-white text-neutral-900 border-white font-bold' : 'bg-neutral-900 text-white border-neutral-900 font-bold') : 'border-transparent hover:border-neutral-400'}">
                                ${lang == 'BM' ? 'Bahan' : 'Materials'}
                            </a>
                            <span title="Scheduled for next milestone"
                                  class="px-3 py-1.5 ${isDark ? 'text-neutral-500' : 'text-neutral-400'} cursor-not-allowed">
                                ${lang == 'BM' ? 'Sinkron' : 'Sync'}
                            </span>
                            <a href="${pageContext.request.contextPath}/account"
                               class="px-3 py-1.5 border ${activeTab == 'account' ? (isDark ? 'bg-white text-neutral-900 border-white font-bold' : 'bg-neutral-900 text-white border-neutral-900 font-bold') : 'border-transparent hover:border-neutral-400'}">
                                ${lang == 'BM' ? 'Akaun' : 'Account'}
                            </a>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/learn"
                               class="px-3 py-1.5 border ${activeTab == 'learn' ? (isDark ? 'bg-white text-neutral-900 border-white font-bold' : 'bg-neutral-900 text-white border-neutral-900 font-bold') : 'border-transparent hover:border-neutral-400'}">
                                ${lang == 'BM' ? 'Ilmu' : 'Learn'}
                            </a>
                            <span title="Scheduled for next milestone"
                                  class="px-3 py-1.5 ${isDark ? 'text-neutral-500' : 'text-neutral-400'} cursor-not-allowed">
                                ${lang == 'BM' ? 'Ibadah' : 'Track'}
                            </span>
                            <span title="Scheduled for next milestone"
                                  class="px-3 py-1.5 ${isDark ? 'text-neutral-500' : 'text-neutral-400'} cursor-not-allowed">
                                AI Chat
                            </span>
                            <a href="${pageContext.request.contextPath}/${not empty sessionScope.currentUser ? 'account' : 'login'}"
                               class="px-3 py-1.5 border ${activeTab == 'account' ? (isDark ? 'bg-white text-neutral-900 border-white font-bold' : 'bg-neutral-900 text-white border-neutral-900 font-bold') : 'border-transparent hover:border-neutral-400'}">
                                ${lang == 'BM' ? 'Akaun' : 'Account'}
                            </a>
                        </c:otherwise>
                    </c:choose>
                </nav>
            </div>

            <!-- Right Controls: EN|BM + Role/Login -->
            <div class="flex items-center gap-2 shrink-0">
                <div class="flex border ${isDark ? 'border-neutral-600' : 'border-neutral-400'} text-xs font-medium">
                    <a href="${currentUri}${langQueryPrefix}EN"
                       class="px-2 py-1 ${lang == 'EN' ? (isDark ? 'bg-white text-neutral-900' : 'bg-neutral-900 text-white') : ''}">EN</a>
                    <a href="${currentUri}${langQueryPrefix}BM"
                       class="px-2 py-1 border-l ${isDark ? 'border-neutral-600' : 'border-neutral-400'} ${lang == 'BM' ? (isDark ? 'bg-white text-neutral-900' : 'bg-neutral-900 text-white') : ''}">BM</a>
                </div>

                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <span class="px-2 py-1 text-[11px] border ${isDark ? 'border-neutral-600 bg-neutral-800' : 'border-neutral-400 bg-neutral-100'} font-medium">
                            ${sessionScope.currentUser.moderator ? 'Moderator' : 'User'}
                        </span>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login"
                           class="px-2.5 py-1 text-xs font-medium border ${isDark ? 'border-white bg-white text-neutral-900' : 'border-neutral-900 bg-neutral-900 text-white'}">
                            ${lang == 'BM' ? 'Log Masuk' : 'Login'}
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </header>

    <!-- Main Responsive Content Container -->
    <main class="flex-1 w-full max-w-5xl mx-auto p-4 md:p-6 pb-20 md:pb-10">
