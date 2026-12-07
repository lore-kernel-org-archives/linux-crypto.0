Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651798;
	b=ELGJujN1R6vfnj5XqwlXERc6FN71LD1nQiNQQmB3uL5iBadggbx58HLHyNc05Ll2o6Ud
	 +z389PAXO/Te15qEIX3FfNEf9H76ojG5jO+CW0s/K/RcChI1RrbXVRZVWQD1VOx45MJfd
	 WOpQHee5keiefb3Q4QdPZIEpk1k4f9E+wa1rEtcTOU6i+JfRuFUKrdwjC6oPGaa5aU7SD
	 5kbTAeiEgUj8VsYpp/sJdIvotuBfBWOehM63km38LwLhjxX7ytBcU0ZyPjUracw0XH7Wv
	 0MoSqpqyIUPe6yWZWEZGLb9chGvSfstt8oxKq4lBTjFiLZrCxdgyVg2Fq1bPdY7gnnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KbNBrscxrvYxJcdf7sBNUvFH8vyx8oRDokK+Hh4dmHQ=;
	b=hoh8pgsmYaNUOZlODiSwVCW7wqhJF5kLbpH5NVTavcvPOycaZZfXeK1LXwQ/DYNydmD3
	 R0G4RG9FbLGnVp+w9tcy4YHn6vKZna9zJ/OF/rAwune6t2GaM0xoOYau4GkdKqdpV8Yle
	 NPBGc5V4NBc9FP9JeYv9X/v0XFtRCUT7dm+BLk72VmZHa5v1SCSTsEYaz3EfGORb3Sf1w
	 XjacgFFBXqc5SpDONmxMBOfFnHT5kRMfdymbEY70iqGD/+OpcO7byWTzTthunm1I3LiBQ
	 A3rrc+PnDB+Ac5XebfGv3G5WL9+oTy+rjaHoIFDTcDVEdKxjYE6a3pS8tQ+FpGjs0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVFVvj66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5F4606A322
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 13:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVFVvj66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A671F0093B;
	Mon,  7 Dec 2026 13:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651798;
	bh=KbNBrscxrvYxJcdf7sBNUvFH8vyx8oRDokK+Hh4dmHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SVFVvj666Hyoe/6Qg2VsijUB8RRv9+6341fAbHCeXfNBvkS/d1qAJPjbd1tkZch1e
	 ZcoyKUU/HtidcptgZ7GOZZIYDjgpv6h+ty9+aJCCC44ZpOBOyaoaTpHkLHVmq7Lv0p
	 FxJFA908NH8wOX8vcThZpehSAU5SgHm6hqfIt5z2dcD7fMEmHddgvN4cr5d9qEQb83
	 7X+C3x4UlAnOBZlCyoOzGqjBro8FdR8K51GmTJxybkKWys+a1X34vqpe4dKuxEoNpq
	 EnCyQGjekvucJEDDLa+4R3EJee2ExZBhDNGzimCl8THUMZY+x3Uy/SBjBvmDvjChZH
	 PPo/+GF1bS1Qg==
Message-ID: <sashiko-outbox-254184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: drbg - don't use the jitter RNG's output buffer
 after a failed read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261207134331.952105-1-rc4d5a@protonmail.com>
References: <20261207134331.952105-1-rc4d5a@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:56:37 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] crypto: drbg: commit message inaccurately describes baseline
  drbg_seed()
- [Low] crypto: drbg: Fixes trailer cites 8f7977284331 instead of
  97f2650e5040
- [Low] crypto: drbg: drbg_seed() drops pr_devel() log on tolerated jent
  failures
--

commit c2b925be00418b41520b6facea24859bcc31bf86
Author: Ryan Prinz <rc4d5a@protonmail.com>

> crypto: drbg - don't use the jitter RNG's output buffer after a failed re=
ad
>
> drbg_seed() asks the jitter RNG for entropylen bytes into the second
> half of entropy_buf. When that read fails and the failure is
> tolerated (non-FIPS mode, or a transient -EAGAIN during a reseed),
> the code still doubled entropylen and fed the full range into
> drbg_hmac_update(), even though crypto_rng_get_bytes() never wrote
> anything into that second half. jent_read_entropy() returns early on
> a health-test failure before copying any bytes, so the region holds
> whatever was previously on the stack.
>
> get_random_bytes() already fills the first entropylen bytes
> unconditionally and meets the seeding requirement on its own, so
> this doesn't appear to weaken the DRBG output. It's still reading
> uninitialized stack memory as entropy.
>
> Fixed by only doubling entropylen when the jitter RNG read actually
> succeeded.

[Severity: Medium]
Does the commit message still match the current tree?

Commit 84e9490f10e8 ("crypto: drbg - Don't use uninitialized stack data")
already zero-initializes entropy_buf in drbg_seed(), so a failed jitter RNG
read no longer feeds uninitialized stack memory into drbg_hmac_update().

Two other details in the changelog are also out of date: drbg_seed() calls
crypto_jent_get_bytes() since commit df64b8270213 ("crypto: drbg - Use
jitterentropy library API") rather than crypto_rng_get_bytes(), and
jent_read_entropy() writes in 32-byte chunks per iteration so a health-test
failure on a later chunk leaves earlier bytes written to the buffer.

Not doubling entropylen on a failed read still avoids mixing zeroed or
partial output into drbg_hmac_update(), so rewriting the changelog to
describe the current code would make the motivation accurate.

> Fixes: 8f7977284331 ("crypto: drbg - ignore jitterentropy errors if not i=
n FIPS mode")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>

[Severity: Low]
Should this Fixes tag point to commit 97f2650e5040 ("crypto: drbg - always
seeded with SP800-90B compliant noise source") instead, or be dropped if
this is rewritten as a cleanup on top of 84e9490f10e8 ("crypto: drbg - Don't
use uninitialized stack data")?

That commit introduced the fallthrough on a tolerated -EAGAIN reseed error
that still doubled entropylen, before 8f7977284331 ("crypto: drbg - ignore
jitterentropy errors if not in FIPS mode") extended that condition to
non-FIPS failures.

> diff --git a/crypto/drbg.c b/crypto/drbg.c
> index f3fed6ded5b5f..99a2af7bcdb28 100644
> --- a/crypto/drbg.c
> +++ b/crypto/drbg.c
> @@ -298,9 +298,11 @@ static int drbg_seed(struct drbg_state *drbg, const =
u8 *pers, size_t pers_len,
>  					goto out;
>  			}
> =20
> -			entropylen *=3D 2;
> -			pr_devel("DRBG: (re)seeding with %zu bytes of entropy\n",
> -				 entropylen);
> +			if (!ret) {
> +				entropylen *=3D 2;
> +				pr_devel("DRBG: (re)seeding with %zu bytes of entropy\n",
> +					 entropylen);
> +			}
>  		}
>  	}

[Severity: Low]
Moving pr_devel() inside if (!ret) drops the seeding entropy-length debug
message whenever crypto_jent_get_bytes() returns a tolerated error, even
though drbg_seed() still seeds with entropylen bytes from get_random_bytes(=
).

The !drbg->jent branch above only exists to emit the same pr_devel() call.
Changing the structure to if (drbg->jent) { ... } followed by a single
pr_devel() would avoid the duplication and log the actual entropylen on
every non-fatal path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207134331.9521=
05-1-rc4d5a@protonmail.com?part=3D1
