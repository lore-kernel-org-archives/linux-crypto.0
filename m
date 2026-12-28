Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456596;
	b=gmkRHPa/QfCzAkYKQbY7tL+V6Vg4QJcEpWWL3gOAXC8bOmQtvV5W0loMPve8KgspZ34s
	 eQRf9OwhRYjqTPTTBr8Az5I13z5NPTd2QzRc1n7MLpM/wka3JLzMlZh8e2ez6ju0jkTpk
	 ZUOnUI2hPG6rUkHPMOO4fnsQMuIhRpZQL2ko+85LH4Xv4PqylINi6QXiB8tnbLGd5nQL8
	 baTEW8PQFOxiMLIgVhh9Eol1GKZtBhEG4tEk2AIdxWbI4meDnpafmBLIpXoUHM9wlq3+a
	 J2e55AW4zJJ3XiIL0oSWivdSp3csRoEuGNWYG93MZRJi5kax4/ypzzdYPeh3hUuBIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xn1QcIZnrSvrjrQiI0ydFXJICjgkIoCYoItffGUni6k=;
	b=02akYA9ksYh1RDR6VxmgNDv6rha3jwSaokdjiXBIwDMm+XJkec+iVr9cnbkc8I+5jvNQ
	 ozB8iZ0fL3diS9BRVRQ5By57CRQqhWOv/Hi3als5SpFwOE5a6hLmwGSSfeB+thQK5Ccj8
	 HuDZgRaJP3HZmlmd315E5d+m1hX1LpIa90NW2BhZbfqhYPZ++xOs9hXfo8OT0PdUtaXzM
	 U7p6JQTbW7ASRpaNomaTNSderRGXEVA8ckQXNt495ASLvc0oyb8B+HqA1SuvECrtA74tL
	 YCtr1ZT1rKIjgnixac/js4MmvZ6dRJCuSW5DkHDypepmBAvdorGwO9eV83XGyWVqegw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+t8JY15;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A257606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+t8JY15
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9043F1F000D9;
	Mon, 28 Dec 2026 11:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456596;
	bh=Xn1QcIZnrSvrjrQiI0ydFXJICjgkIoCYoItffGUni6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n+t8JY15R60uLrNJucK3Q6bNSTcR6XpTsBR8zW3ExNNuUsJGIEULUkJWzH2M9OaHm
	 5/r+HbJ3sPufvEiPSCkMO3WdLECF6se3HfgMr1nZHUWO/FiIIW+JYOmgqiVQ6xau9R
	 RNqN/8i6aqcU8YWr5hZ4kJyIPTiH7gpHxBFfEtfNBme5m/mPfnx3fFqfYDjdnefYdp
	 kO15vH8FotmsBJeTDbTsSw/qGf+QZXZjnC/8di4/AKSVNfRlbmzf9zRwlxfrYUJ5x8
	 /3o6A3SqbiV87yx5qUoFbbUNV9sPXyptKfvRK+4hjkUAy5wGCaY7uWFiFusyBXigVe
	 S2eTDKeA7q/Hw==
Message-ID: <sashiko-outbox-290290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 21/25] crypto: sa2ul - use a mempool for security
 contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-21-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-21-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:16:35 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] crypto: sa2ul: mempool_alloc(GFP_KERNEL) can hang or deadlock
  on tfm init
- [Medium] crypto: sa2ul: dma_pool replacement rests on incorrect DMA
  coherency premise
- [Medium] crypto: sa2ul: sa_free_ctx_info() unmaps DMA before zeroing
  key material
- [Low] crypto: sa2ul: sa_init_ctx_info() DMA-maps uninitialized
  kmalloc-256 buffer
- [Low] crypto: sa2ul: unused linux/dmapool.h include and stale dma pool
  references
- [Low] crypto: sa2ul: missing Fixes trailer for security context DMA
  bug fix
--

commit 4a4a8934f4fca49b5e0e78608214ac2212c97a80
Author: Manorit Chawdhry <m-chawdhry@ti.com>

> crypto: sa2ul - use a mempool for security contexts
>
> The SA2UL engine is a DMA master, so any memory it accesses must either
> be allocated coherent or be explicitly synced with the CPU cache around
> each access.
>
> The security context buffer is currently allocated from a DMA pool via
> dma_pool_alloc(), which assumes coherent memory, which is untrue at a
> bus level for many of our SoCs. This causes any fetch issues from SA2UL
> to end up getting some stale or unsynced data, causing failures for any
> crypto operations.
>
> To remove this, allocate the security context from a kmalloc-backed
> mempool instead. Since this memory is now ordinary cacheable kernel
> memory, explicitly call dma_map_single()/dma_unmap_single() for
> DMA-related operations.
>
> Signed-off-by: Manorit Chawdhry <m-chawdhry@ti.com>

[Severity: Low]
This looks like a bug fix for stale security context reads.  If retained
as a fix, should this include:

  Fixes: 7694b6ca649f ("crypto: sa2ul - Add crypto driver")

> diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
> index 4be2c5339f357..929de357a9f93 100644
> --- a/drivers/crypto/sa2ul.c
> +++ b/drivers/crypto/sa2ul.c
> @@ -13,6 +13,7 @@
>  #include <linux/dmaengine.h>
>  #include <linux/dmapool.h>
>  #include <linux/kernel.h>
> +#include <linux/mempool.h>
>  #include <linux/module.h>
>  #include <linux/unaligned.h>
>  #include <linux/of.h>

[Severity: Low]
Is linux/dmapool.h still needed now that all dma_pool_*() calls are
removed?

In sa_init_mem(), the comment and dev_err() message also still mention a
DMA pool (with a missing newline in dev_err()), and sa_ul_probe() still
uses the destroy_dma_pool label.

[ ... ]

> @@ -692,6 +699,7 @@ int sa_init_sc(struct sa_ctx_info *ctx, const struct =
sa_match_data *match_data,
>  static void sa_free_ctx_info(struct sa_ctx_info *ctx,
>  			     struct sa_crypto_data *data)
>  {
> +	struct device *dev =3D &data->pdev->dev;
>  	unsigned long bn;
> =20
>  	bn =3D ctx->sc_id;
> @@ -701,8 +709,9 @@ static void sa_free_ctx_info(struct sa_ctx_info *ctx,
>  	spin_unlock(&data->scid_lock);
> =20
>  	if (ctx->sc) {
> +		dma_unmap_single(dev, ctx->sc_phys, SA_CTX_MAX_SZ, DMA_BIDIRECTIONAL);
>  		memzero_explicit(ctx->sc, SA_CTX_MAX_SZ);
> -		dma_pool_free(data->sc_pool, ctx->sc, ctx->sc_phys);
> +		mempool_free(ctx->sc, data->sc_pool);
>  		ctx->sc =3D NULL;
>  	}
>  }

[Severity: Medium]
Does calling dma_unmap_single() before memzero_explicit() leave key
material unzeroed in DRAM and SWIOTLB bounce buffers?

With cacheable kmalloc memory, memzero_explicit() after unmapping only
dirties CPU cache lines without flushing zeros to DRAM on non-coherent
buses, and __swiotlb_tbl_unmap_single() releases any bounce slot without
wiping the keys copied into it.  Syncing for CPU, zeroing ctx->sc,
syncing for device, and then unmapping would wipe both.

> @@ -711,7 +720,8 @@ static int sa_init_ctx_info(struct sa_ctx_info *ctx,
>  			    struct sa_crypto_data *data)
>  {
>  	unsigned long bn;
> -	int err;
> +	int err =3D 0;
> +	struct device *dev =3D &data->pdev->dev;
> =20
>  	spin_lock(&data->scid_lock);
>  	bn =3D find_first_zero_bit(data->ctx_bm, SA_MAX_NUM_CTX);
> @@ -724,10 +734,15 @@ static int sa_init_ctx_info(struct sa_ctx_info *ctx,
>  	spin_unlock(&data->scid_lock);
> =20
>  	ctx->sc_id =3D (u16)bn;
> +	ctx->sc_phys =3D 0;
> =20
> -	ctx->sc =3D dma_pool_alloc(data->sc_pool, GFP_KERNEL, &ctx->sc_phys);
> -	if (!ctx->sc) {
> -		dev_err(&data->pdev->dev, "Failed to allocate SC memory\n");
> +	ctx->sc =3D mempool_alloc(data->sc_pool, GFP_KERNEL);

[Severity: High]
Can mempool_alloc(data->sc_pool, GFP_KERNEL) hang indefinitely or
deadlock during transform initialization?

With GFP_KERNEL, mempool_alloc() never returns NULL; once the 64-element
reserve is empty and kmalloc() fails, it loops in TASK_UNINTERRUPTIBLE
sleep.  Since ctx->sc lives for the arbitrary lifetime of a crypto_tfm
(up to 512, e.g. AF_ALG sockets), nothing guarantees a free.

Both sa_cipher_cra_init() and sa_cra_init_aead() also hold ctx->enc
while allocating ctx->dec from the same pool, so concurrent callers can
deadlock waiting unkillably for ctx->dec.  The mempool also pins 16 KiB
at probe; dma_pool_alloc() or plain kmalloc() preserves -ENOMEM.

> +
> +	ctx->sc_phys =3D dma_map_single(dev, ctx->sc, SA_CTX_MAX_SZ, DMA_BIDIRE=
CTIONAL);
> +	if (dma_mapping_error(dev, ctx->sc_phys)) {

[Severity: Low]
Does this expose uninitialized kmalloc-256 slab memory to DMA?

mempool_alloc() returns unzeroed memory, so when SWIOTLB bouncing is
active, dma_map_single(..., DMA_BIDIRECTIONAL) bounces 256 bytes of
uninitialized kernel heap into the bounce buffer.  If a transform is
closed without calling setkey, sa_init_sc() never overwrites it.

Zeroing ctx->sc before dma_map_single() would avoid this.

[ ... ]

> @@ -2122,8 +2137,7 @@ static int sa_init_mem(struct sa_crypto_data *dev_d=
ata)
>  {
>  	struct device *dev =3D &dev_data->pdev->dev;
>  	/* Setup dma pool for security context buffers */
> -	dev_data->sc_pool =3D dma_pool_create("keystone-sc", dev,
> -					    SA_CTX_MAX_SZ, 64, 0);
> +	dev_data->sc_pool =3D mempool_create_kmalloc_pool(64, SA_CTX_MAX_SZ);
>  	if (!dev_data->sc_pool) {
>  		dev_err(dev, "Failed to create dma pool");
>  		return -ENOMEM;

[Severity: Medium]
Does replacing dma_pool_create() with a kmalloc mempool actually fix a
DMA coherency mismatch?

dma_pool_alloc() is backed by dma_alloc_coherent(), which does not assume
hardware bus coherency.  When dev_is_dma_coherent(dev) is false (as on
TI K3 DT nodes), dma_direct_alloc_node() cleans dirty cache lines and
maps Normal Non-Cacheable memory.

Conversely, if a platform erroneously marked the device dma-coherent,
dma_map_single() and dma_sync_single_for_*() on the same struct device
consult dev_is_dma_coherent(dev) and skip cache maintenance as well.
This change may be masking the real cause of stale fetches, such as a
missing dma_wmb() after populating the context in sa_init_sc().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D21
