Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850086;
	b=pTvLPI49KTkCEYePA1+AJtbHrkXvdtdVJJxFhajEW+G2Hrdd1I1gLa5OlnCpKJkt7F1D
	 7rxTEHYrBPKyukJzTw2v9eTtE+2MUIe9H5XY+VSqxgZc+n5WhX81XLeoCXKq+YhH3cRIL
	 PZICIYtUzKm1RMc5rlWmDJbfC7hxLLUOEyhU86aI0Xkg6MmAZn9IxU8Bsz0uZ1rNnjv6P
	 eOT7I2Cv4B/gAEyIeZct7DgoNBUaVAjBpm84obboqTlZzanwVp/rKwkJZqcPYcnh9sW0E
	 mKKVf82j3UXxjRjDX7yN6uzd/wXuulQMvimeSFRmtDfzJFL3brjN3MsxM+r2aI9JxdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bj2F3mttr44h58fze4iJTQnlfelrYhNsWB5TIniZxJ0=;
	b=nzvb3jDRU/hJiWtUvBwm0tMoSYm4luPqBHnp3hxDtkslF+aDPaaKwFw7y5fJ43J33msi
	 AP93sRiRpoU+fheEjnUqpqurlK8Z5nUX4ABq0feKhrpI3EbMVq5SNbxdiRCzWK5j1siMg
	 unBSuP53x+r9MtUUdNbQiFlLOeptmgtqohsuAJxntFgO2Y2qnaIyrz1McbFW13BqCITHP
	 QgqGvN6ojxf+9Qfu/ShbBlpHSHy9YIca8v5NKQfGlEb71BTL6td1uaIlpUx/Fh7H8Fpye
	 Q/fg1I0UwuVyumuPAOyn3yy/ko+crCXPiY92aAINb/3VJe5If0kEei1Ivmp+aCo/v4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fiVS/Pnq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDC3606A323;
	Wed,  9 Dec 2026 21:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiVS/Pnq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B14391F0092B;
	Wed,  9 Dec 2026 21:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850086;
	bh=bj2F3mttr44h58fze4iJTQnlfelrYhNsWB5TIniZxJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fiVS/PnqxaGxxibp8is1kPlMEv5Rr1CSzpardnp/pYjtyhufwmYPxs6l2B1eQLR7G
	 d816bVlPKuMHJyRl/ixGz+Jrbds4q6fwHJxlJV7KXQo0m1XHio+P38MxdY00Xybf/y
	 K85lUhJQYmh6j5she5axvsfr28bpEETSVqPNybBHNEGiYfwMdzmXIxugNTS3U0q1h7
	 B51Z6muZcBxitRAmV5cHZK9NzEVIjbFsW7t21xOnkuP1YnUzBDlXxI2uPGr11PbHRo
	 vRw/HRIoNS+/qjVZ3U8dzoeShZRpnv0g7L87g3znni4r/Phl4+03jiwd68Y2r4qVH9
	 NYMKpSW6bOAZA==
Message-ID: <sashiko-outbox-259680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/8] crypto: qce: Bound skcipher input DMA to
 cryptlen
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-8-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-8-0031e63a95bc@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 21:01:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: qce: uninitialized src_tbl.orig_nents passed to
  sg_free_table()
--

commit aa196e57a40a460c5b5e98cddb1fae3062e4fe4c
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Bound skcipher input DMA to cryptlen

This commit bounds skcipher input DMA to cryptlen by building a separate
source SG table for out-of-place requests and a mapped prefix view for
in-place requests.  It also validates the mapped input length and terminates
DMA before unmapping on submission failure.

Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/

> diff --git a/drivers/crypto/qce/skcipher.c b/drivers/crypto/qce/skcipher.c
> index aecfa2021b384..d60fb941cc69d 100644
> --- a/drivers/crypto/qce/skcipher.c
> +++ b/drivers/crypto/qce/skcipher.c

[ ... ]

> @@ -52,6 +85,8 @@ static void qce_skcipher_done(void *data)
>  	dma_unmap_sg(qce->dma_dev, rctx->dst_sg, rctx->dst_nents, dir_dst);
> =20
>  	sg_free_table(&rctx->dst_tbl);
> +	sg_free_table(&rctx->src_tbl);
> +	kfree(rctx->src_view);
> =20
>  	error =3D qce_check_status(qce, &status);
>  	if (error < 0)
> @@ -75,6 +110,8 @@ qce_skcipher_async_req_handle(struct crypto_async_requ=
est *async_req)
>  	gfp_t gfp;
>  	int dst_nents, src_nents, ret;
> =20
> +	rctx->src_tbl.sgl =3D NULL;
> +	rctx->src_view =3D NULL;
>  	rctx->iv =3D req->iv;
>  	rctx->ivsize =3D crypto_skcipher_ivsize(skcipher);
>  	rctx->cryptlen =3D req->cryptlen;

[Severity: Low]
Does clearing only rctx->src_tbl.sgl leave rctx->src_tbl.orig_nents
uninitialized when sg_free_table(&rctx->src_tbl) runs?

skcipher_request_alloc() allocates the request context with kmalloc(), and
for in-place requests (req->src =3D=3D req->dst) sg_alloc_table() is never
called on rctx->src_tbl.  Both qce_skcipher_done() and the error_free_src
path still call sg_free_table(&rctx->src_tbl) unconditionally.

sg_free_table() reads table->orig_nents and passes it by value to
__sg_free_table() before __sg_free_table() returns early on !table->sgl.
While the NULL check prevents bogus frees, passing an uninitialized value
triggers KMSAN uninit-value reports.

Zeroing the entire rctx->src_tbl struct (or guarding sg_free_table() with
if (rctx->src_tbl.sgl)) would avoid the uninitialized read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-codex-qce-=
dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com?part=3D8
