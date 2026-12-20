Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794403;
	b=UUBolXjP0Ny9PFuXYCnLT1hfxk6Kx5ZYk78QtYpyA+PThxchJMb1QV8cu66Pj0mXOy4L
	 TEtoYZM2aSHSluX07NZk7E8rRAK2m+bLQ3eOSNvxllrbZKDehX6ai1963njXAcShqGWKI
	 WcwagiTQyrZyoHfByRYBuaJYUK4V/d7Me7Ck5r2TBR5CHDLmqPgNtkyWyWIDOtKhJUA1L
	 t9ULqjXb0aQ7IJlDrbipjEapqDsCWq5BsSj9bXmL8YYqEYzCO7cj2rW9NWXnB6/h3JnIT
	 Rbuz+Su5NBnzUIYG8ItJAZl7WfJ8pyclw/mQwp239YhRkx8lXio2FTE1aWDSY/iffxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=18a8IhuwmMVvR/YevMfsnfJuqPtaB2pW+JH+XRO8vAc=;
	b=zrP2i6C4dRpczfzlv1qv7zmslbaix5meGsbclLNDElhGKISnbrK4RZZTNbvJobm9if5H
	 xZy2R/FWNGpRb94DbRYDjfk2QVr+5W0j4B7OhgUeL3cryr0gT15JY49IyCElEuBk4IlNk
	 6naFKZf2nbY3yL5JfaOg/XVtpWnrv+wSGdVpx4fA1HIn8qZpGVtwz5HvAsKeCiDiN1pcl
	 Btj8N2ScHvbd1tdQe4xu5bIONl8p+rH7wkazYlm1rh9BwaRjkorGIBxgu+bDAcJAGPi9L
	 LiC5f14Srr55+SH+EnKO+9BY0GzDAA31fRy66FwJpB6284+QdiTrbmqI0f4Deg7qz9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/BUP6Lj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC91606A31A;
	Sun, 20 Dec 2026 19:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/BUP6Lj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DEDA1F000D9;
	Sun, 20 Dec 2026 19:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794402;
	bh=18a8IhuwmMVvR/YevMfsnfJuqPtaB2pW+JH+XRO8vAc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W/BUP6LjnTo64WXsN09ogHKbRTy8UbIpVroZrQ9jOYvAmEKbLPCEl9vX00VpWhxLa
	 6MmfViqafauvAPtgOkbC3pAWVAx9B+yuRFwQtj/VTg6dFf9JapKKcyWEMPWKj04g4U
	 iXp2jyTjNMekLkJPPdm5pFh40JxB0rEgnQr2kA/MPNdx3UPpCCoVOntfP5UI8+qZ3X
	 VJb/t1gruPS4OvXx1JGlEXSEIrDT7U9W9oaHqZUQSWVrwyrLlPiqdEaD5V0h5y9anL
	 RghJ/gLXM4hbFg/MJsND3o6U3wFEmy0f4FjLjQxMq2oqtQ89/TCvl2xZBklb2Go1Ks
	 oWsPhCPNJH3ZA==
Message-ID: <sashiko-outbox-280640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/7] crypto: mxs-dcp - Keep the state of a hash in
 the request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, "Marek Vasut" <marex@denx.de>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220190011.313877-7-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-7-tomaspaukrt@email.cz>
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
Date: Sun, 20 Dec 2026 19:20:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: mxs-dcp: missing memzero_explicit() in
  mxs_dcp_sha_load()/save()
--

commit fd5508d0431412a5dc1c8e2d6d140c2e6c86d600
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Keep the state of a hash in the request

This commit enables DCP hardware context switching so hash state is
stored per request instead of in shared hardware and transform state,
and moves SHA request handling off the kthread onto the slot-based
channel queue.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index a3bdafd6f3bbf..337e62aa4d7cf 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -791,294 +763,269 @@ static int mxs_dcp_paes_init_tfm(struct crypto_sk=
cipher *tfm)

[ ... ]

> +/*
> + * The context is in uncached memory, so it is copied at once to and fro=
m a
> + * temporary buffer.
> + */
> +static void mxs_dcp_sha_load(struct dcp *sdcp, struct dcp_slot *slot)
>  {
> -	struct dcp *sdcp =3D global_sdcp;
> -
> -	struct ahash_request *req =3D ahash_request_cast(arq);
> -	struct crypto_ahash *tfm =3D crypto_ahash_reqtfm(req);
> -	struct dcp_async_ctx *actx =3D crypto_ahash_ctx(tfm);
> +	struct ahash_request *req =3D ahash_request_cast(slot->req);
>  	struct dcp_sha_req_ctx *rctx =3D ahash_request_ctx(req);
> -	struct hash_alg_common *halg =3D crypto_hash_alg_common(tfm);
> -
> -	uint8_t *in_buf =3D sdcp->coh->sha_in_buf;
> -	uint8_t digest[SHA256_DIGEST_SIZE];
> -
> -	struct scatterlist *src;
> +	struct dcp_context *ctx =3D dcp_chan_context(sdcp, DCP_CHAN_HASH_SHA);
> +	unsigned int i, n =3D dcp_sha_words(req);
> +	uint32_t hash[ARRAY_SIZE(ctx->hash) + 1];
> =20
> -	unsigned int i, len, clen, oft =3D 0;
> -	int ret;
> +	if (slot->init)
> +		return;
> =20
> -	int fin =3D rctx->fini;
> -	if (fin)
> -		rctx->fini =3D 0;
> +	for (i =3D 0; i < ARRAY_SIZE(ctx->hash); i++)
> +		hash[i] =3D i < n ? rctx->state[n - 1 - i] : 0;
> +	hash[i] =3D rctx->count;
> +	memcpy(&ctx->hash_state, hash, sizeof(ctx->hash_state));
> +}
> =20
> -	src =3D req->src;
> -	len =3D req->nbytes;
> +static void mxs_dcp_sha_save(struct dcp *sdcp, struct dcp_slot *slot)
> +{
> +	struct ahash_request *req =3D ahash_request_cast(slot->req);
> +	struct dcp_sha_req_ctx *rctx =3D ahash_request_ctx(req);
> +	struct dcp_context *ctx =3D dcp_chan_context(sdcp, DCP_CHAN_HASH_SHA);
> +	unsigned int i, n =3D dcp_sha_words(req);
> +	uint32_t hash[ARRAY_SIZE(ctx->hash)];
> =20
> -	while (len) {
> -		if (actx->fill + len > DCP_BUF_SZ)
> -			clen =3D DCP_BUF_SZ - actx->fill;
> -		else
> -			clen =3D len;
> -
> -		scatterwalk_map_and_copy(in_buf + actx->fill, src, oft, clen,
> -					 0);
> -
> -		len -=3D clen;
> -		oft +=3D clen;
> -		actx->fill +=3D clen;
> -
> -		/*
> -		 * If we filled the buffer and still have some
> -		 * more data, submit the buffer.
> -		 */
> -		if (len && actx->fill =3D=3D DCP_BUF_SZ) {
> -			ret =3D mxs_dcp_run_sha(req);
> -			if (ret)
> -				return ret;
> -			actx->fill =3D 0;
> -			rctx->init =3D 0;
> -		}
> -	}
> +	if (slot->last && rctx->fini)
> +		return;
> =20
> -	if (fin) {
> -		rctx->fini =3D 1;
> +	memcpy(hash, ctx->hash, sizeof(hash));
> +	for (i =3D 0; i < n; i++)
> +		rctx->state[i] =3D hash[n - 1 - i];
> +	rctx->count +=3D slot->len;
> +}

[Severity: Low]
Should mxs_dcp_sha_load() and mxs_dcp_sha_save() clear hash[] with
memzero_explicit() before returning?

Both functions copy intermediate SHA state (which carries keyed state
under the hmac template) through the stack buffer hash[] and leave it
unzeroed on the kernel stack, whereas dcp_sha_fallback() clears its
stack state buffer with memzero_explicit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220190011.3138=
77-1-tomaspaukrt@email.cz?part=3D6
