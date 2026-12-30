<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Rawda - Learning Materials Hub" scope="request" />
<c:set var="activeTab" value="learn" scope="request" />
<%@ include file="partials/header.jsp" %>

<div class="space-y-4">
    <div>
        <h1 class="text-lg font-bold">${lang == 'BM' ? 'Pusat Bahan Pembelajaran' : 'Learning Materials Hub'}</h1>
        <p class="text-xs text-neutral-500">
            ${lang == 'BM' ? 'Rujukan Mazhab Syafie Malaysia yang disahkan.' : 'Verified Malaysian Shafi\'i Islamic references.'}
        </p>
    </div>

    <!-- Error / RBAC / DB Fallback Banner (FR-004) -->
    <c:if test="${not empty error}">
        <div class="p-3 border border-neutral-900 bg-neutral-100 text-neutral-900 text-xs">
            <c:out value="${error}" />
        </div>
    </c:if>
    <c:if test="${not empty dbError}">
        <div class="p-3 border border-neutral-900 bg-neutral-100 text-neutral-900 text-xs flex items-center justify-between gap-2">
            <span><c:out value="${dbError}" /></span>
            <a href="${pageContext.request.contextPath}/learn" class="px-2 py-1 border border-neutral-900 font-semibold">
                ${lang == 'BM' ? 'Cuba Semula' : 'Retry'}
            </a>
        </div>
    </c:if>

    <!-- Search Bar (FR-002) -->
    <form action="${pageContext.request.contextPath}/learn" method="get" class="flex gap-2">
        <input type="hidden" name="category" value="<c:out value='${selectedCategory}' />">
        <input type="text" name="keyword" value="<c:out value='${keyword}' />"
               placeholder="${lang == 'BM' ? 'Cari Solat, Doa atau Hadith...' : 'Search Solat, Dua or Hadith...'}"
               class="flex-1 px-3 py-2 border border-neutral-400 bg-white text-neutral-900 focus:outline-none focus:border-neutral-900">
        <button type="submit"
                class="px-4 py-2 bg-neutral-900 text-white font-semibold border border-neutral-900">
            ${lang == 'BM' ? 'Cari' : 'Search'}
        </button>
    </form>

    <!-- Category Filter Pills (FR-001) -->
    <div class="grid grid-cols-4 gap-1.5 text-xs text-center font-medium">
        <c:forEach var="cat" items="${['ALL', 'SOLAT', 'DUA', 'HADITH']}">
            <a href="${pageContext.request.contextPath}/learn?category=${cat}&keyword=${fn:escapeXml(keyword)}"
               class="py-2 border ${selectedCategory == cat ? 'bg-neutral-900 text-white border-neutral-900 font-bold' : (isDark ? 'border-neutral-600 text-neutral-200' : 'border-neutral-400 bg-neutral-100 text-neutral-800')}">
                <c:choose>
                    <c:when test="${cat == 'ALL'}">${lang == 'BM' ? 'Semua' : 'All'}</c:when>
                    <c:when test="${cat == 'SOLAT'}">Solat</c:when>
                    <c:when test="${cat == 'DUA'}">${lang == 'BM' ? 'Doa' : 'Dua'}</c:when>
                    <c:otherwise>Hadith</c:otherwise>
                </c:choose>
            </a>
        </c:forEach>
    </div>

    <!-- Material Cards or Empty State (FR-004) -->
    <c:choose>
        <c:when test="${empty materials and empty dbError}">
            <div class="p-6 border border-dashed border-neutral-400 text-center space-y-2">
                <p class="font-semibold">${lang == 'BM' ? 'Tiada bahan ditemui' : 'No materials found'}</p>
                <p class="text-xs text-neutral-500">
                    ${lang == 'BM' ? 'Cuba kata kunci lain atau pilih kategori Semua.' : 'Try another keyword or switch back to All categories.'}
                </p>
                <a href="${pageContext.request.contextPath}/learn"
                   class="inline-block mt-1 px-3 py-1.5 text-xs border border-neutral-900 font-medium">
                    ${lang == 'BM' ? 'Set Semula Carian' : 'Reset Filter'}
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="space-y-3">
                <c:forEach var="m" items="${materials}">
                    <article class="p-3.5 border ${isDark ? 'border-neutral-700 bg-neutral-800' : 'border-neutral-300 bg-neutral-50'} space-y-2">
                        <div class="flex items-center justify-between text-[11px]">
                            <span class="px-2 py-0.5 border border-neutral-500 font-semibold uppercase">
                                <c:out value="${m.category}" />
                            </span>
                            <span class="text-neutral-500 uppercase">
                                <c:out value="${m.syncStatus}" />
                            </span>
                        </div>

                        <h2 class="font-bold text-base leading-snug">
                            <a href="${pageContext.request.contextPath}/learn/detail?id=${m.materialId}" class="hover:underline">
                                <c:out value="${m.title}" />
                            </a>
                        </h2>

                        <p class="text-xs ${isDark ? 'text-neutral-300' : 'text-neutral-600'} line-clamp-2">
                            <c:out value="${fn:length(m.content) > 130 ? fn:substring(m.content, 0, 130).concat('...') : m.content}" />
                        </p>

                        <div class="pt-2 border-t ${isDark ? 'border-neutral-700' : 'border-neutral-200'} flex items-center justify-between gap-2 text-[11px]">
                            <span class="truncate text-neutral-500">
                                <strong>${lang == 'BM' ? 'Sumber:' : 'Source:'}</strong> <c:out value="${m.verifiedReference}" />
                            </span>
                            <a href="${pageContext.request.contextPath}/learn/detail?id=${m.materialId}"
                               class="shrink-0 px-2.5 py-1 border ${isDark ? 'border-white' : 'border-neutral-900'} font-semibold">
                                ${lang == 'BM' ? 'Baca' : 'Read'} &rarr;
                            </a>
                        </div>
                    </article>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="partials/bottom-nav.jsp" %>
