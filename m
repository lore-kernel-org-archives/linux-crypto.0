Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066123;
	b=wpuulet4RTlDg5sc0vNVTi7ifNre9YESWeZtamtf+epBJGV5gfLkmIUxuMJmCZMCuytj
	 mkfznB34mzTvNSReNLobzP1tZN77xljun21wcA+4bp+/xzZXCGScQD1H/mGX/5rTREZ8p
	 2BSZ7ctBIMQOoHzkG197egMUQB3fK/PG2zzKPE1dMjwB/DfQlkR2kErU0lGKdsXPTiknm
	 Pn+8tbjP1OeJXzzVHsQNilVIXu+GKil+tmDHqcXOhiIk1q3GlF7S5lbuUbPlx5kKdi0Me
	 sF+ULhzYnURwPicGe1tPmbZ4GYYCOIjbBmrXo5BEqjx+aiMldiGHW9Frf41sK6VMzgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066123;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zn/LDerOapVTkl7S0G0MoN5/s1eY6gynMaoD7/I9A7c=;
	b=qoB84G24h1yQX3jiqtb/2OV2hOy1Gr+CEuewXLxNQZFtiIrbNJ7PjeSRDlawI84ulE2/
	 8TyAqAAHVyAu42vsZxtS9C/KcB/cIjNLLvzxQew8lZgsISXWvL1AyCSsHAApg/4KjsxMU
	 RVvg3BIFb3tdY6/+qbIOCSNfV/gTEIgUfNeVzSfX0F6mSKJ5V/X5jr2fEfmutwBF68itD
	 0FHORQRChPIMxSEy7V4wyN95xS1RIM7jkjsDo/zeUV9oA4fEQPE+ZGEc0jzVndAEk0+QW
	 tvba9qnekHROZxBE+zSYL0qB1ety3cDFvCgj3j7WK6WeKPgQrf8y0RPtOeh9GrWJk2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7ztXOXU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077B6606A327
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 09:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7ztXOXU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8568C1F00936;
	Sat, 12 Dec 2026 09:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797066122;
	bh=Zn/LDerOapVTkl7S0G0MoN5/s1eY6gynMaoD7/I9A7c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m7ztXOXU4B2bVHwvm7W5KTW95eWueHru/mLKXwVAPGpWMuRKUHVS7+NAXuso8ov1Y
	 EtPb2OlbzotIG5vavwzA3WFQQM9Whlm5g7q2Cml7J2qsbPwp3PKpIcCIVmvdgEXV7u
	 nH1KZnhknkKPdVBBAeIJ9iHbG6VMcrt6/9KbjYcH09YcYjmYMvTUU4ltcdevd45fDG
	 N/A1vP75lPTNBnvnd07vhktYimMisnSkaPb8MCzl/R+eqU7vAM9O+82R8IWcgFcOiA
	 m/Lt+As6teocPWIF2EC/xJi+qf1dBo4YY/EuY6J1OnBemG8+ivGiZRj5WpeorNPbGC
	 Z93MH6Ihk+M4g==
Message-ID: <sashiko-outbox-265254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH crypto v3 2/2] crypto: safexcel - Map AEAD buffers with
 accurate DMA directions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ralf Lici" <ralf@mandelbit.com>, linux-crypto@vger.kernel.org
Cc: "Antoine Tenart" <atenart@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Nikita Zhandarovich" <n.zhandarovich@fintech.ru>, "Antonio
 Quartulli" <antonio@openvpn.net>, "Christian Marangi" <ansuelsmth@gmail.com>
In-Reply-To: <9700eeb70e49358757490ed4daac6d973093858d.1797064549.git.ralf@mandelbit.com>
References: <cover.1797064549.git.ralf@mandelbit.com>
 <9700eeb70e49358757490ed4daac6d973093858d.1797064549.git.ralf@mandelbit.com>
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
Date: Sat, 12 Dec 2026 09:02:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: safexcel: safexcel_map_aead() multiplies DMA barriers
  per SG entry
- [Medium] crypto: safexcel: AEAD fields bloat shared
  safexcel_cipher_req by 84 bytes
--

commit 3a0b0da32f11dd6cd74cf627b541c642f684cf0c
Author: Ralf Lici <ralf@mandelbit.com>

crypto: safexcel - Map AEAD buffers with accurate DMA directions

This commit maps in-place AEAD scatterlist entries with per-entry DMA
directions on devices that need DMA syncs, and skips the reserved AAD
space when mapping out-of-place AEAD destinations.

> diff --git a/drivers/crypto/inside-secure/safexcel_cipher.c b/drivers/cry=
pto/inside-secure/safexcel_cipher.c
> index b9d8f5179de6c..ef5358420a904 100644
> --- a/drivers/crypto/inside-secure/safexcel_cipher.c
> +++ b/drivers/crypto/inside-secure/safexcel_cipher.c

[ ... ]

> @@ -72,7 +73,14 @@ struct safexcel_cipher_req {
>  	/* Number of result descriptors associated to the request */
>  	unsigned int rdescs;
>  	bool needs_inv;
> +	/* in-place AEAD entries are mapped with per-entry directions */
> +	bool aead_dirs;
>  	int  nr_src, nr_dst;
> +	unsigned int output_offset;
> +	unsigned int output_len;
> +	/* destination as mapped, past the AAD when out of place */
> +	struct scatterlist *dst;
> +	struct scatterlist dst_sg[2];
>  };

[Severity: Medium]
Can adding these AEAD-only fields to struct safexcel_cipher_req inflate
per-request slab allocations across both skcipher and AEAD hot paths?

On arm64 (with CONFIG_NEED_SG_DMA_LENGTH), struct safexcel_cipher_req grows
from 20 to 104 bytes.  All skcipher transforms share this reqsize, bumping
skcipher_request_alloc() from kmalloc-128 to kmalloc-192 and adding 84
unused bytes to every dm-crypt bio.

For non-fallback AEAD transforms such as gcm(aes) and rfc4106(gcm(aes)),
the same growth doubles per-packet GFP_ATOMIC allocations from kmalloc-256
to kmalloc-512 for linear packets in ovpn_aead_crypto_tmp_size() and
esp_alloc_tmp(), even though ovpn operates in-place and never uses dst_sg[].

Splitting AEAD fields into a separate struct, deriving output_offset and
output_len from the request on completion, and tracking a split destination
entry by its DMA address and length instead of dst_sg[2] would avoid both
regressions.

[ ... ]

> +static void safexcel_unmap_aead(struct device *dev, struct scatterlist *=
sgl,
> +				int nents, unsigned int output_offset,
> +				unsigned int output_len)
> +{
> +	struct scatterlist *sg;
> +	unsigned int offset =3D 0;
> +	int i;
> +
> +	for_each_sg(sgl, sg, nents, i) {
> +		enum dma_data_direction dir;
> +
> +		dir =3D safexcel_aead_dma_dir(offset, sg->length, output_offset,
> +					    output_len);
> +		dma_unmap_page(dev, sg_dma_address(sg), sg_dma_len(sg), dir);
> +		offset +=3D sg->length;
> +	}
> +}
> +
> +static int safexcel_map_aead(struct device *dev, struct scatterlist *sgl,
> +			     int nents, unsigned int output_offset,
> +			     unsigned int output_len)
> +{
> +	struct scatterlist *sg;
> +	unsigned int offset =3D 0;
> +	int i;
> +
> +	for_each_sg(sgl, sg, nents, i) {
> +		enum dma_data_direction dir;
> +
> +		dir =3D safexcel_aead_dma_dir(offset, sg->length, output_offset,
> +					    output_len);
> +		sg_dma_address(sg) =3D dma_map_page(dev, sg_page(sg), sg->offset,
> +						  sg->length, dir);
> +		if (dma_mapping_error(dev, sg_dma_address(sg)))
> +			goto err_unmap;
> +		sg_dma_len(sg) =3D sg->length;
> +		offset +=3D sg->length;
> +	}
> +
> +	return nents;
> +
> +err_unmap:
> +	safexcel_unmap_aead(dev, sgl, i, output_offset, output_len);
> +	return 0;
> +}

[Severity: Medium]
Does replacing dma_map_sg() and dma_unmap_sg() with per-entry
dma_map_page() and dma_unmap_page() multiply DMA barriers on multi-SG
in-place AEAD requests?

On non-coherent arm64 platforms, dma_direct_map_sg() and
dma_direct_unmap_sg() emit a single arch_sync_dma_flush() (dsb(sy)) per
list, whereas dma_map_page() and dma_unmap_page() pass flush=3Dtrue and emit
dsb(sy) on every entry, even for DMA_TO_DEVICE entries on unmap.

For a fragmented in-place IPsec ESP packet, sg[0] already overlaps the
output so every entry is DMA_BIDIRECTIONAL, yet safexcel_send_req() still
routes the request here and emits 2 * nents dsb(sy) barriers instead of 2
(and bypasses IOMMU SG batching when behind a non-coherent IOMMU).

Keeping the single dma_map_sg(..., DMA_BIDIRECTIONAL) path when no entry is
DMA_TO_DEVICE, or batching contiguous same-direction runs while handling
IOMMU-coalesced zero-length entries in the descriptor loops, would avoid
this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797064549.gi=
t.ralf@mandelbit.com?part=3D2
