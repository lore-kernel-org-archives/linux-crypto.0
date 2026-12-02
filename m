Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210673;
	b=RIqcJfAIyd5wUT5i8pV+hrF+fKzns8e/VNp9HGz3yefFfnNMrFKrQw4jXj1SfZzp6PBi
	 1Rh5Yjdsxxu3l/JENMK/w8MxV31WnhQdP172Zq+2MP2opexAAMmSCV7dmdrPQ6xMniWcN
	 I5ddvDT1Vvrt+hMs5U1//PVd5ZKNq22M4c3u6YX0QbqgFJni3ORdBa4HyOtKf/E7TaJEu
	 Mmf2ljAFQBlvzwpmxpactEofhsqzRAYe78rP5OgJ1dN8ld0Xkj8JjET0AGWJma7FWcg6y
	 cL35DyiEfOx0zYqT4hjho1szfZLw4t+w9/aPoK+e3nONMcy8yO87T1XBF1cWZA5wnPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BdlMIBONPRkonc3HXG/YrGRelsxvYE3cspNHFHdicL4=;
	b=yNXAoDcp244VDH3wuSLu0MtmoUq2yErHg9xG+p6ByW5Br7TiZ09a22vq9fghQz0ORXYk
	 5efFCv4h426gVsobwbb0Maf3WtE62QuY59s6ZqrqRiRNmGjN/rLiodbzB+TdL9QRAE93u
	 /ZYAPzSdQ7E5kdeSy4kTv1A7AIKggpsP5VR9DGJyP1vcNzJ7zBDWSTLG3z747mUZQsa6i
	 0ps2KKS6+YxNRojDnfDOsTRwEUhsoDVJhHS7YVyAgPuFNWs0sALlox5tZBZWqCxMBEK7+
	 y8aX2EF+h3mOgGbfv3qe6Q7BotpApBVyIeUipNuRUxdpg4CBNereZswrK8yOxdNgPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SN+E/xMa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5699606A32F;
	Wed,  2 Dec 2026 11:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SN+E/xMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4F0C1F00899;
	Wed,  2 Dec 2026 11:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210673;
	bh=BdlMIBONPRkonc3HXG/YrGRelsxvYE3cspNHFHdicL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SN+E/xMamAUI5x3PL+cB86hEh9hsFSYZS+MVO1KbXPX5t25vz4GczdaF8hu0Q9U0s
	 GTSZJH1HpAjqLH3VsdhmmFfqamyFBzz4WyeXK1YlBqEbtPW+OXagFYKJ5xde2qMAM0
	 YZjh0do9970oyLa+Sh6VvX2MwVyNc5hBhXpJ9ZGeV0NgJkBhz27d1IWY4zjjmGxyVT
	 3r4ifzo4s92Kb0bMmruy5zSToUG07/oXh6xnHH4+DV8AMxQV+xysLKLWhlWjEEppaC
	 6+5MFdQJkuqXwGWFwO/+D/s/5VNG9M4N9UHWHf8SlRrcZ3J7OQPf/xqt9DwJSkwohu
	 9uftX3mf9t7yA==
Message-ID: <sashiko-outbox-245591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 30/35] crypto: amlogic: fix hasher request
 completion and DMA context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
In-Reply-To: <20261202101036.116145-10-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-10-jnieto.alaber@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:24:32 +0000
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
- [High] crypto: amlogic: wrong src/nbytes checks in
  meson_hasher_req_map()
--

commit 06867dbbd9dd4f6ba89b65f5368bc69072bde740
Author: Jose Nieto <jnieto.alaber@gmail.com>

crypto: amlogic: fix hasher request completion and DMA context

This commit updates the hardware hasher to use ahash_request_ctx_dma(),
return 0 from meson_hasher_do_one_request() after finalizing the request,
unmap the partial buffer on error, and check req->src before DMA mapping.

> diff --git a/drivers/crypto/amlogic/amlogic-gxl-hasher.c b/drivers/crypto=
/amlogic/amlogic-gxl-hasher.c
> index 710dd413bd513..c8216de207846 100644
> --- a/drivers/crypto/amlogic/amlogic-gxl-hasher.c
> +++ b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
[ ... ]
> @@ -77,7 +77,7 @@ static int meson_hasher_req_map(struct ahash_request *r=
eq)
>  	struct meson_dev *mc =3D tctx->mc;
>  	int ret;
> =20
> -	if (!req->nbytes)
> +	if (!req->nbytes || !req->src)
>  		return 0;
> =20
>  	ret =3D dma_map_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE=
);
> @@ -95,7 +95,7 @@ static void meson_hasher_req_unmap(struct ahash_request=
 *req)
>  	struct meson_hasher_tfm_ctx *tctx =3D crypto_ahash_ctx_dma(tfm);
>  	struct meson_dev *mc =3D tctx->mc;
> =20
> -	if (!req->nbytes)
> +	if (!req->nbytes || !req->src)
>  		return;
> =20
>  	dma_unmap_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE);

[Severity: High]
Can returning 0 from meson_hasher_req_map() when req->src is NULL while
ctx.nbytes > 0 cause meson_hasher_do_one_request() to spin forever in the
crypto_engine worker?

When req->nbytes =3D=3D 0, !req->nbytes already returns 0, so checking
!req->src only changes behavior when req->nbytes > 0 and req->src is NULL.
In that case meson_hasher_do_one_request() enters its loop with
ctx.nbytes > 0 and ctx.src_sg =3D=3D NULL, where len is 0, ctx.todo stays 0,
ctx.nbytes is never decremented, and "if (!ctx.todo && ctx.nbytes)
continue;" loops infinitely:

drivers/crypto/amlogic/amlogic-gxl-hasher.c:meson_hasher_do_one_request() {
	...
	struct hasher_ctx ctx =3D {
		.tloffset =3D 0,
		.src_offset =3D 0,
		.nbytes =3D (rctx->final_req && !rctx->digest_req) ? 0 : req->nbytes,
		.src_sg =3D req->src,
		.areq =3D areq,
	};
	...
	for (;;) {
		unsigned int len =3D ctx.src_sg ?
			min(sg_dma_len(ctx.src_sg) - ctx.src_offset, ctx.nbytes) : 0;
		...
		if (!ctx.todo && ctx.nbytes)
			continue;
	...
}

Also, for a pure final request (rctx->final_req && !rctx->digest_req),
ctx.nbytes is forced to 0, but meson_hasher_req_map() and
meson_hasher_req_unmap() still check req->nbytes and ctx.src_sg is still
set to req->src.  When crypto_ahash_finup() runs via ahash_def_finup(),
ahash_def_finup_finish1() calls meson_sha_final() without clearing
req->nbytes or req->src, redundantly DMA-mapping and unmapping req->src;
when crypto_ahash_final() is called after crypto_ahash_update(),
req->nbytes is 0 while req->src still points to the already-unmapped (or
freed) scatterlist, which the loop then accesses via sg_dma_len() and
sg_next().

Should meson_hasher_do_one_request() ignore req->src whenever ctx.nbytes
is 0 (for example, by passing ctx.nbytes into meson_hasher_req_map() /
meson_hasher_req_unmap() and initializing ctx.src_sg to NULL when
ctx.nbytes =3D=3D 0), and reject requests where ctx.nbytes > 0 && !req->src
with -EINVAL?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202100714.1154=
60-1-jnieto.alaber@gmail.com?part=3D30
