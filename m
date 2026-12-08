Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708485;
	b=ev9I4uwFtwoxZjZkhFgAz/j7ODzhCobu9yzFt1DIyCujxTj4nP1ubplWmGGEJEaxI5eK
	 ldeVdBYQwfaYr7WZedTyUMwd84bZjLnKKzCa+fjZLYlvIBkNQV+TMmOROsI0RLimWaz9H
	 k2ctReQDr++lelaTgolt8pzwgeNPM7ZNe2Fxnn+cmtBrjtMhsDNMG3+8LEGB1HeANdkNJ
	 uUoBiMgkYv1Pn2qmH+oRLLHynpJQWTpQlIRQAfvFKieS5Wl3AYm4kFMTa6ZnmdDxEeCnC
	 9zrBMhPdJKACLaM//Bkw75mbiRwEslVzAXaydeuVQ2K23n4ALCb1tOEYBRp3gKOoHfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708485;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Puyv+ez+sjTk9egUpOZiOliltFzj8ARLAyf7kDaqGhQ=;
	b=V6+2y0i9KARpOYdtZ5sPvtkH8MMr9Symng3R/MDiNorsjspExGcba9YuQv81mEnvVeg0
	 8i6/cML1gUfXasihvZ/SkRs/qeQeVgNpLKVMQ54u/Mauo9BskfTG8PKuzyMV+GJ7fMG6g
	 uSAO6ec4X7oH5M2Ue60arXU2tvsucv+zJpXg6zxRvMiEQ3lDNG7/GTwP5kksqx2g4bkdd
	 OwBohASIWOMBwX5fEYxIaZ0DIGhShIGZpKzWpxasA+lIzL4fFmzHMdj563YTzY8teWtAY
	 ah4dHmH7Y8U/l6BYawr4evJfxYX/W/+yp4MYZIv06MLCtWnaQdpZB5TtJjZj5h9RuOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQvzz+UK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BF5606A32D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 05:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQvzz+UK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDE31F0092B;
	Tue,  8 Dec 2026 05:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708485;
	bh=Puyv+ez+sjTk9egUpOZiOliltFzj8ARLAyf7kDaqGhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iQvzz+UKcIr4w5jLRSomeQskPDLqlbVkcdIg0TM8LVxsBY9qbcnfetMCwelMVjWxA
	 y+9bfSZol1HqGdHdPJjNWOGOnwCKyopm1o6K8YyTjxIVqNyGPovmJQtGEikbgT+4F5
	 jYh/xBpykzN9rfLL4AO47R9HRAVqE0R/NjElVcIcmbmg8rgSh4c6NyawNygyu9tAUH
	 pvVCqkBrkMmxU9/gpmSI210jspl7zwfp0C3Gdy0EEa8yyv70HZE/QJ+CpmZQvm8D+8
	 1e++tLtU76azJtG7LsDF0NGTFGVYGcG4T6R+93A8SVX1/xbcsNEnuWkbMNosg5eZix
	 wOcL5I6Hkyxcg==
Date: Mon, 7 Dec 2026 21:41:23 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH] lib/crypto: arc4: Use a u8 array instead of u32 array
Message-ID: <20261208054123.GH33613@sol>
References: <20261206205118.172271-1-ebiggers@kernel.org>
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
In-Reply-To: <20261206205118.172271-1-ebiggers@kernel.org>

On Sun, Dec 06, 2026 at 12:51:18PM -0800, Eric Biggers wrote:
> ARC4's state is logically a permutation of 256 bytes.  arc4_ctx instead
> represented it as a u32 array, wasting three-quarters of the space and
> making the struct too large to allocate on the stack.
> 
> It was actually implemented using a u8 array originally, then got
> changed to a u32 array for performance reasons in 2012.  See
> commit d366db605c8c ("crypto: arc4 - improve performance by using u32
> for ctx and variables"), which claimed ~33% speedup for AMD Phenom II,
> ~5% for Intel Core 2, and ~7% for Intel Atom N260.
> 
> It's time to revisit that choice.  First, with ARC4 now being provided
> via a simple library interface, a u8 array makes stack allocation
> possible.  Second, when it's embedded in other structs, the smaller
> state saves memory.  Memory is often a bottleneck on modern systems.
> 
> Third, ARC4 is a legacy cipher for which performance isn't very
> important anymore.  And, as often happens, the 14-year-old benchmarks
> are outdated anyway, and even in a hot cache benchmark the u8 version
> appears to be faster on most CPUs:
> 
> - 6% faster on AMD Zen 5
> - 1% faster on ARM Neoverse N1
> - 5% faster on Intel Core i7-3770 as previously reported
>   (https://lore.kernel.org/r/c52bd8972c9763c3fac685d7c6af3c46a23a1477.1619983555.git.christophe.jaillet@wanadoo.fr/)
> - 24% slower on Intel Sapphire Rapids
> 
> The one negative result, 24% slower on Sapphire Rapids, could be fixed
> up by optimizing arc4_crypt() to avoid store-to-load forwarding stalls.
> But since this is a legacy cipher anyway, just keep it as-is.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  include/crypto/arc4.h | 2 +-
>  lib/crypto/arc4.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)

Applied to https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git/log/?h=libcrypto-next

- Eric
