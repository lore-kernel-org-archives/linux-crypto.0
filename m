Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655832;
	b=pEPL2CkjEggkDC4g7oYllJNm5AjstFRb5ue8g/rgzJ2w04saYC8+hXNrr7UVqGAtcp+T
	 rnoAiAq95lnrKMe8kbmE/KA8xSkWnyThBheFqNIBIB5BjhqXA0xF2KVCmtaY256KQ3ny8
	 LTGKOofZn4jbaIEBnt/p8TrVVYEwe9XvEBa4u0tFgAY596ZM2NKPSgH8NVfiSuem5sxic
	 Lpz+6kEA6YGvK/H3PFc9Ev26qFsnqujVkN+frvOLflIiJvkaJ335K/5tMaBx3Ig0bGWC6
	 khJjmEFQy8VXVFZwMEryUiPjcEKoPw3qXKTDuHzK2PtvT6+ZzuCndowydqbGyRrd8NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XyFbS+79g1crsQaLjGk7fnGJ4TgTObDsOZsxNWaYzJw=;
	b=nTdDNWN0StyLyOGbIIbklicZfHa4wgjOHH8TGPtx97vAVcJTmtH4TC9wkdV3PZurMhrw
	 XnpVGFWlXplwC2mqGLor7Hyg/Xuet/Hkpg/3fGshJEWuJzd6bnyJehvKyM5hPz0h6JEgL
	 V8eiCAGTEQbg+E9qlFarCK2D7KTM/dtwoxvEfRTtKCn5qfZ5e9Zib0DCRngvjkHBDPFvH
	 s/EZpIt2eFM2IDCaCOtVvcgacSsEwE+2aCnuyWI1Mv/RlD/5FgB5Gu6SENvbR5V/RcYHQ
	 hB+c3d4xHiJhST4xDBwQWfx4jFBOQMeLnCBdGq72Zof7y1DgN6HwTopDQ//d79433yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNDX92TO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A31606A695
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 15:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dNDX92TO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239031F00936;
	Mon,  7 Dec 2026 15:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655832;
	bh=XyFbS+79g1crsQaLjGk7fnGJ4TgTObDsOZsxNWaYzJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dNDX92TOD1xXHfk0LFmkFXL6G0nFBtZBzj9rMlXXP3b5/BgffsvMSgsxrMhyf18BQ
	 68PsunVGaMFDEbzKX2FZQZRltV9G6R31i1ddrDbWgPZgoDWmHzqrqN04x1+G6BQFmG
	 24uX8yStuzsB5npxz4nQF4QV5m75zL3K21TVV2XhYrxjLq/D66DN40OcWNqk5y2EwQ
	 vPz6lgVKAu7IBtA5sK7Qaipor9/hAudwv8/r2lskdfE4tgigighafukGJtdIwsdB4/
	 xy6kk37z5n2I3xSBvg90O0q9X4z/qBow6vkxN7wC7DITfxQE6e8BRTZE0/aAZ/KSjg
	 w9gGl01pGpkaQ==
Message-ID: <sashiko-outbox-254311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] crypto: drbg - don't use the jitter RNG's output
 buffer after a failed read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261207143047.957998-1-rc4d5a@protonmail.com>
References: <20261207143047.957998-1-rc4d5a@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:03:51 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: drbg: commit message inaccurately describes baseline
  drbg_seed()
--

commit abc8cff11d5e0787597b71e51b849f7fc0f422da
Author: Ryan Prinz <rc4d5a@protonmail.com>

> crypto: drbg - don't use the jitter RNG's output buffer after a failed re=
ad
>
> drbg_seed() asks the jitter RNG for entropylen bytes into the second
> half of entropy_buf. commit 97f2650e5040 ("crypto: drbg - always
> seeded with SP800-90B compliant noise source") replaced the previous
> unconditional bailout on a jent failure with a tolerated-failure
> path, but left the following entropylen *=3D 2 unconditional.
> crypto_rng_get_bytes() never wrote anything into that second half on
> the tolerated path, since jent_read_entropy() returns early on a
> health-test failure before copying any bytes. The code still fed the
> full, doubled range into drbg_hmac_update(), mixing in whatever was
> previously on the stack. commit 8f7977284331 ("crypto: drbg - ignore
> jitterentropy errors if not in FIPS mode") later widened which
> failures take this path to any non-FIPS failure, without touching
> this.
>
> get_random_bytes() already fills the first entropylen bytes
> unconditionally and meets the seeding requirement on its own, so this
> doesn't appear to weaken the DRBG output. It's still reading
> uninitialized stack memory as entropy.
>
> Fixed by only doubling entropylen when the jitter RNG read actually
> succeeded, and logging the single-length reseed on the
> tolerated-failure path instead of staying silent.
>
> Fixes: 97f2650e504033376e8813691cb6eccf73151676 ("crypto: drbg - always s=
eeded with SP800-90B compliant noise source")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>

[Severity: Medium]
Does the commit message accurately describe the current drbg_seed()
implementation?

Commit 84e9490f10e8 ("crypto: drbg - Don't use uninitialized stack data")
already zero-initialized entropy_buf in drbg_seed().  On this tree, this
patch avoids hashing zero padding or partial bytes in drbg_hmac_update()
and fixes the doubled pr_devel() count, not an uninitialized stack read.

Also, drbg_seed() calls crypto_jent_get_bytes() rather than
crypto_rng_get_bytes() since commit df64b8270213 ("crypto: drbg - Use
jitterentropy library API").

In addition, jent_read_entropy() writes 32-byte chunks (DATA_SIZE_BITS /
8) per iteration, so a 48-byte initial seed that fails the health test on
the second iteration returns an error after already writing 32 bytes.

Finally, the Fixes: tag uses a 40-character hash instead of the standard
12-character form, and pairing it with the uninitialized stack read claim
misrepresents what this patch fixes on top of that commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207143047.9579=
98-1-rc4d5a@protonmail.com?part=3D1
