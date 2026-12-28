Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482216;
	b=U0PgWpskVprvro+8c60/EV/N9cpO+zu19R9Y02yY/nBOFZMGOtAvDG+BKm6ECB3A4fuT
	 fVD8jani0TGYTxj9UVF7mNd4EnkQbeyhrAGtIQ1Kgnb/oZWysGck8IxkTvK3TbG+OIe3C
	 3EJmOA6lq36r92yeO5Q8ZUbmv19RUEWlcmU2G+ugti93Ufr+w5w5NhRYtKPchlrVIQPXc
	 uz562ZycjLx7vv4QSUQU0RkPs/brgLxP+t06wmHxhw8557vOtTMbF268E3HRJzJpMjNpK
	 LBbLa5t1iStv2EerQFJUt27+AL/lcud/ESk98AHuF/rXrouAC11u3bAxOqVGcKEp+sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482216;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NCMYUy4r4gfD1fU7w5MvLQaIIvQNzCe3vSOIeU0qbtk=;
	b=OdGUWVGXUnzWGqwL2s0c+ut3JAxxgcyOLmgxReZ2N+tlrQCp3XhFaekXHa0yDCB9dVgo
	 h277w5O8ODoZRJU1Q3ycqklwilmeEaJBvEuqUESMF0ZISUIJ1O9teK1g+bTDOlojkMOMG
	 4jRl/nzWW+K35Fmz3OzRbSt7eY/vguW8b1kBBuirx+5kK53krflJtKzL4oXeKPCf/9S5d
	 fY9Fa0joXTJ7xk468pnFrLW/3Y74U6PHmXZPchrHpsQtcJ2A4Ft3QxEeliCtIQgb3iq5x
	 U8utPLGMxGqNGNhXQB/vFVOHSG5e6ZBmf1zZi9Ba6EjPdGLLtQ6o3BBpG52WQ4gCyWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuDhJx2f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCFC606A335
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 18:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuDhJx2f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7BA91F000DB;
	Mon, 28 Dec 2026 18:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482215;
	bh=NCMYUy4r4gfD1fU7w5MvLQaIIvQNzCe3vSOIeU0qbtk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QuDhJx2f5xiUKDC6ssK60PL8+mg5R6itrMGajvs1aJ8roNKCHgDVGLSl339RM5oac
	 WOX2cnOe5WPexwQkfC9Uk9feNnIb8E1ZnYWes0j+XVCvMvEmXc6c2BEovUQRvtdGwl
	 +KJ6XqY5ndfsrGzzCmy+QgLY99n0dbcYPV158XiwSYduflsn1ZqCuFKNg7D3DOIDwL
	 veUGuu/AS4CEhkcboQFNj/H7QEm8g0vV6hxA+4S/jkkbC1bybMFaVzfviU0QwBn78N
	 Jb27AoFMlFSTrY8td/Ff91sSdpaad670cwPHKjvVbCDm+6skYxHl1smVZt3GLVdk2V
	 CntP/mhvoR9RA==
Date: Mon, 28 Dec 2026 10:23:34 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH] lib/crypto: tests: Add long-length incremental AEAD and
 skcipher tests
Message-ID: <20261228182334.GD2550@sol>
References: <20261227204721.177922-1-ebiggers@kernel.org>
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
In-Reply-To: <20261227204721.177922-1-ebiggers@kernel.org>

On Sun, Dec 27, 2026 at 12:47:21PM -0800, Eric Biggers wrote:
> To bound preemption latency while using kernel-mode SIMD/FPU,
> arch-optimized symmetric cipher implementations can process data in
> chunks, often 4 KiB or 32 KiB.  Of the code tested by
> {aead,skcipher}-test-template.h, currently only the x86 AES-GCM code
> actually does this, but more code is expected to do it soon.
> 
> Commit 50f027997152 ("lib/crypto: tests: Test some longer lengths in
> AEAD tests") and commit 048d80634195 ("lib/crypto: tests: Test some
> longer lengths in skcipher tests") helped, but testing gaps remain such
> as AES-{GCM,CCM} incremental updates and AES-XTS continuation calls.
> 
> Therefore, add test_aead_incremental_long() and
> test_skcipher_incremental_long() to cover these cases.
> 
> Do this instead of simply increasing the max_data_len of
> test_aead_incremental_updates() and test_skcipher_incremental() so that
> the test runtime does not greatly increase and so that specific edge
> cases are tested.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This patch is targeting libcrypto-fixes

Applied to libcrypto-fixes.

- Eric
