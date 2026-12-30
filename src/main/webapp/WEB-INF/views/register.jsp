<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Rawda - Register" scope="request" />
<c:set var="activeTab" value="account" scope="request" />
<%@ include file="partials/header.jsp" %>

<div class="max-w-md mx-auto md:mt-10 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} p-5 md:p-6 space-y-4">
    <div>
        <h1 class="text-lg font-bold">${lang == 'BM' ? 'Daftar Akaun Rawda' : 'Create Rawda Account'}</h1>
        <p class="text-xs text-neutral-500 mt-1">
            ${lang == 'BM' ? 'Daftar sebagai Pengguna Platform untuk mengurus tetapan dan profil anda.' : 'Register as a Platform User to save your preferences and profile.'}
        </p>
    </div>

    <c:if test="${not empty error}">
        <div class="p-3 border border-neutral-900 bg-neutral-100 text-neutral-900 text-xs font-medium">
            <c:out value="${error}" />
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post" class="space-y-3">
        <div>
            <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Nama Penuh' : 'Full Name'}</label>
            <input type="text" name="fullName" required maxlength="100"
                   value="<c:out value='${fullName}' />"
                   placeholder="${lang == 'BM' ? 'cth., Ali bin Ahmad' : 'e.g., Ali bin Ahmad'}"
                   class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900 focus:outline-none focus:border-neutral-900">
        </div>

        <div>
            <label class="block text-xs font-semibold mb-1">Email</label>
            <input type="email" name="email" required maxlength="150"
                   value="<c:out value='${email}' />"
                   placeholder="you@example.com"
                   class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900 focus:outline-none focus:border-neutral-900">
        </div>

        <div>
            <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Kata Laluan (Min 8 aksara)' : 'Password (Min 8 chars)'}</label>
            <input type="password" name="password" required minlength="8" placeholder="••••••••"
                   class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900 focus:outline-none focus:border-neutral-900">
        </div>

        <div>
            <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Sahkan Kata Laluan' : 'Confirm Password'}</label>
            <input type="password" name="confirmPassword" required minlength="8" placeholder="••••••••"
                   class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900 focus:outline-none focus:border-neutral-900">
        </div>

        <button type="submit"
                class="w-full py-2.5 bg-neutral-900 text-white font-semibold border border-neutral-900 hover:bg-neutral-800">
            ${lang == 'BM' ? 'Daftar Akaun' : 'Create Account'}
        </button>
    </form>

    <div class="pt-3 border-t ${isDark ? 'border-neutral-700' : 'border-neutral-200'} text-xs text-center text-neutral-500">
        ${lang == 'BM' ? 'Sudah mempunyai akaun?' : 'Already have an account?'}
        <a href="${pageContext.request.contextPath}/login"
           class="font-semibold underline ${isDark ? 'text-white' : 'text-neutral-900'}">
            ${lang == 'BM' ? 'Log Masuk' : 'Login'}
        </a>
    </div>
</div>

<%@ include file="partials/bottom-nav.jsp" %>
