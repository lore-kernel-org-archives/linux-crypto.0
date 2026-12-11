Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993639;
	b=luV8Kzk+G7DkPuj7XEZI7gLkWtPBVLozwXthTHi2ELWAhT3tE52Ds6ns1aoqR0bnIWpt
	 YV/tOsElFtgIOMuXoIvd5SkBixaB2XrJFuYBCFwJ/l9pInTGkqpL5Z8qJqR0bWhwHdtFg
	 gItejTJfY7+a52j+u4eS1cj+hZVMJtUHOj50j7dBDJ6CfDsDSJbbsgadB49Seo7q+8o6o
	 N61M8gsy8+MhuOP8qDYndA5c1zGT5p2Be6SJfuiLeX3gADRjG+5aL1jbVzFcgl+SYuqpd
	 WS6KPUHfwvU6qP7BQ/xdDPkmHohR2HK74TdZih/aFKaUnhNtooYBU7VAnKxmnL60kKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=88NvTZfD0IxpJPRhT/q1FcSUgP2U2NlnF1C+agjQr0w=;
	b=sWCdCMYB8htnazoT1mEMSf6YuKqgAS+YzF7TTnAvwAaI7NmKUonVmdNTw01a9NT9+Uk1
	 ktmkkFzv7GFiQQtBUMsYA1Fmfs+Jkd/7PcTYGLvHECrn5D0a4CsHwMYaaRQ1Y62Q9e+TN
	 obGO686J5QNP6rRavzbimiasKeoJYM1NAuAHD27FnEMYHgoAJ6Hcuf9qEAx1fsKtOocxn
	 eynGGyDDVmT5W4BjnyEZ29B1mh7a04/D+OqvSrH5cDrDs7307CW5zjcY7NAemBMh+UGxq
	 Xk2ONMahE5zQnEU78U8wN2Bwjmm5iHHVTf3rfZJtm7c8dE2Myzgmiz9GjpIKpCZH48Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwwJXm9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB34606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 12:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwwJXm9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9021F0093B;
	Fri, 11 Dec 2026 12:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993639;
	bh=88NvTZfD0IxpJPRhT/q1FcSUgP2U2NlnF1C+agjQr0w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HwwJXm9YCUvzYQfSc+pmPL7Gvji9mBtmzye2MohK/digmL8EOOEJd/nW9V3YGKE4S
	 YCOPz0/Xa3RQrQiisW8IF6JefNoMs5y21e6Xq5gjtjvNtkrVnmz/7GC5RAq7gpTmr9
	 MXwdF9Is8wJ6FLc68iDkcEDeWvm1Y04UN2FRb0zDP5fBGJLuAPWZbTUvINi6Gfv/7e
	 m/tk4qXIOvB9jnJnrlKhn3B7zddyaswNhy5QuUzIQZIhIOKuHQ6xHlBypodcah8ZGh
	 n0Eq7SyOnHvYux017CGjFVH+U+P57WpVEPkClqHDmO8smTEwzLfjAjXDeeLFveEjTr
	 06qlI/fuGbObA==
Message-ID: <sashiko-outbox-263438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] crypto: qat - fix missing DH public key
 validation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "Giovanni Cabiddu" <giovanni.cabiddu@intel.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org
In-Reply-To: <20261211123131.1396122-3-rc4d5a@protonmail.com>
References: <20261211123131.1396122-1-rc4d5a@protonmail.com>
 <20261211123131.1396122-3-rc4d5a@protonmail.com>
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
Date: Fri, 11 Dec 2026 12:53:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: qat: redundant alloc and copy in
  qat_dh_peer_pubkey_valid()
--

commit 78258ceafb80dff60e4c0fa86cf19b348c231915
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: qat - fix missing DH public key validation

This commit validates the peer-supplied DH public value in
qat_dh_compute_value() using crypto_dh_pubkey_in_range(), rejecting
values outside [2, p-2] before submitting the request to hardware.

> diff --git a/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c b/driver=
s/crypto/intel/qat/qat_common/qat_asym_algs.c
> index 77d59e977472d..8d46d4d5b4904 100644
> --- a/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c
> +++ b/drivers/crypto/intel/qat/qat_common/qat_asym_algs.c
> @@ -216,6 +216,30 @@ static unsigned long qat_dh_fn_id(unsigned int len, =
bool g2)
>  	}
>  }
> =20
> +static int qat_dh_peer_pubkey_valid(struct qat_dh_ctx *ctx,
> +				    struct scatterlist *src,
> +				    unsigned int src_len, gfp_t flags)
> +{
> +	unsigned int p_size =3D ctx->p_size;
> +	u8 *y;
> +	int ret =3D 0;
> +
> +	if (!src_len || src_len > p_size)
> +		return -EINVAL;
> +
> +	y =3D kzalloc(p_size, flags);
> +	if (!y)
> +		return -ENOMEM;
> +
> +	scatterwalk_map_and_copy(y + (p_size - src_len), src, 0, src_len, 0);
> +
> +	if (!crypto_dh_pubkey_in_range(y, ctx->p, p_size))
> +		ret =3D -EINVAL;
> +
> +	kfree_sensitive(y);
> +	return ret;
> +}

[Severity: Low]
Can this avoid the extra kzalloc() and scatterlist copy in
qat_dh_peer_pubkey_valid()?

qat_dh_compute_value() already builds the same contiguous p_size-byte
zero-padded buffer (vaddr) right before dma_map_single(), using
sg_virt(req->src) directly when sg_is_last(req->src) && req->src_len =3D=3D
ctx->p_size, or allocating qat_req->src_align otherwise.

Because qat_algs_alloc_flags() returns GFP_ATOMIC when
CRYPTO_TFM_REQ_MAY_SLEEP is unset (as in nvme_auth_gen_session_key()),
this regresses the contiguous fast path into a fallible GFP_ATOMIC
allocation and allocates and copies req->src twice on the slow path.

Making crypto_dh_pubkey_in_range() in commit "crypto: dh - add shared DH
public key range check" take const u8 *y with a read-only comparison
would let qat_dh_compute_value() reject !req->src_len up front and
validate vaddr directly before dma_map_single(), removing this helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211123131.1396=
122-1-rc4d5a@protonmail.com?part=3D2
