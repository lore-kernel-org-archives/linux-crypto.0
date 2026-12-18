Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629336;
	b=cK0W6mxZQ2ckRG6RKYa9RhqxuUXcAjY1Sr6vk7ZfO62PVkVitwxlGFKqGrePoVmVZf8B
	 6LaTFTg0zTxHdphNVZW8p0eYG+4XnD/FZRI/rfMGya9B7Uijv7uthz4lQMGWudZMI0Vx4
	 lgwQhXWl47W30N4T1gNzYrBYRfNREO1oZj8JxJi8dAQGNVfXBCeCbU2yr3+b4poNNsmFz
	 QPiOgbDaOuwZnEVjCygPZknZlVL9qTRlWN/11tV2pO/22cnPL6zghOCuNh+s5i3AohbNx
	 Rhx0LnpgneY+Ck3lRTTq/8yN+Rtld0HW+LfUn35w4XtIoBIfc75XmSn1psIki+OqFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HYBfo/As4EtohKU3BiyeiXxKeH/UZJG/xF7YT+ze8Kc=;
	b=nyNaVsUon63vznBPRTi/8cXHW6m291uPvl2B0YTN6EAOEw0xlJ5Z0oMaPVTO/QTJn8jd
	 Y2iDx6vjbpRF0ox9BliSUbHypvdt5E0+WBCOZCJKb1KSrzU8v2ALXFgU0zBZMRxTBj8SJ
	 XtvVw6areFwXATay5uMcBO/LpNWwSMHicRN2NGBkPOSrH/VobtwfvwoBGYkRveD1kv/F4
	 Ud+iu93buU+1gInpYsLPpkE0dpMi0ABpZMciIRZnZAmpTzO1rrLnutKJWCNPuCQkOLEwa
	 hmLOJ9wVrDXJ/9IgGwsgJSJFnIXHUSMQeZCT8mpFrmZnTdhazjHbCKn3NpO0nrRetOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojnPumgS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804D3606A32E
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 21:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojnPumgS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40791F000D9;
	Fri, 18 Dec 2026 21:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797629336;
	bh=HYBfo/As4EtohKU3BiyeiXxKeH/UZJG/xF7YT+ze8Kc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ojnPumgSE7BgSIbaLTom7b3+dH2NBJ78WXz8PqQuVfqFOO+2RBJo+a+Y95BCv/DOx
	 fJWDN/r4FpicqzGqvB6hgnk8pvJ2lFX/o1jMNKdbR68iccLY25CeSuwm02iSrPZEO7
	 imq9PYY7gkCvQoKOY34tMxAp8JPaiQJ6r+zkEUXlZ8mL371d3hAkKdigpXRlDuGJJL
	 0J2MZjslNrv5xs0Dy+L6As6t25OVHkb6sO4nCxsIwvLvWpf0TNGAPiWCgBLn6ze8XX
	 SWdN3bJhb+cWNNN4lOF62sbL7KtDjyrf2vqMVfi/Hiczbm/M7za5+ZgIaCF64uE0ce
	 75PjXGdTnGIEw==
Date: Fri, 18 Dec 2026 21:28:54 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH 0/3] lib/crypto: x86/aes-gcm: Clean up comments and names
Message-ID: <20261218212854.GB3296188@google.com>
References: <20261217092453.208122-1-ebiggers@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217092453.208122-1-ebiggers@kernel.org>

On Thu, Dec 17, 2026 at 01:24:50AM -0800, Eric Biggers wrote:
> The AES-GCM assembly files were written at slightly different times and
> a while before their integration into lib/crypto/ and the addition of a
> new gf128hash file paired with each one.  As a result there are some
> minor inconsistencies in the code, naming, and comments between
> aes-gcm-*.S and gf128hash-*.S, and also within aes-gcm-*.S themselves.
> The commits that moved them into lib/crypto/ handled a couple of these
> already, but most were left as-is to reduce the diff.
> 
> Therefore, this series cleans up comments and names in aes-gcm-*.S.
> There are no changes to the generated object code.
> 
> Note: there are various cases where things are done a bit more optimally
> in one place than another (usually with the newer code having the more
> optimal version).  Later commits are planned to address those.
> 
> Eric Biggers (3):
>   lib/crypto: x86/aes-gcm: Clean up comments and names in AES-NI code
>   lib/crypto: x86/aes-gcm: Clean up comments and names in VAES+AVX2 code
>   lib/crypto: x86/aes-gcm: Clean up comments and names in VAES+AVX512
>     code
> 
>  lib/crypto/x86/aes-gcm-aesni-x86_64.S | 245 ++++++++++--------
>  lib/crypto/x86/aes-gcm-vaes-avx2.S    | 219 +++++++++-------
>  lib/crypto/x86/aes-gcm-vaes-avx512.S  | 352 ++++++++++----------------
>  lib/crypto/x86/aes.h                  |  27 +-
>  4 files changed, 403 insertions(+), 440 deletions(-)

Applied to libcrypto-next.

- Eric
