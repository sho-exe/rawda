<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Rawda - Login" scope="request" />
<c:set var="activeTab" value="account" scope="request" />
<%@ include file="partials/header.jsp" %>

<div class="max-w-md mx-auto md:mt-10 border ${isDark ? 'border-neutral-700 bg-neutral-900' : 'border-neutral-300 bg-white'} p-5 md:p-6 space-y-4">
    <div>
        <h1 class="text-lg font-bold">${lang == 'BM' ? 'Log Masuk Rawda' : 'Sign In to Rawda'}</h1>
        <p class="text-xs text-neutral-500 mt-1">
            ${lang == 'BM' ? 'Akses akaun Pengguna Platform atau Moderator Kandungan.' : 'Access your Platform User or Content Moderator account.'}
        </p>
    </div>

    <c:if test="${param.success == 'registered'}">
        <div class="p-3 border border-neutral-900 bg-neutral-900 text-white text-xs font-medium">
            ${lang == 'BM' ? 'Akaun berjaya didaftarkan. Sila log masuk.' : 'Account created successfully. Please sign in.'}
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="p-3 border border-neutral-900 bg-neutral-100 text-neutral-900 text-xs font-medium">
            <c:out value="${error}" />
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/login" method="post" class="space-y-3">
        <div>
            <label class="block text-xs font-semibold mb-1">Email</label>
            <input type="email" name="email" required placeholder="user@rawda.my"
                   class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900 focus:outline-none focus:border-neutral-900">
        </div>
        <div>
            <label class="block text-xs font-semibold mb-1">${lang == 'BM' ? 'Kata Laluan' : 'Password'}</label>
            <input type="password" name="password" required placeholder="••••••••"
                   class="w-full px-3 py-2 border border-neutral-400 bg-white text-neutral-900 focus:outline-none focus:border-neutral-900">
        </div>
        <button type="submit"
                class="w-full py-2.5 bg-neutral-900 text-white font-semibold border border-neutral-900 hover:bg-neutral-800">
            ${lang == 'BM' ? 'Log Masuk' : 'Login'}
        </button>
    </form>

    <div class="pt-3 border-t ${isDark ? 'border-neutral-700' : 'border-neutral-200'} text-xs text-center text-neutral-500">
        ${lang == 'BM' ? 'Belum mempunyai akaun?' : 'New to Rawda?'}
        <a href="${pageContext.request.contextPath}/register"
           class="font-semibold underline ${isDark ? 'text-white' : 'text-neutral-900'}">
            ${lang == 'BM' ? 'Daftar Sekarang' : 'Create Account'}
        </a>
    </div>

    <div class="pt-3 border-t ${isDark ? 'border-neutral-700' : 'border-neutral-200'} text-xs text-neutral-500 space-y-1">
        <p class="font-semibold ${isDark ? 'text-neutral-300' : 'text-neutral-700'}">${lang == 'BM' ? 'Akaun Demo:' : 'Demo Accounts:'}</p>
        <p>User: <code class="font-mono">user@rawda.my</code> / <code class="font-mono">User123!</code></p>
        <p>Mod: <code class="font-mono">mod@rawda.my</code> / <code class="font-mono">Mod123!</code></p>
    </div>
</div>

<%@ include file="partials/bottom-nav.jsp" %>
