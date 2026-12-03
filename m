Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332873;
	b=L0qlCHNAOa+/j4WzJPyGBGkDA0S+2A0RSLbb64IdynGasN4Uos5iFhwNWClrLpDbF/Bq
	 BSWwwvd3pH9SenUMqF9m8KndeeDzqOxZ/QgOOlxVFlV0JGx+ibR4EVCGgAW2lF4yl9uQR
	 r6bpZKJFi97qnnfJFllIthOwDDfXXc8+wmYxMcP76l9j1e9/UIpKxttMKbcUPs7nYXq8A
	 LC8FZHE63JMT3XYVip7CPGX24EyYohREOZN5jCbKUB0YaB/PtZq/pIANJgORzp76T1X+6
	 yb00j8A611B2FKvZdV78FoMhkHs/iNhay1SSW4MiRMNUFw3vooZkGsVSdO9+vPCO7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ck6kGQDq/Byh6MNBZ/D7Dzwv3kpByvFlFpTmdwWqDD4=;
	b=b5bN7qJlFXqHV8nby6mCXAb9GxsFTZmd5KARTp2ZOHcW0+QLklAEO2b3zauMvk6mohU1
	 MYNnWDGt5KZ2yUq4o69EudZypc933mLYkkFLv7NwWCmNYhJ2OyaAglOGO74imgJ6XO1zM
	 JrLVfslrR54bnuD+XLyQXJl9XT/5zNHsEGj424zG81bs+NPgoheui142LQYkTejlS57wz
	 73jymKY4V/QMsMSby04pC0YBCadUiiL4okHbflZ+cV0Juw4NaX1d0Up9iXfkvmWYp4Gj7
	 tSrtNLZNW0V6vgY60+PwL5qzzkONyDd2YQPTesHES/CflgPlGQPnw31b6+m3uje72BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZHRLchy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F42606A32D
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 21:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZHRLchy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB431F000CE;
	Thu,  3 Dec 2026 21:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332873;
	bh=Ck6kGQDq/Byh6MNBZ/D7Dzwv3kpByvFlFpTmdwWqDD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nZHRLchyPbGRqY1C+OxOMlHgYk/qEOYBtz3baUG8oFDzGIYVVs+fxpcZRlY9FEYq4
	 tO+wIVwv+7IGBxYyUrMiVrq/qfbXm5i9xpF6q5NNQc1VzvK+D5CKJEjr5jpiiuw6O5
	 C/esTUnG9KtQuDsXnI4eEq7Dy88Z8eZbaWYMjyFSI3bzQe8H33DHWPmRl28wvxADVJ
	 ISy4BH2EW8h/nH7A5Nr8Mb8kPEdgmc5eDDFAW52qbExIH3UBYknqpFutHSjKrf/Rmf
	 6yVukhO48gUHcuOTvyDuV23PZsPXLDgGQCizVN0MIHrW0LC+cJdFQc7Cm0mofUsB6g
	 YDeEvDjm+/ZRQ==
Message-ID: <sashiko-outbox-248682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: cmac,xcbc,ccm - accept CRYPTO_ALG_REQ_VIRT in
 template type check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bruno Meneguele" <bmeneg@redhat.com>, linux-crypto@vger.kernel.org
Cc: herbert@gondor.apana.org.au, davem@davemloft.net, ebiggers@google.com
In-Reply-To: <20261203210119.42352-1-bmeneg@redhat.com>
References: <20261203210119.42352-1-bmeneg@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 21:21:13 +0000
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
- [Low] crypto: hmac_create_shash() omitted from CRYPTO_ALG_REQ_VIRT
  type check
--

commit dd045144cfb684760383283e25dcfff6615c568c
Author: Bruno Meneguele <bmeneg@redhat.com>

crypto: cmac,xcbc,ccm - accept CRYPTO_ALG_REQ_VIRT in template type check

This commit updates cbcmac_create(), cmac_create(), and xcbc_create() to
pass CRYPTO_ALG_TYPE_SHASH | CRYPTO_ALG_REQ_VIRT to
crypto_check_attr_type(), so that fallback lookups from
crypto_ahash_init_tfm() with CRYPTO_ALG_REQ_VIRT set are accepted.

[ ... ]

> diff --git a/crypto/cmac.c b/crypto/cmac.c
> index 83e58937f0136..74786612a6f16 100644
> --- a/crypto/cmac.c
> +++ b/crypto/cmac.c
> @@ -165,7 +165,8 @@ static int cmac_create(struct crypto_template *tmpl, =
struct rtattr **tb)
>  	u32 mask;
>  	int err;
> =20
> -	err =3D crypto_check_attr_type(tb, CRYPTO_ALG_TYPE_SHASH, &mask);
> +	err =3D crypto_check_attr_type(tb, CRYPTO_ALG_TYPE_SHASH |
> +				     CRYPTO_ALG_REQ_VIRT, &mask);
>  	if (err)
>  		return err;

[Severity: Low]
Should hmac_create_shash() in crypto/hmac.c also include
CRYPTO_ALG_REQ_VIRT?

shash_prepare_alg() sets CRYPTO_ALG_REQ_VIRT on every registered shash
instance, and hmac_create_shash() is the only remaining shash template
still calling crypto_check_attr_type(tb, CRYPTO_ALG_TYPE_SHASH, &mask).

Via crypto_add_alg(), a NETLINK_CRYPTO CRYPTO_MSG_NEWALG request for
hmac-shash(...) with CRYPTO_ALG_REQ_VIRT set in type and mask fails with
-ENOENT, while a request requiring it clear still registers the shash
instance and fails re-lookup with -EAGAIN.

Updating hmac_create_shash() as well, or handling CRYPTO_ALG_REQ_VIRT
centrally for CRYPTO_ALG_TYPE_SHASH in crypto_check_attr_type(), would
keep all four shash templates consistent and avoid repeating the flag in
future shash templates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203210119.4235=
2-1-bmeneg@redhat.com?part=3D1
