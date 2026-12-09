Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845116;
	b=fK5ycaDdt+4boT3hiQ66K6zUiL63bO8T6/ZDicqFjf4Kx0P7hHQopxLUGmSNySs6XsWo
	 BjaCs9zB6wcE/55nih6MhPhYmIXVsHuAypZecGZ8qFCpmpCGXiWkktMyMQdQu0Yqr34P0
	 Zze/p5s4FT21w3BijylkmICro3tIkLQ+1CFKMSvpkvakMSIk3HyF8thcKnPsq71fMlIzL
	 oF4o07SD/nvYHOn5M9nE1qw8HP3cWR71QOzmTHFqpSZjEmvNy1tLtWPbuQHywVOA1gmWU
	 stPPPCfE8LkoY6C4ouTldC8AtnuMEoqFLOv4y+e8oMSU8HKdO1lhI0//UZztZAAhOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eBo5OrUOzEahRsGdpuYlxABxOdY60yueagt/fmXG+MM=;
	b=yWP3ciMMDcd8HXEUsiAoyb8j7V1Jf0fMy9dBD1WXS1ULup6L/kCJzb3JGEPxcWZedCWS
	 JQFMmOr1t+xf53rghlBdT9G+lkv9bWJWrnyr416waQs8a+w4vCyFVxlFTIkaopfg3d6Gn
	 BxVuTFvOawyNh6tOpKhTzlP3P/dRItuhq5Ay8h8YIs0JRjAvG+/W1QAvAKQiTv0euyqpQ
	 PPE41jxpe3vU6WbX9+9Jy2dLZkKcotlxByOxWdGkwigH+8mFT8X8L1jyGgI9vrOb9ZMJx
	 rtVt1JNeg/LecjHfrQk+FF5AaF6DuwY2DMQcyLS87edVx/7z1t4uZfoCWBcgc5/89Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnV7o6pQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6329606A31A;
	Wed,  9 Dec 2026 19:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnV7o6pQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0879F1F00936;
	Wed,  9 Dec 2026 19:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845116;
	bh=eBo5OrUOzEahRsGdpuYlxABxOdY60yueagt/fmXG+MM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nnV7o6pQ4bcX3ulrUZTW6808pE7jGXBQg4vWhEVPoQxiVeZx/v1poia5QL2n/7oCI
	 ydj1iGNqF5DKN5Mnn8t9QBjic4GPBBRvmz9CbsLo+iX/2SzZplQAeEJD2AbwavIDRk
	 ccY5JvrBEUXdW7TOoWUuAC5fkP3C2h57b4gnd7V3ZjupUizRpTwKdnYOvMi3rxhZic
	 09hnudUiRPipGugx99KeIiuwFru2mubRWHJj85S83DkGncLdPECK9Jpb22t2HfSFiQ
	 u6UiqZwl9XmUt+yySogQLoHfQUnjVepj/+Awln03YsBxXH0Es/yY9gi2rW66yQtwGB
	 1Mmm9ad7n/ZLA==
Message-ID: <sashiko-outbox-259515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] hwrng: Add Cortina Systems CS7542 TRNG driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Olivia Mackall" <olivia@selenic.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
Cc: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>, linux-crypto@vger.kernel.org, devicetree@vger.kernel.org
In-Reply-To: <20261209-cs75xx-trng-v3-2-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
 <20261209-cs75xx-trng-v3-2-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:38:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwrng: cs75xx_trng_init() starts reseed without draining
  pending GEN_NEW
- [Medium] hwrng: cs75xx_trng_wait() uses 1 us poll delay causing
  zero-slack hrtimers
--

commit a10866091fd807979b1af9cf3becc759890e148f
Author: Fil Dunsky <filipp.dunsky@gmail.com>

hwrng: Add Cortina Systems CS7542 TRNG driver

This commit adds a hardware RNG driver for the Elliptic TRNG block in the
Cortina Systems CS7542 SoC, restricting hardware reseeding to the A1
revision read through the global syscon regmap.

> diff --git a/drivers/char/hw_random/cs75xx-trng.c b/drivers/char/hw_rando=
m/cs75xx-trng.c
> new file mode 100644
> index 0000000000000..0e0bf53b6650d
> --- /dev/null
> +++ b/drivers/char/hw_random/cs75xx-trng.c
> @@ -0,0 +1,188 @@

[ ... ]

> +static int cs75xx_trng_wait(struct cs75xx_trng *t)
> +{
> +	u32 val;
> +	int ret;
> +
> +	ret =3D readl_poll_timeout(t->base + TRNG_IRQ_STAT, val,
> +				 val & TRNG_IRQ_DONE, 1, TRNG_TIMEOUT_US);
> +	if (!ret)
> +		writel(TRNG_IRQ_DONE, t->base + TRNG_IRQ_STAT);
> +	return ret;
> +}

[Severity: Medium]
Does passing a 1 us delay to readl_poll_timeout() cause zero-slack hrtimer
storms during blocking reads?

In poll_timeout_us(), a 1 us delay expands to usleep_range(1, 1) with zero
timer slack, disabling hrtimer coalescing and forcing a dedicated 1 us
timer interrupt and schedule() per iteration on every 16-byte chunk in
cs75xx_trng_read() (including hwrng_fillfn()) while holding reading_mutex.

Using a larger polling interval (such as 10 to 50 us) would restore timer
coalescing, or atomic polling could be used if the hardware completes in a
few microseconds.

> +
> +static int cs75xx_trng_init(struct hwrng *rng)
> +{
> +	struct cs75xx_trng *t =3D container_of(rng, struct cs75xx_trng, rng);
> +	int ret;
> +
> +	ret =3D regmap_update_bits(t->global, GLOBAL_SCRATCH,
> +				 GLOBAL_SCRATCH_TRNG, GLOBAL_SCRATCH_TRNG);
> +	if (ret)
> +		return ret;
> +	writel(0, t->base + TRNG_IRQ_EN);
> +	writel(TRNG_IRQ_DONE, t->base + TRNG_IRQ_STAT);
> +	t->pending =3D false;
> +	writel(TRNG_CTRL_RESEED, t->base + TRNG_CTRL);
> +	return cs75xx_trng_wait(t);
> +}

[Severity: Medium]
Can cs75xx_trng_init() issue TRNG_CTRL_RESEED while an earlier
TRNG_CTRL_GEN_NEW is still running in hardware?

A nonblocking read in cs75xx_trng_read() returns with t->pending set when
TRNG_IRQ_DONE is not yet asserted, leaving GEN_NEW in flight.  Because no
hwrng cleanup callback drains it, deselecting and reselecting the RNG via
rng_current can enter cs75xx_trng_init() before GEN_NEW finishes.

Clearing TRNG_IRQ_DONE and writing TRNG_CTRL_RESEED then either collides
with the busy block or lets the stale GEN_NEW completion assert
TRNG_IRQ_DONE and wake cs75xx_trng_wait() before reseeding completes.

Draining t->pending with cs75xx_trng_wait() before issuing
TRNG_CTRL_RESEED, or in a cleanup callback, would avoid the overlap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-cs75xx-trn=
g-v3-0-e53888ee6ed0@gmail.com?part=3D2
