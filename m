Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006104;
	b=tX7dF7G5f4h/RmpZy4h3zjRZ+wCnA56W3FrMcyVP4HmjAq3iDz/nCbZzwOL1oP4EaMuu
	 y3kLjXI2uvxJPYANsXxy2tSsym5prgYdMvUbOh5ByaPJZkmgEPHBPnohcq5J3G6jLXR/4
	 mPQJNtiP0HP/RRmR2OE8so9aPdUjdBxh7Cf5kMhZhF9v8as80m9bCk3aNeBSdC8Ke1t6B
	 qPL0OIVDiFf6Ky4/U4MTH+h7yit4GeNlIS6166K1vaJ0EL7LyQ4M+NpTp0OYs38GIzm+t
	 Gh3qwnN5WJzcl0SM/0MaJjxh24RPDvj04zqXHbZTpqOlYc2rLkqmpsA+sEqFHzydtYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006104;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a7SK+ZUponH0R3HEx3OWDQueOxz4sdpatR1oAMZaihk=;
	b=gWtupI5jU9zOghbpkRz5S/OlIDfWv9p44kVE/4aIv8qeDlFmBz+BH5DO4pYMXaZGem1o
	 p+CIA8gkqczi2XLqLcgyg6rwvcYpY44lYBzxU5WkJzHo0yS2WQ+clbJacloux2zTCXVvS
	 zQUGG0325pqLAiUWP58S9ajDBEJByuBLpwJ39qJIiKkgldaA0eYzZqLc9y1Gokp9/VZdI
	 5zT8ZGG9kBLNtE1/yGGKfChx6twRJiIlGQNTQ8VVrSG7gQeMZiEsr37ODwLkus36fZ3eL
	 ydqyZ4aWuBWxM2HtGtg69aKxrpUVapSvyS0NS+W0I5UsQdPK6qF5Rr/JQJoVwZIOmmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD+A+P46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DA6606A31A;
	Wed, 23 Dec 2026 06:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD+A+P46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422B11F000D9;
	Wed, 23 Dec 2026 06:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006104;
	bh=a7SK+ZUponH0R3HEx3OWDQueOxz4sdpatR1oAMZaihk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JD+A+P46c/FpHnjz/Owy9a9Ou1E1UYbwjsoS0UgwLOohQdvHrsr0Fzvm/1XkjuyMO
	 EA5pBQyHi1aTHbxIXeCBT8TGh68qZeb5yDCMWVLJPLFN39zz74KvU7n9j2V7Qe4+EI
	 UXuTnSlmrbR70kfZqg9rLUTeNt4kJp8FBKLsm4Wo2uKUt3bolItLFC2lwYjp8ZBT/Q
	 TsyojPqEfdvoFnYF134QmQu7eqSsvyal/z1n0KzPDEQY8uj48AW5RjMJHYGpFugMdT
	 DKPlXLXvQFQgYLYRBkoRhu6p7FRyTUjCBGrq30vSXS3Jn6UumZBDiQOkJ5grDetG4Y
	 tFE0ZBqXeL/Ag==
Date: Tue, 22 Dec 2026 22:08:22 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-crypto@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH 2/3] crypto: hmac - Prioritize HMAC library over template
 instances
Message-ID: <20261223060822.GE5662@sol>
References: <20261223054711.170101-1-ebiggers@kernel.org>
 <20261223054711.170101-3-ebiggers@kernel.org>
 <sashiko-outbox-285609@kernel.org>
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
In-Reply-To: <sashiko-outbox-285609@kernel.org>

On Wed, Dec 23, 2026 at 05:56:44AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] crypto: hmac-*-lib priority 310 shadows priority-300 hardware
>   HMAC drivers
> --
> 
> commit 55b4b5951817b3c096fa280653832b383b06886f
> Author: Eric Biggers <ebiggers@kernel.org>
> 
> crypto: hmac - Prioritize HMAC library over template instances
> 
> This commit raises the cra_priority of the six direct hmac-*-lib shash
> algorithms in crypto/md5.c, crypto/sha1.c, crypto/sha256.c, and
> crypto/sha512.c from 300 to 310 so they take precedence over hmac()
> template instances wrapping the underlying hash libraries.
> 
> > diff --git a/crypto/md5.c b/crypto/md5.c
> > index c167d203c710a..125b187c81987 100644
> > --- a/crypto/md5.c
> > +++ b/crypto/md5.c
> > @@ -196,7 +196,8 @@ static struct shash_alg algs[] = {
> >  	{
> >  		.base.cra_name		= "hmac(md5)",
> >  		.base.cra_driver_name	= "hmac-md5-lib",
> > -		.base.cra_priority	= 300,
> > +		/* 10 above hmac(md5-lib) */
> > +		.base.cra_priority	= 310,
> >  		.base.cra_blocksize	= MD5_BLOCK_SIZE,
> >  		.base.cra_ctxsize	= sizeof(struct hmac_md5_key),
> >  		.base.cra_module	= THIS_MODULE,
> 
> [Severity: Medium]
> Will raising cra_priority to 310 shadow hardware HMAC drivers that
> register at priority 300?
> 
> __crypto_register_alg() prepends new algorithms to crypto_alg_list, and
> __crypto_alg_lookup() only replaces best when q->cra_priority > best.
> Previously, priority-300 hardware ahash drivers loaded after hmac-*-lib
> won lookups and replaced spawns in crypto_alg_finish_registration().
> 
> At priority 310, hmac-*-lib (here and in sha1.c, sha256.c, and sha512.c)
> unconditionally beats eight priority-300 hardware drivers, including
> safexcel, atmel-sha, tegra-se, and ccp.  Callers like IPsec AH in
> ah_init_state() will fall back from hardware offload to CPU execution.

These were already tied, and as we know the drivers are usually worse
anyway and set their priority too high.

If there is a particular driver that isn't horribly buggy and actually
helps, it can always be boosted up again.

- Eric
