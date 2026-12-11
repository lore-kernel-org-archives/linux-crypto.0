Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023124;
	b=g9YELGzZIfRdK4ZcsVvTnF5eadZwo9OY20oJfleuP6/oyCsB9ne9xCdueynVWxV9y0Yx
	 gkMYj4LJNKOpBcTR8Dxvc+V2aXvQL0CzqSLfEcI9Ev3cbW0AEtukM/y3iumyK85lTrf0c
	 19w9443TVVlxmDpac0GvrXU8hYmQWs48/mRiCleENHluMZvTku3rnHeV7fDTwAsKr26r9
	 rpeKIh2xont3WdenZfamXbFlTo+0ZSoEAy2PFK+WQwJ34+QsPlANUH6wUAAih8D3mghKR
	 le+dnrMfiH4oc2miG5892LjoQ1khOWK1JPzy5hx34SS1S01kWTUbo+dFb4HfJnA5n+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/CzqaiohWy++h1BDCXS/6quWVnq1D7wNLPaE2b3vGqs=;
	b=EZH0Hvhs+I235DDq6a45mnM8QL6BfWmGy+7iiX1pHbTx0YP1FCkJcC0faRiW7/U8Br8O
	 bT6ff0d33Kn03t6BlOlABmmxfTKB7aT0Rnf5rECgJL0CJK3LE0oBWzarlbv637zvmP863
	 8cI5v1Q/YSX03QaS5gGngA4YPLQP6bGffvp0GJXTwJFl+yRwtRrljPWIXnGU+4EKZ7Ujj
	 CFbaOruA8h/rxx63024CLdzlDuyEbLCUWNga2a20e4NXKIipq2HtbKkJL5kwCF9Pks7AN
	 PziZjvrCQRkwyM2bLlLxhovF37x1nGeLoh06lOb77JcMYMWldi8RAP9TGx1PE0eqmVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luverg2g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42068606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 21:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luverg2g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2691F01562;
	Fri, 11 Dec 2026 21:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023123;
	bh=/CzqaiohWy++h1BDCXS/6quWVnq1D7wNLPaE2b3vGqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=luverg2gS0wiifmxMWRyRuRy372Pg0IcmoqGgGv//Cv83coZ7F1aZBuHQVlUaRhvq
	 VFN3xoQwga3UmEqUqBdgaV3jyWK2erLfBO6uwMrkDGErPyf97VguY5f9b+GynovvyC
	 LX0R7/jrGMEistLT1qMubFs/xo60Hg/UPy4VfziA+kynZdIwYno3wSVCQ8OzbHqURx
	 DXIbElxnoapmQpqHEIbWFj3j1o8OUqpCWDpVOSZjn7PgeEMbEBJWWbL6fKyx/Bb2BA
	 1abvoZchHWv/Vx4KMD4gus7sXrIbvU4PQNcVbM/xtZ1+wlgHaHs3IFHMqXqkwhry74
	 NnZItB8B8F1PA==
Message-ID: <sashiko-outbox-264594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: stm32/cryp - Use software for AES-CTR carry on
 Ux500
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Maxime Coquelin" <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
Cc: linux-crypto@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
In-Reply-To: <20261211-ux500-crypto-fixes-v1-1-d312198e5eef@kernel.org>
References: <20261211-ux500-crypto-fixes-v1-1-d312198e5eef@kernel.org>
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
Date: Fri, 11 Dec 2026 21:05:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: stm32-cryp omits CRYPTO_ALG_NEED_FALLBACK and hardcodes
  ctr-aes-lib
--

commit 37ab3acc6bdadac25623524d8430573a4b6033d9
Author: Linus Walleij <linusw@kernel.org>

crypto: stm32/cryp - Use software for AES-CTR carry on Ux500

This commit adds a synchronous software fallback for AES-CTR requests on
Ux500 whose low 32-bit counter word wraps, while keeping other requests on
the hardware path.

> diff --git a/drivers/crypto/stm32/stm32-cryp.c b/drivers/crypto/stm32/stm=
32-cryp.c
> index 3fc2db290b0f4..f316eb9e8d27b 100644
> --- a/drivers/crypto/stm32/stm32-cryp.c
> +++ b/drivers/crypto/stm32/stm32-cryp.c

[ ... ]

> @@ -1099,6 +1102,29 @@ static int stm32_cryp_init_tfm(struct crypto_skcip=
her *tfm)
>  	return 0;
>  }
> =20
> +static int stm32_cryp_ctr_init(struct crypto_skcipher *tfm)
> +{
> +	struct stm32_cryp_ctx *ctx =3D crypto_skcipher_ctx(tfm);
> +	struct stm32_cryp *cryp =3D stm32_cryp_find_dev(ctx);
> +
> +	if (!cryp)
> +		return -ENODEV;
> +
> +	stm32_cryp_init_tfm(tfm);
> +	if (!cryp->caps->broken_ctr_carry)
> +		return 0;
> +
> +	ctx->ctr_fallback =3D crypto_alloc_sync_skcipher("ctr-aes-lib", 0, 0);
> +	return PTR_ERR_OR_ZERO(ctx->ctr_fallback);
> +}

[Severity: Low]
Should stm32-ctr-aes set CRYPTO_ALG_NEED_FALLBACK in cra_flags when
broken_ctr_carry is true, and allocate "ctr(aes)" with mask
CRYPTO_ALG_NEED_FALLBACK instead of hardcoding "ctr-aes-lib"?

Without CRYPTO_ALG_NEED_FALLBACK, crypto_grab_spawn() does not propagate
the flag via CRYPTO_ALG_INHERITED_FLAGS to wrapping templates such as
gcm(aes) on Ux500, and callers that mask CRYPTO_ALG_NEED_FALLBACK can
still select stm32-ctr-aes.

Hardcoding "ctr-aes-lib" also couples the driver to crypto/aes.c internal
naming and bypasses higher-priority sync implementations such as
ctr-aes-neonbs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-ux500-cryp=
to-fixes-v1-1-d312198e5eef@kernel.org?part=3D1
