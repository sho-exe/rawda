<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Rawda - Content Moderation Panel" scope="request" />
<c:set var="activeTab" value="materials" scope="request" />
<%@ include file="partials/header.jsp" %>

<div class="space-y-5">
    <div>
        <h1 class="text-lg md:text-xl font-bold">${lang == 'BM' ? 'Panel Moderasi Kandungan' : 'Content Moderation Panel'}</h1>
        <p class="text-xs text-neutral-500 mt-0.5">
            ${lang == 'BM' ? 'Tambah, kemas kini dan padam bahan pembelajaran yang disahkan.' : 'Add, edit and delete verified learning materials.'}
        </p>
    </div>

    <!-- Status Banners -->
    <c:if test="${not empty param.success}">
        <div class="p-3 border border-neutral-900 bg-neutral-900 text-white text-xs font-medium">
            <c:choose>
                <c:when test="${param.success == 'created'}">Material added successfully.</c:when>
                <c:when test="${param.success == 'updated'}">Material updated successfully.</c:when>
                <c:when test="${param.success == 'deleted'}">Material deleted successfully.</c:when>
            </c:choose>
        </div>
    </c:if>

    <c:if test="${not empty param.error or not empty error}">
        <div class="p-3 border border-neutral-900 bg-neutral-100 text-neutral-900 text-xs font-medium">
            <c:choose>
                <c:when test="${param.error == 'missing_fields'}">Title, category, content and verified reference are required.</c:when>
                <c:when test="${param.error == 'invalid_url'}">Source URL must begin with https://.</c:when>
                <c:when test="${param.error == 'save_failed'}">Failed to save material. Existing records remain unchanged.</c:when>
                <c:when test="${param.error == 'delete_failed'}">Failed to delete material. Please retry.</c:when>
                <c:otherwise><c:out value="${error}" /></c:otherwise>
            </c:choose>
        </div>
    </c:if>

    <!-- Desktop Split Workspace: Left = Form + Sync | Right = Filter + Materials List -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">

        <!-- Left Column: Editor & Sync -->
        <div class="lg:col-span-5 lg:sticky lg:top-20 space-y-4">

            <!-- Add / Edit Material Form -->
            <section class="p-4 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-900 bg-white'} space-y-3">
                <div class="flex items-center justify-between">
                    <h2 class="font-bold text-sm">
                        <c:choose>
                            <c:when test="${not empty editMaterial}">Edit Material #<c:out value="${editMaterial.materialId}" /></c:when>
                            <c:otherwise>+ Add New Learning Material</c:otherwise>
                        </c:choose>
                    </h2>
                    <c:if test="${not empty editMaterial}">
                        <a href="${pageContext.request.contextPath}/moderator" class="text-xs underline">Cancel Edit</a>
                    </c:if>
                </div>

                <form action="${pageContext.request.contextPath}/moderator/save" method="post" class="space-y-3">
                    <c:if test="${not empty editMaterial}">
                        <input type="hidden" name="materialId" value="${editMaterial.materialId}">
                    </c:if>

                    <div>
                        <label class="block text-xs font-semibold mb-1">Category *</label>
                        <select name="category" required
                                class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900">
                            <option value="SOLAT" ${editMaterial.category == 'SOLAT' ? 'selected' : ''}>SOLAT</option>
                            <option value="DUA" ${editMaterial.category == 'DUA' ? 'selected' : ''}>DUA</option>
                            <option value="HADITH" ${editMaterial.category == 'HADITH' ? 'selected' : ''}>HADITH</option>
                        </select>
                    </div>

                    <div>
                        <label class="block text-xs font-semibold mb-1">Title *</label>
                        <input type="text" name="title" required maxlength="200"
                               value="<c:out value='${editMaterial.title}' />"
                               placeholder="e.g., Guide to Solat Jamak and Qasar"
                               class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900">
                    </div>

                    <div>
                        <label class="block text-xs font-semibold mb-1">Content (EN / BM) *</label>
                        <textarea name="content" rows="4" required
                                  placeholder="[EN] Explanation...&#10;[BM] Penerangan..."
                                  class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900"><c:out value="${editMaterial.content}" /></textarea>
                    </div>

                    <div>
                        <label class="block text-xs font-semibold mb-1">Verified Reference *</label>
                        <input type="text" name="verifiedReference" required maxlength="255"
                               value="<c:out value='${editMaterial.verifiedReference}' />"
                               placeholder="e.g., Pejabat Mufti Wilayah Persekutuan"
                               class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900">
                    </div>

                    <div>
                        <label class="block text-xs font-semibold mb-1">Source URL (HTTPS optional)</label>
                        <input type="url" name="sourceUrl" maxlength="500"
                               value="<c:out value='${editMaterial.sourceUrl}' />"
                               placeholder="https://muftiwp.gov.my/..."
                               class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900">
                    </div>

                    <button type="submit"
                            class="w-full py-2.5 bg-neutral-900 text-white font-semibold border border-neutral-900 hover:bg-neutral-800">
                        ${not empty editMaterial ? 'Save Changes' : 'Save Material'}
                    </button>
                </form>
            </section>

            <!-- External API Sync Card (Phase 2) -->
            <section class="p-4 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} space-y-2">
                <div class="flex items-center justify-between">
                    <h2 class="font-bold text-xs uppercase tracking-wide">External API Sync</h2>
                    <span class="px-2 py-0.5 text-[11px] border border-neutral-500">PHASE 2</span>
                </div>
                <p class="text-xs text-neutral-500">
                    Scheduled and manual External Islamic Content API synchronization will be enabled in the next milestone.
                </p>
                <button type="button" disabled
                        class="w-full py-2 text-xs border border-neutral-400 text-neutral-400 cursor-not-allowed">
                    Run Manual Sync (Upcoming)
                </button>
            </section>
        </div>

        <!-- Right Column: Search & Managed Materials -->
        <div class="lg:col-span-7 space-y-4">
            <form action="${pageContext.request.contextPath}/moderator" method="get" class="flex gap-2">
                <input type="text" name="keyword" value="<c:out value='${keyword}' />"
                       placeholder="Filter managed materials..."
                       class="flex-1 px-3 py-2 border border-neutral-400 bg-white text-neutral-900 focus:outline-none focus:border-neutral-900">
                <button type="submit"
                        class="px-4 py-2 border ${isDark ? 'border-white hover:bg-white hover:text-neutral-900' : 'border-neutral-900 bg-white hover:bg-neutral-900 hover:text-white'} font-semibold">
                    Filter
                </button>
            </form>

            <c:choose>
                <c:when test="${empty materials}">
                    <div class="p-6 border border-dashed border-neutral-400 text-center text-xs text-neutral-500 ${isDark ? 'bg-neutral-900' : 'bg-white'}">
                        No managed materials match your filter.
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="space-y-3">
                        <c:forEach var="m" items="${materials}">
                            <div class="p-4 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} space-y-2">
                                <div class="flex items-center justify-between text-[11px]">
                                    <span class="px-2 py-0.5 border border-neutral-500 font-bold"><c:out value="${m.category}" /></span>
                                    <span class="text-neutral-500"><c:out value="${m.syncStatus}" /></span>
                                </div>
                                <h3 class="font-bold text-base"><c:out value="${m.title}" /></h3>
                                <p class="text-xs text-neutral-500"><strong>Ref:</strong> <c:out value="${m.verifiedReference}" /></p>
                                <c:if test="${not empty m.sourceUrl}">
                                    <p class="text-[11px] text-neutral-500 truncate"><c:out value="${m.sourceUrl}" /></p>
                                </c:if>

                                <div class="pt-2 border-t ${isDark ? 'border-neutral-700' : 'border-neutral-200'} flex gap-2 text-xs">
                                    <a href="${pageContext.request.contextPath}/moderator?editId=${m.materialId}"
                                       class="flex-1 text-center py-1.5 border ${isDark ? 'border-white hover:bg-white hover:text-neutral-900' : 'border-neutral-900 hover:bg-neutral-900 hover:text-white'} font-semibold">
                                        Edit
                                    </a>
                                    <form action="${pageContext.request.contextPath}/moderator/delete" method="post"
                                          onsubmit="return confirm('Delete this learning material?');" class="flex-1">
                                        <input type="hidden" name="materialId" value="${m.materialId}">
                                        <button type="submit"
                                                class="w-full py-1.5 border border-neutral-400 text-neutral-700 bg-white hover:border-neutral-900 font-semibold">
                                            Delete
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

    </div>
</div>

<%@ include file="partials/bottom-nav.jsp" %>
