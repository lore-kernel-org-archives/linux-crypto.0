Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670588;
	b=Pk1IM1+dHYLZuy85DCUyHbYbCEMjxz037aNgEq89Ptv0F57Roiut7i7t/lSXdr5MGl8E
	 ET3DcAsmrfZ3upxIF2w8gdQDS9CnCGMCE7MjC+RXaZeDit/Un53+3z9oxKB1Wbk37MUnb
	 Mc1KS+k1Mymm3RYdcG8yiWWQYpG8RIeFlW08F5NbORVlyUnsOHg0V4hR7NtcrH/dVhacr
	 NqvU9w4B1yuQv/iJf0HmctcE5MhB7c7D2Gi6xJyz18iqFwIVA5cG8WYXoJHVy/a4FH8V5
	 QSl/4eEqrtG9QBNkBZ3jgDRSq+z/h30bCCDDuxkqh/kuxQxaAuGsTOMED2MRwZ7WIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/qX2Sc8ZoyDzEYuwQxeik9A7S5tP/3J072gat1zGXOs=;
	b=xVOm0bqHDD1myRtTYuKHLQKjeWaifKbcwj5lId89XOEWqvJharq9vKmUTbxSt/2yiJ8i
	 3MTl3vhyEXzchAU5vH+mxTOwcQnVr7q1mEp2QRfvd/UKN9Jw2/MNkt3Qkhm1RXonAv064
	 88YWhaSD1DDmeoULsLm8LobEFK1SSW6JJuKnHjLItrnIjBZnWwZM/LOYqEChreiMr9pN6
	 YY0vhQ3ognP/t/dV4eqhvw4Ftl2S9+5Uv0zRdneFoMiOyCFgbdUna7z01c9zrBSq+/KoM
	 jrqMBjWRBbUcop/oA7hErnmCdg8e8QoYdF26Y1vDdS2CGC+vvQ4m0pZ+s7X32BQm0qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwTwxST1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DFF606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 19:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwTwxST1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D351F0093B;
	Mon,  7 Dec 2026 19:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670587;
	bh=/qX2Sc8ZoyDzEYuwQxeik9A7S5tP/3J072gat1zGXOs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mwTwxST15Ae3HUSKks8/u+yel5UBxq5qaB86ueDACXSfOHJZnJ9mMPPMTZC8qw9GK
	 h7cwkebYgUrmzuABLMU/7DbFdkqPVUTgFM+2HURU5JFxvsh6dOEjeugYMVNHT1Lq+0
	 hrQmjtG95JNHBlCJAJGnWFg0YAcpQrA4/53/iSI4WTztbcA1Gnugy/ghnhGmUInHbn
	 lJowxqRemoHjnbpB6C091KQp1fuiZuGBLqcqQIqj2v/8fzD8X7EwyW+hFPqoVUCiHV
	 pmZ76cSvSLIoifnricpsXh6OpkPmLdGKl9e5cZVMVGdiuU6bMuRPf8Qye+bjRFvYlg
	 SN2wkkIUeC5rw==
Message-ID: <sashiko-outbox-254835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] crypto: drbg - don't use the jitter RNG's output
 buffer after a failed read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261207181338.978345-1-rc4d5a@protonmail.com>
References: <20261207181338.978345-1-rc4d5a@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:09:46 +0000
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

commit dee6661984d2df4533812436b905ba52042382d5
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
> previously on the stack.
>
> jent_health_failure() (crypto/jitterentropy.c) only reports a
> failure when fips_enabled, so jent_read_entropy() cannot return
> nonzero at all outside FIPS mode. The only way to reach the
> tolerated path is FIPS mode, during a reseed, with a transient
> -EAGAIN; initial seeding bails out on any jent failure regardless of
> mode. commit 8f7977284331 ("crypto: drbg - ignore jitterentropy
> errors if not in FIPS mode") doesn't widen this to non-FIPS mode,
> since there's no jent failure to tolerate there in the first place.
>
> get_random_bytes() already fills the first entropylen bytes
> unconditionally and meets the seeding requirement on its own, so
> this doesn't appear to weaken the DRBG output. It's still reading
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
Does this commit message accurately describe drbg_seed() on the current
tree?

Commit 84e9490f10e8 ("crypto: drbg - Don't use uninitialized stack data")
already zero-initializes entropy_buf.  On a tolerated -EAGAIN during a
FIPS reseed, drbg_seed() hashes 32 trailing zero bytes and logs a doubled
byte count in pr_devel(), rather than reading uninitialized stack memory.

In addition, commit df64b8270213 ("crypto: drbg - Use jitterentropy
library API") replaced crypto_rng_get_bytes() with
crypto_jent_get_bytes() in drbg_seed().

Updating the changelog to describe the actual effect on the current tree
would avoid misleading reviewers and stable backport automation into
treating this as an active uninitialized-memory fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207181338.9783=
45-1-rc4d5a@protonmail.com?part=3D1
