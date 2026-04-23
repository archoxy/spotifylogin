$page = @'
import LoginForm from './components/LoginForm';

export default function Home() {
  return (
    <main className="min-h-screen bg-[#030303] text-white flex items-center justify-center px-4 py-10">
      <LoginForm />
    </main>
  );
}
'@
Set-Content -LiteralPath .\app\page.tsx -Value $page -Encoding utf8

$form = @'
'use client';

import React, { useState } from 'react';
import SpotifyLogo from './SpotifyLogo';
import EmailInput from './EmailInput';
import ContinueButton from './ContinueButton';
import SocialLoginButtons from './SocialLoginButton';
import SignUpLink from './SignUpLink';

export default function LoginForm() {
  const [email, setEmail] = useState('');

  const handleContinue = () => {
    console.log('Continue with email:', email);
  };

  return (
    <div className="w-full max-w-[420px] rounded-[32px] border border-white/10 bg-[#121212]/95 shadow-[0_40px_140px_rgba(0,0,0,0.55)] backdrop-blur-2xl px-6 py-8 sm:px-8 sm:py-10">
      <div className="flex flex-col items-center gap-4">
        <div className="flex h-20 w-20 items-center justify-center rounded-full bg-white/10 shadow-[0_20px_40px_rgba(0,0,0,0.25)]">
          <SpotifyLogo />
        </div>
        <div className="text-center">
          <p className="text-[11px] uppercase tracking-[0.4em] text-slate-400 mb-3">Spotify</p>
          <h1 className="text-3xl font-black text-white sm:text-4xl">Log in to Spotify</h1>
        </div>
      </div>

      <div className="mt-10 space-y-4">
        <SocialLoginButtons />
      </div>

      <div className="mt-8 flex items-center gap-3 text-[11px] uppercase tracking-[0.35em] text-slate-500">
        <span className="h-px flex-1 bg-white/10" />
        <span>or</span>
        <span className="h-px flex-1 bg-white/10" />
      </div>

      <div className="mt-8 space-y-4">
        <EmailInput value={email} onChange={setEmail} />
        <ContinueButton onClick={handleContinue} />
      </div>

      <div className="mt-8 text-center">
        <SignUpLink />
      </div>
    </div>
  );
}
'@
Set-Content -LiteralPath .\app\components\LoginForm.tsx -Value $form -Encoding utf8
