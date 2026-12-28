Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798420686;
	b=BBoZkOn0wLs71LuOhSytnyMC4wgT+XiTDZD28+BElWU5znnX04+si27yRCcn34yLynag
	 yaH3TbU8QrVG5CcTFBtxU0d+ZL3I7ejij5L+iW1M2WElbC/hgYK/MwdZtfnDFljsSfx0U
	 e2+kiIMRk/8ht943Ifqu++N7IPQuLoeHK9IJvxZAPYm2QirH/roeRYuc9V8tTmu9BLC9K
	 S+bMY5oiB4mC3K0w/FHqrc52pEnrHXNAlrI5dmXztdjBN4z+M9u5Bu6FTjG+dPEvDnTpr
	 0RApzs+hsHL7TRvTl0EWw29jFN5gJ9nXRgfgjK8I21vJmPNFpbHfk3DbLoLn59fIkPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798420686;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Orz4JiOmISf+hQIHPGPxh36uS3bXWx9I0yeGpj7utY8=;
	b=eDirVSEF6gMs9nBr7A7JivdDEazgzQKjFY0spChEz9Pc8hEK74JrhS+bAQImm0pchUzD
	 KecmYSgY5nYj43kbukQ8bsU/v/WxJRksIxGoDMHt1El3NUvMtZACpNsniHn8m9ZV4OZNA
	 IWmq+J6yQrBMbpXm/oXtxE33smgl85kDXsZVDbyLRDeqgmF6AJKBu+d0UUKUBh/lmFNnk
	 a97bVbDemffYdFQeBbc7OyBkQB/U8GWUJwGlskoGgRgpVWqXonVSY7RiiYlSW18ppw1qX
	 qjqLjGPfA0zJT/x7MtaHVCLvoTsft/JCHnX8G5v1U2NqszOwPNOAfYeFfwJI24wGDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odS2J9qf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A093606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 01:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odS2J9qf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B0AA1F000D9;
	Mon, 28 Dec 2026 01:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798420685;
	bh=Orz4JiOmISf+hQIHPGPxh36uS3bXWx9I0yeGpj7utY8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=odS2J9qf5mLZUhZL4c2iWOZwRiMtwF8Jw2jZgHp0PlYxkgxJ0Hi5ZKpZh8GzsPA4P
	 2S9KMx4MWQh8aOx1PVPEvPLT21DonZwF1g8n8mv+TaovZ/ZbAu4JNQRUEoratMDK9v
	 s1rRmYodv5KeFeS7QLv3uLeZTb1fK6GUAWqJBlaZj5JLCamer6vG9kfJDdi+9EbLa5
	 aYk94KPKVrl9GnYycGzPRdUQNZK48w8272hwgOY1YPyfs0WLBVqFJYmN4Eevad0EiO
	 Hlz8xqbKCvYyPnyL77dIJBAH5t942oOM1/x6wg4U2Mwfj+/ao2sVpp7YMX0BZk9Qc5
	 qHlDLzmCqi7VQ==
Date: Sun, 27 Dec 2026 17:18:04 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: "Jason A. Donenfeld" <Jason@zx2c4.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH crypto 0/3] crypto: x86 - faster GHASH
Message-ID: <20261228011804.GA13437@sol>
References: <20261227233104.250660-1-Jason@zx2c4.com>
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
In-Reply-To: <20261227233104.250660-1-Jason@zx2c4.com>

On Mon, Dec 28, 2026 at 12:31:01AM +0100, Jason A. Donenfeld wrote:
> WireGuard uses two "cookie MACs" on the first message as an anti-DoS
> mechanism.It's not really a cryptographic use case, but good
> cryptographic tools come in handy here, as they sometimes do with
> networking concerns.
> 
> Currently it uses BLAKE2s, which is more expensive than strictly
> necessary. With WireGuard v2 reworking the set of cryptographic
> primitives in general, I am considering various options for taking care
> of the cookie MACs, by using the other primitives that will already be
> in use.
> 
> In a brief survey of different options on different CPUs, such as
> AES-PMAC, AES-CMAC, SipHash-1-3-128, and so forth, I found that the
> fastest option was actually a classic hash-then-encrypt construction:
> 
>     AES128(key[0:16], GHASH(key[16:32], message))
> 
> Testing was promising on OpenSSL, but then I was surprised to see it
> plummet in the kernel. Looking into things, I found two issues:
> 
> - The very nice POLYVAL AVX code wasn't being used for GHASH.
> - Processing of message tails, smaller than a full block, were
>   separately processed (which also affects POLYVAL).
> 
> So this series takes care of those issues, by reusing the existing
> POLYVAL code, converting key formats where required, and then adds tail
> processing. The series also fixes up a small cpu detection oversight
> that can be taken right away, independently of the other patches.
> 
> Depending on message size, ghash() now is around 4x to 6x faster than
> the previous implementation, and 1.25x to 2x faster than OpenSSL.
> Considering that this series only concerns the business logic around the
> existing implementation, I think that's a good testament to the
> pclmul-avx code we already have.
> 
> Jason A. Donenfeld (3):
>   crypto: x86 - require SSSE3 for PCLMULQDQ GHASH
>   crypto: x86 - process eight GHASH blocks at a time with PCLMUL and AVX
>   crypto: x86 - fold GHASH and POLYVAL tails into the last reduction
> 
>  include/crypto/gf128hash.h          |  28 ++----
>  lib/crypto/gf128hash.c              |  34 +++++++
>  lib/crypto/tests/ghash_kunit.c      |  26 +++++
>  lib/crypto/tests/polyval_kunit.c    |  26 +++++
>  lib/crypto/x86/gf128hash.h          |  95 ++++++++++++++----
>  lib/crypto/x86/polyval-pclmul-avx.S | 145 ++++++++++++++++++++++------
>  6 files changed, 285 insertions(+), 69 deletions(-)

Looks like you need to rebase.  I already did the first two and a lot
more too.

The processing of partial blocks at the end could use some more work,
though in AES-GCM / AES-GMAC it's partially optimized already.

I assume you really meant something like "AES128(key[0:16],
GHASH(key[16:32], pad(message)))", which is a nonstandard construction.
If you have a nonce available it would be better to just use the
standard AES-GMAC which is a special case of AES-GCM.

- Eric
