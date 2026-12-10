Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866600;
	b=CFxYlATmotm2LcvsMx+PNoWM3tkNNZYfrJ9MbWylMVV33H3hPcgINO95E2C8odUV0lUa
	 qOKPEjJqvs71LdtszGESAgQdnoEyZFf540BsOBf23BWo2LmVP3im6XlCCNi1kRGK9l1YU
	 2C26sRGoSV2gdzARS045ZvATDB9sTGPQoM0+1ML0Y99/EUuiIPyHbVzsbTNDZTY1rVdHw
	 ex0G7BxgMOGAKrmp2myipSBQa+zhoeRyYGEzyOX4/vG1/lUWv3wj08+zqdjof6FaAKJ3L
	 J+MmrWOGmz54ZfUblNw05EsaKqyUaWGyOKvSiZVO0nEl3y2tBsYGgYVZ2uKuBBm445g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866600;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BWFton9JqlshcU8M9hMUbOwAG17wGeofrg34IAFEtOg=;
	b=xqKqTfMvpde47DKZXcTS7V1eB+9EYPSQxGzMbWM568FP/Q9IQFEy3fCv2SNszlON4Y1T
	 vUIpzTFN7Kw1bjcGeARRJdKF/G+fSxUTKChNjBNuAqmvf/UvmL1+4yniI00gVdecZslQl
	 2curKDSZqwPYD15kvRx1hQbDtDwz3xAqa4rVZf3oNV5VroeBnB248t3tMb2jUm802QyAZ
	 EStNp2J8DrawCxhre8nNlct4uMkkOg1aEb1f9a3p0mtvVv6IkS6fdk2vWKkDU16A+mPeo
	 9AscKgocaFVdS//Th4W7DN2801o4U55JUIrrMCGYFNArqciQIkScNtSohdTdB/5hwLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkaDldDI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B513606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 01:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkaDldDI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E39C1F0092B;
	Thu, 10 Dec 2026 01:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796866599;
	bh=BWFton9JqlshcU8M9hMUbOwAG17wGeofrg34IAFEtOg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fkaDldDI0pnP88zhcVpUt+g6R24LPi75KAGDIzx0jP7ZlMeZMFkM2pmKNKtCfGi3p
	 GhE/MOtCxFCSU4vocptFdMK9iu9dOQhaREdmdifj81PjG8tjvRl8rhdEREL46d2y9P
	 BtjYiKQS0zQ984OgrcxRMdLG0ZtS4SY7tN4cTK/7ii1mReT5ah4NU7x28tp6AuC4y2
	 FR4t8ee7lvbCyoFO96VgOBNdYVxIQc2lRtJBpIrSTETSxpFzqcCaXLlKj61poK/v9E
	 ocpyiCrnseAOCusVB0ZMYb9bbAOJvs5e85G7xiqnhcM6mn9O8kOi22lIs8Jmq2Wv05
	 ZyuUYVwhJFNVQ==
Message-ID: <sashiko-outbox-259964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: geniv - copy the IV to dst for out-of-place
 decryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sanghyun Park" <z2ad0nam@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261210011930.3397-1-z2ad0nam@gmail.com>
References: <20261210011930.3397-1-z2ad0nam@gmail.com>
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
Date: Thu, 10 Dec 2026 01:36:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] crypto: echainiv: OOB write / NULL deref in
  echainiv_decrypt()
- [Low] crypto: geniv: Fixes tag cites algif_aead commit instead of
  geniv commits
--

commit 17a4d2ae9d387ef7bb3724614d8cd89b73933d4f
Author: Sanghyun Park <z2ad0nam@gmail.com>

> crypto: geniv - copy the IV to dst for out-of-place decryption
>
> seqiv_aead_decrypt() and echainiv_decrypt() pass the IV to the child
> AEAD as part of the associated data, so the child never writes
> dst[assoclen, assoclen + ivsize). For an out-of-place request nothing
> else writes these bytes either, although they are part of the output.
>
> Since commit a664bf3d603d ("crypto: algif_aead - Revert to operating
> out-of-place") algif_aead decrypts out of place and copies only the
> associated data to dst, and recvmsg() returns the unwritten IV slot to
> user space. When the result is received with splice(), dst is a page
> allocated by copy_splice_read() without __GFP_ZERO, so each request
> returns ivsize bytes of the page's previous contents. With
> init_on_alloc=3D1 these bytes are zero.
>
> Copy the IV to dst for out-of-place requests.
>
> Before v7.3 any user can bind these templates through AF_ALG. Since
> then they can only be bound with crypto.af_alg_restrict=3D0.
>
> The problem was found, and this change and its tests were prepared,
> with the help of an AI coding assistant (Claude).
>
> Fixes: a664bf3d603d ("crypto: algif_aead - Revert to operating out-of-pla=
ce")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

[Severity: Low]
Should the Fixes: tag cite the commits that removed the out-of-place IV
copies in crypto/echainiv.c and crypto/seqiv.c, rather than a664bf3d603d
("crypto: algif_aead - Revert to operating out-of-place") which only
exposed this through algif_aead?

  Fixes: 5499b1a7311f ("crypto: echainiv - Fix encryption convention")
  Fixes: 5964f26c9f60 ("crypto: seqiv - Replace seqniv with seqiv")

> diff --git a/crypto/echainiv.c b/crypto/echainiv.c
> index e0a2d32099382..a7b8da71e3422 100644
> --- a/crypto/echainiv.c
> +++ b/crypto/echainiv.c
> @@ -93,6 +93,13 @@ static int echainiv_decrypt(struct aead_request *req)
>  	aead_request_set_ad(subreq, req->assoclen + ivsize);
> =20
>  	scatterwalk_map_and_copy(req->iv, req->src, req->assoclen, ivsize, 0);
> +	/*
> +	 * The child treats the IV as associated data and does not write it
> +	 * to dst, but it is part of our output.
> +	 */
> +	if (req->src !=3D req->dst)
> +		scatterwalk_map_and_copy(req->iv, req->dst, req->assoclen,
> +					 ivsize, 1);
> =20
>  	return crypto_aead_decrypt(subreq);
>  }

[Severity: Critical]
Can this scatterwalk_map_and_copy() overrun req->dst when req->cryptlen is
less than ivsize + authsize?

For AEAD decryption, req->dst only needs to hold req->assoclen +
req->cryptlen - authsize bytes.  echainiv_decrypt() only checks
req->cryptlen < ivsize before writing ivsize bytes to req->dst, unlike
seqiv_aead_decrypt() which checks ivsize + crypto_aead_authsize(geniv).

Through AF_ALG recvmsg(), _aead_recvmsg() sizes req->dst to
assoclen + cryptlen - authsize.  When cryptlen is between max(ivsize,
authsize) and ivsize + authsize - 1, scatterwalk_map_and_copy() runs past
req->dst before crypto_aead_decrypt(subreq) can reject the request.

If outlen is non-zero, scatterwalk_clamp() hits SG_END and causes a NULL
pointer dereference; if outlen is zero, first_rsgl.sgl.sgl has no SG_END
and the walk writes into adjacent heap memory.  On pre-v7.3 stable
kernels, unprivileged users can trigger this via AF_ALG.

Checking req->cryptlen < ivsize + crypto_aead_authsize(geniv) in
echainiv_decrypt(), matching seqiv_aead_decrypt(), would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210011930.3397=
-1-z2ad0nam@gmail.com?part=3D1
