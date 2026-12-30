<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Rawda - Material Detail" scope="request" />
<c:set var="activeTab" value="learn" scope="request" />
<%@ include file="partials/header.jsp" %>

<div class="max-w-3xl mx-auto space-y-4">
    <a href="${pageContext.request.contextPath}/learn"
       class="inline-block px-3 py-1.5 text-xs border ${isDark ? 'border-neutral-600 hover:border-white' : 'border-neutral-400 bg-white hover:border-neutral-900'} font-medium">
        &larr; ${lang == 'BM' ? 'Kembali ke Senarai' : 'Back to Materials'}
    </a>

    <c:choose>
        <c:when test="${not empty error}">
            <div class="p-4 border border-neutral-900 bg-neutral-100 text-neutral-900 text-xs">
                <c:out value="${error}" />
            </div>
        </c:when>
        <c:otherwise>
            <article class="border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} p-5 md:p-8 space-y-5">
                <div class="flex items-center justify-between text-xs">
                    <span class="px-2 py-0.5 border border-neutral-500 font-bold uppercase">
                        <c:out value="${material.category}" />
                    </span>
                    <span class="text-neutral-500">ID #<c:out value="${material.materialId}" /></span>
                </div>

                <h1 class="text-lg md:text-2xl font-bold leading-snug">
                    <c:out value="${material.title}" />
                </h1>

                <div class="whitespace-pre-line leading-relaxed ${isDark ? 'text-neutral-200' : 'text-neutral-800'}">
                    <c:out value="${material.content}" />
                </div>

                <!-- Verified Reference Box -->
                <div class="p-4 border ${isDark ? 'border-neutral-600 bg-neutral-800' : 'border-neutral-900 bg-neutral-100'} space-y-1.5 text-xs">
                    <p class="font-bold uppercase tracking-wide">
                        ${lang == 'BM' ? 'Rujukan Sahih (Mazhab Syafie Malaysia)' : 'Verified Reference (Malaysian Shafi\'i)'}
                    </p>
                    <p><c:out value="${material.verifiedReference}" /></p>
                    <c:if test="${not empty material.sourceUrl}">
                        <p class="pt-1">
                            <a href="<c:out value='${material.sourceUrl}' />" target="_blank" rel="noopener noreferrer"
                               class="underline font-semibold break-all">
                                <c:out value="${material.sourceUrl}" /> &nearr;
                            </a>
                        </p>
                    </c:if>
                </div>
            </article>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="partials/bottom-nav.jsp" %>
