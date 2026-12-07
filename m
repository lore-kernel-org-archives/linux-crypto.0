Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634322;
	b=Fe15ctl4KtawSZ/XzweQ3ClzpqcqGXznmiSzmsZtpNxdk/ZcqcLZOr2OWqxgAjlMD0Qk
	 HTCEofOBUZzADs/d5NGO8PbuulCRsdOSq03klAorzaX3goG7Pecdb8npaDh1R3ZAL9cPH
	 dG+Lw6NQBTVa3eEi62W4OUnbXOdtuKbZjtJOe9NxBbdLvEyywrvYoHn4g/J6EqvcH4Oq/
	 kbdfF0nTpKnZudaB2ZVhOgA91u+JgmbDFYAhN4rw69/VOCWRVwQ8GBR+/6nCv0qtFF5iY
	 gG2UavRVEXcXSGh/oOfrDNuCZUgW3CQHAFFScZUsDgrj7JxIabwGyVPF1HCsjZRTvtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XEYNq1Yml2nj5+UYeYc3mZXOI+x9QVCGpvhcWR5Y3z4=;
	b=HK0RrGN9EKvylDbyCESyiEmKuDntc705OBaTiTMgyDXWwUR+t1NSVMQC4ynh0Mp8egIy
	 7mywPWkBD5AJDCRHXWSwJHRokFd9FktYY4ht5mPWl/HSZaXlN3DfNqDEzeuLqwi/OopkL
	 7MxZZ+OnsoXq850flXaAin6Bxtsnz8ItzBCckqTDY5zxI2GT/FW5RBpMGvktXc1EJfINU
	 DW7n2G4aJtHTDbRqNXXE5A3Yr300ssAkpaDtjUUUF55ucIiHBuqYxx2k1yXttMBr1NI2L
	 Bql/Hh3d8k0oHz9AJiGl6KJ6D4lweBBBxbvwyjxDhL+5TJpZB4YDHeB9NKDaRrhaJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhyBR9mE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E403E606A31D;
	Mon,  7 Dec 2026 09:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhyBR9mE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0791F00A11;
	Mon,  7 Dec 2026 09:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634321;
	bh=XEYNq1Yml2nj5+UYeYc3mZXOI+x9QVCGpvhcWR5Y3z4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HhyBR9mE7Ltccj/oLLA1LkpnuXIdb8ajz9vnqLcA9AOnw1pqJMhIJouh3WcFXkcZT
	 vo2iOrI429IL/MGZjZkbBknlmLGriR5mBdf8OW05bU7NMAonp069iWwlqN/HLIVknE
	 35cFJ7RXwSgEG2HySyJjCIKZKG2OvN9b9Mgr8DjpgLoIgQCoVEfDeSyjmGe7P+IZqT
	 vbbHa4zRFj/WOQcAE4HDXMwdRLf7Kjxm1EMGTPVWGyjhOv3HNSAb8xrxEiVRXlIohk
	 9VVHVscvzx/jU6sCYermSeZ+ra5K7w3tto1eIBhHRgOmkXYcQwAXmpq+HPx2g+T2z9
	 Z4F6WffvIvbTg==
Message-ID: <sashiko-outbox-253651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/3] crypto: ecc - add the SM2 P-256 curve and
 export vli_mod_add()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gu Bowen" <gubowen5@huawei.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>, "David Howells" <dhowells@redhat.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Ignat Korchagin" <ignat@linux.win>, linux-crypto@vger.kernel.org, keyrings@vger.kernel.org
Cc: "Stefan Berger" <stefanb@linux.ibm.com>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Tianjia Zhang" <tianjia.zhang@linux.alibaba.com>, "Lu
 Jialin" <lujialin4@huawei.com>
In-Reply-To: <20261207085825.2864756-2-gubowen5@huawei.com>
References: <20261207085825.2864756-1-gubowen5@huawei.com>
 <20261207085825.2864756-2-gubowen5@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:05:20 +0000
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
- [Low] crypto: unreduced ecc_rand_z() overflows vli_mmod_barrett() on
  SM2 P-256
--

commit 096378920c3d321c9625f6c47794708bc6e2aa17
Author: Gu Bowen <gubowen5@huawei.com>

crypto: ecc - add the SM2 P-256 curve and export vli_mod_add()

This commit registers the SM2 P-256 curve with the kernel ECC library using
a Barrett reduction constant, gates it off in FIPS mode, and exports
vli_mod_add().

> diff --git a/crypto/ecc.c b/crypto/ecc.c
> index 370c60595fa99..7aa7ea698aa49 100644
> --- a/crypto/ecc.c
> +++ b/crypto/ecc.c
> @@ -53,7 +53,9 @@ EXPORT_SYMBOL(ecc_get_curve25519);
>  const struct ecc_curve *ecc_get_curve(unsigned int curve_id)
>  {
>  	switch (curve_id) {
> -	/* In FIPS mode only allow P256 and higher */
> +	/* In FIPS mode only allow FIPS-approved curves (P-256 and
> +	 * higher); SM2 is gated off as a non-FIPS-approved algorithm.
> +	 */
>  	case ECC_CURVE_NIST_P192:
>  		return fips_enabled ? NULL : &nist_p192;
>  	case ECC_CURVE_NIST_P256:
> @@ -62,6 +64,8 @@ const struct ecc_curve *ecc_get_curve(unsigned int curv=
e_id)
>  		return &nist_p384;
>  	case ECC_CURVE_NIST_P521:
>  		return &nist_p521;
> +	case ECC_CURVE_SM2_P256:
> +		return fips_enabled ? NULL : &sm2_p256;
>  	default:
>  		return NULL;
>  	}

[Severity: Low]
Can registering sm2_p256 in ecc_get_curve() trigger an overflow and hang in
vli_mmod_barrett() via ecc_rand_z()?

Unlike the NIST curves, sm2_p256 uses vli_mmod_barrett() with mu[4] =3D 1.
ecc_make_pub_key() calls ecc_rand_z(), which fills z with 256 unconstrained
random bits.  When z >=3D ceil(sqrt((p + 1) * 2^256)) (probability ~2^-33),
squaring z in apply_z() leaves product + ndigits >=3D p + 1:

crypto/ecc.c:vli_mmod_barrett() {
    ...
	vli_mult(q, product + ndigits, mu, ndigits);
	if (mu[ndigits])
		vli_add(q + ndigits, q + ndigits, product + ndigits, ndigits);
	vli_mult(r, mod, q + ndigits, ndigits);
	vli_sub(r, product, r, ndigits * 2);
	while (!vli_is_zero(r + ndigits, ndigits) ||
	       vli_cmp(r, mod, ndigits) !=3D -1) {
		u64 carry;

		carry =3D vli_sub(r, r, mod, ndigits);
		vli_usub(r + ndigits, r + ndigits, carry, ndigits);
	}
    ...
}

Because (p + 1) * mu > 2^512, vli_add() discards the carry out of 256 bits
and wraps q + ndigits modulo 2^256.  The remainder r is then at least
2^256 * p, trapping the subtraction loop for ~2^256 iterations and hanging
the CPU.

No in-tree caller invokes ecc_make_pub_key() with ECC_CURVE_SM2_P256 yet,
so this only affects future or external callers.  Reducing z modulo
curve->p in ecc_rand_z() or handling the carry from vli_add() in
vli_mmod_barrett() would prevent the overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085825.2864=
756-1-gubowen5@huawei.com?part=3D1
