<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Rawda - Account & Settings" scope="request" />
<c:set var="activeTab" value="account" scope="request" />
<%@ include file="partials/header.jsp" %>

<div class="max-w-4xl mx-auto space-y-5">
    <div class="flex items-center justify-between gap-4">
        <div>
            <h1 class="text-lg md:text-xl font-bold">${lang == 'BM' ? 'Akaun & Tetapan' : 'Account & Settings'}</h1>
            <p class="text-xs text-neutral-500 mt-0.5"><c:out value="${sessionScope.currentUser.email}" /></p>
        </div>
        <a href="${pageContext.request.contextPath}/logout"
           class="px-3.5 py-1.5 text-xs font-semibold border ${isDark ? 'border-white hover:bg-white hover:text-neutral-900' : 'border-neutral-900 bg-white hover:bg-neutral-900 hover:text-white'}">
            ${lang == 'BM' ? 'Log Keluar' : 'Logout'}
        </a>
    </div>

    <!-- Feedback Banners -->
    <c:if test="${not empty param.success}">
        <div class="p-3 border border-neutral-900 bg-neutral-900 text-white text-xs font-medium">
            <c:choose>
                <c:when test="${param.success == 'profile_updated'}">Profile and display preferences updated.</c:when>
                <c:when test="${param.success == 'password_updated'}">Password updated and securely hashed.</c:when>
            </c:choose>
        </div>
    </c:if>

    <c:if test="${not empty param.error or not empty error}">
        <div class="p-3 border border-neutral-900 bg-neutral-100 text-neutral-900 text-xs font-medium">
            <c:choose>
                <c:when test="${param.error == 'invalid_name'}">Full name is required (max 100 characters).</c:when>
                <c:when test="${param.error == 'profile_failed'}">Unable to save profile right now. Please retry.</c:when>
                <c:when test="${param.error == 'password_empty'}">All password fields are required.</c:when>
                <c:when test="${param.error == 'password_short'}">New password must be at least 8 characters.</c:when>
                <c:when test="${param.error == 'password_mismatch'}">New password and confirmation do not match.</c:when>
                <c:when test="${param.error == 'wrong_current_password'}">Current password is incorrect.</c:when>
                <c:when test="${param.error == 'password_failed'}">Unable to update password. Please retry.</c:when>
                <c:otherwise><c:out value="${error}" /></c:otherwise>
            </c:choose>
        </div>
    </c:if>

    <!-- Responsive 2-Column Settings Grid -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-4 items-start">

        <!-- Profile & Display Preferences Card -->
        <section class="p-5 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} space-y-3">
            <h2 class="font-bold text-sm uppercase tracking-wide">
                ${lang == 'BM' ? 'Profil & Paparan' : 'Profile & Display Preferences'}
            </h2>

            <form action="${pageContext.request.contextPath}/account/profile" method="post" class="space-y-3">
                <div>
                    <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Nama Penuh' : 'Full Name'}</label>
                    <input type="text" name="fullName" required maxlength="100"
                           value="<c:out value='${sessionScope.currentUser.fullName}' />"
                           class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900">
                </div>

                <div>
                    <label class="block text-xs font-semibold mb-1">Email (${lang == 'BM' ? 'Baca Sahaja' : 'Read-Only'})</label>
                    <input type="email" readonly value="<c:out value='${sessionScope.currentUser.email}' />"
                           class="w-full px-3 py-2 border border-neutral-300 bg-neutral-200 text-neutral-600 cursor-not-allowed">
                </div>

                <div class="grid grid-cols-3 gap-2">
                    <div>
                        <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Bahasa' : 'Language'}</label>
                        <select name="prefLang" class="w-full px-2 py-2 border border-neutral-400 bg-white text-neutral-900 text-xs">
                            <option value="EN" ${prefLang == 'EN' ? 'selected' : ''}>EN</option>
                            <option value="BM" ${prefLang == 'BM' ? 'selected' : ''}>BM</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Saiz Teks' : 'Text Size'}</label>
                        <select name="prefText" class="w-full px-2 py-2 border border-neutral-400 bg-white text-neutral-900 text-xs">
                            <option value="S" ${prefText == 'S' ? 'selected' : ''}>S</option>
                            <option value="M" ${prefText == 'M' ? 'selected' : ''}>M</option>
                            <option value="L" ${prefText == 'L' ? 'selected' : ''}>L</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Tema' : 'Theme'}</label>
                        <select name="prefTheme" class="w-full px-2 py-2 border border-neutral-400 bg-white text-neutral-900 text-xs">
                            <option value="LIGHT" ${prefTheme == 'LIGHT' ? 'selected' : ''}>Light</option>
                            <option value="DARK" ${prefTheme == 'DARK' ? 'selected' : ''}>Dark</option>
                        </select>
                    </div>
                </div>

                <button type="submit"
                        class="w-full py-2.5 bg-neutral-900 text-white font-semibold border border-neutral-900 hover:bg-neutral-800">
                    ${lang == 'BM' ? 'Simpan Profil & Tetapan' : 'Save Profile & Preferences'}
                </button>
            </form>
        </section>

        <!-- Change Password Card -->
        <section class="p-5 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} space-y-3">
            <h2 class="font-bold text-sm uppercase tracking-wide">
                ${lang == 'BM' ? 'Tukar Kata Laluan' : 'Change Password'}
            </h2>

            <form action="${pageContext.request.contextPath}/account/password" method="post" class="space-y-3">
                <div>
                    <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Kata Laluan Semasa' : 'Current Password'}</label>
                    <input type="password" name="currentPassword" required
                           class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900">
                </div>
                <div>
                    <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Kata Laluan Baharu (Min 8 aksara)' : 'New Password (Min 8 chars)'}</label>
                    <input type="password" name="newPassword" required minlength="8"
                           class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900">
                </div>
                <div>
                    <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Sahkan Kata Laluan Baharu' : 'Confirm New Password'}</label>
                    <input type="password" name="confirmPassword" required minlength="8"
                           class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900">
                </div>
                <button type="submit"
                        class="w-full py-2.5 border border-neutral-900 font-semibold bg-white text-neutral-900 hover:bg-neutral-900 hover:text-white transition-colors">
                    ${lang == 'BM' ? 'Kemas Kini Kata Laluan' : 'Update Password'}
                </button>
            </form>
        </section>

        <!-- Platform User Phase 2 Placeholders -->
        <c:if test="${not sessionScope.currentUser.moderator}">
            <section class="p-5 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} space-y-2">
                <div class="flex items-center justify-between">
                    <h2 class="font-bold text-xs uppercase tracking-wide">Ibadah History Export</h2>
                    <span class="px-2 py-0.5 text-[11px] border border-neutral-500">PHASE 2</span>
                </div>
                <p class="text-xs text-neutral-500">Fixed-layout .pdf summary for viewing and printing.</p>
                <button type="button" disabled class="w-full py-2 text-xs border border-neutral-400 text-neutral-400 cursor-not-allowed">
                    Download History (.pdf)
                </button>
            </section>

            <section class="p-5 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} space-y-2">
                <div class="flex items-center justify-between">
                    <h2 class="font-bold text-xs uppercase tracking-wide">Premium Subscription</h2>
                    <span class="px-2 py-0.5 text-[11px] border ${isDark ? 'border-white' : 'border-neutral-900'} font-bold">FREE</span>
                </div>
                <p class="text-xs text-neutral-500">Billplz checkout and Premium management will be enabled in the next milestone.</p>
                <button type="button" disabled class="w-full py-2 text-xs border border-neutral-400 text-neutral-400 cursor-not-allowed">
                    Upgrade via Billplz
                </button>
            </section>
        </c:if>

    </div>
</div>

<%@ include file="partials/bottom-nav.jsp" %>
