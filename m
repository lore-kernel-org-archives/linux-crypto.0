Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208275;
	b=EBQ9DMO9bqLtynudZuNqPAEIp/GvNbKulbVzrHy3z2D7hffzB8+oc1atvdFV1okjT9rz
	 ZkR9wivoViffeIwmMcbL8Gjf3CIu1I84Q95Z/DJBHZ7g3xxYUjSP6vt4s/O1EDUtziycR
	 mP7/FDmPXeAYJX1JktrWwvqQAR3si1dncwor3Wx1mbSDDaieaZti6gSU7wJXe5LDRbOfb
	 OSG+Ql2iaogFJbV7jk+kWvHdZ4XpNPNiJZjRn4lozIftJbXPMUGeU7o+jDNUjY0CHBKdz
	 qk+sZP/KToDeqHpkF7quSndZM0BefRmTXV4U4Wt0lNau1izX6YfZTw0katjPeZdNCHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=epbUO39ISXsp3AUrfpmzgwbBH5hMWBQr3C8qhPtGj7s=;
	b=L62aMFhbF0xozh3sy+b4j15Bi7G4lrIcHQwCTNffFGjQoC5X5x+5+WH8tIeDCei/u+Wi
	 ss/DbKclbcQUpwXaOH1ocSHjeAM/l8ffX/k89JRC36Xm7rd2hBDI1OGwOthZEk43z8G1l
	 nKRt/UpkpFc9Cl+zFb1ALwpJoOSa6lp5x5kBP8yTHAzNkQedgsumLUJZwW8bVAu/vD72P
	 EwVQF4Wi+dksTc7oXqAKGf07l0xHGRs8OvnTengbBtqt5fDBM0fLeO68lRiBGcp8Omvz6
	 XhRYzNHwJmZcA/Of0hGN6vwJIoCzGI7b3xyshbO5kNFQ+vlixLahZU6qebuTMKvEkBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brynB1of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8F6606A683;
	Wed,  2 Dec 2026 10:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brynB1of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E231F0089C;
	Wed,  2 Dec 2026 10:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208274;
	bh=epbUO39ISXsp3AUrfpmzgwbBH5hMWBQr3C8qhPtGj7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brynB1ofGunQy9i9Pz8mlM1txXHR3wORTm/cV9fFJ1QMlOCT3oTqzh20BkFaPlCuQ
	 c45PZz5uKR9iKFCe2Gklvl8YwrGoNuvM9rUx8X4lAeToOmDtnwa4cVrPBOT9f+3I+T
	 pZa9KU5CM+ovablCTg9Qep57N5C/TcMfzPMl2zvjs8TqSEFmZ2s89W7DEINoHghZ34
	 VlzAXng0CxLrbW1VvwhybFG/d6I7PL7lJtUSIIa80aPJBmJZAtazZLx9E3L4rm1flH
	 Dl2lnwp4UKrb3LTPU8hFl2RpVip7N0Yzyz7LVguNu6DbPeKKQ+MDIsZVz1sEsaxy6S
	 xnYS98DtsekHA==
Message-ID: <sashiko-outbox-245501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 15/35] crypto: amlogic - Add support for G12-series
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202100714.115460-16-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202100714.115460-16-jnieto.alaber@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:44:33 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: amlogic: 0-byte SHA DMA desc on partial update in
  meson_hasher_do_one_request()
- [High] crypto: amlogic: bogus 0-byte SHA descriptor in
  meson_hasher_do_one_request()
--

commit c03fa2cd0d17d44d4f4241d901faa508a64ec415
Author: Alexey Romanov <romanov.alexey2000@gmail.com>

crypto: amlogic - Add support for G12-series

This commit adds platform data and the "amlogic,g12a-crypto" device tree
compatible entry to support the crypto engine on Amlogic G12-series SoCs.

> diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/a=
mlogic/amlogic-gxl-core.c
> index f530e238812eb..0fb0da20e06b2 100644
> --- a/drivers/crypto/amlogic/amlogic-gxl-core.c
> +++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
> @@ -282,11 +282,23 @@ static const struct meson_pdata meson_gxl_pdata =3D=
 {
>  	.support_192bit_key =3D true,
>  };
> =20
> +static const struct meson_pdata meson_g12a_pdata =3D {
> +	.descs_reg =3D 0x0,
> +	.status_reg =3D 0x8,
> +	.setup_desc_cnt =3D 1,
> +	.hasher_supported =3D true,

[Severity: High]
Does enabling hasher_supported on G12A allow meson_hasher_do_one_request()
to program and kick a 0-byte SHA DMA descriptor from physical address 0x0
on non-block-aligned crypto_ahash_update() calls?

drivers/crypto/amlogic/amlogic-gxl-hasher.c:meson_hasher_do_one_request() {
    ...
		meson_setup_state_descs(&ctx);

		if (rctx->partial_size && rctx->partial_size < blocksize) {
			ret =3D meson_fill_partial_buffer(&ctx, len);
			if (ret)
				goto fail;
		} else if (len && len < blocksize) {
			memcpy(rctx->partial, sg_virt(ctx.src_sg) + ctx.src_offset, len);

			rctx->partial_size =3D len;
			ctx.nbytes -=3D len;
			ctx.src_offset +=3D len;
		}
    ...
		if (!ctx.todo && ctx.nbytes)
			continue;

		if (!ctx.todo && !rctx->final_req && !ctx.tloffset)
			continue;

		if (meson_setup_data_descs(&ctx)) {
			ret =3D meson_kick_hardware(&ctx);
    ...
}

When an update buffers trailing bytes (< blocksize) into rctx->partial
after ctx.tloffset is already non-zero (either because an earlier iteration
in the same update queued a full block without setting DESC_LAST while
0 < ctx.nbytes < blocksize, or because meson_setup_state_descs() queued a
state descriptor on a subsequent update when rctx->begin_req is false),
ctx.nbytes and ctx.todo are both 0 while ctx.tloffset > 0.  Both continue
checks fail and execution falls through to meson_setup_data_descs() and
meson_kick_hardware() with ctx.todo =3D=3D 0 and ctx.src_addr =3D=3D 0.

In addition, on final() requests (rctx->final_req && !rctx->digest_req),
ctx.nbytes is forced to 0, but meson_hasher_req_map() and
meson_hasher_req_unmap() only check !req->nbytes instead of skipping DMA
mapping for final-only requests, while meson_hasher_do_one_request() reads
sg_dma_len(ctx.src_sg) whenever ctx.src_sg is non-NULL.  The later commit
"crypto: amlogic: hasher: add one-shot digest path" only adds a continue
guard for rctx->final_req =3D=3D true and leaves neither issue resolved.

> +	.support_192bit_key =3D false,
> +};

[Severity: High]
Can non-final crypto_ahash_update() requests corrupt the in-progress
hardware SHA digest state by submitting a bogus 0-length descriptor with
t_src =3D 0 and DESC_LAST in meson_hasher_do_one_request()?

When an update of length N * blocksize + rem (0 < rem < blocksize) queues
N * blocksize bytes in iteration 1 and buffers rem bytes into rctx->partial
in iteration 2, or when a subsequent update with rctx->begin_req =3D=3D fal=
se
calls meson_setup_state_descs(&ctx) before buffering len < blocksize bytes
into rctx->partial, ctx.tloffset is 1 while ctx.todo =3D=3D 0, ctx.nbytes =
=3D=3D 0
and rctx->final_req =3D=3D false.  The loop then bypasses the
!ctx.todo && !rctx->final_req && !ctx.tloffset check and calls
meson_setup_data_descs(&ctx) and meson_kick_hardware(&ctx) with
ctx.src_addr =3D=3D 0 and ctx.todo =3D=3D 0, performing an invalid DMA read=
 from
physical address 0x0 and breaking incremental SHA-1, SHA-224 and SHA-256
hashing (even after commit "crypto: amlogic: hasher: add one-shot digest
path", which only guards rctx->final_req).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202100714.1154=
60-1-jnieto.alaber@gmail.com?part=3D15
