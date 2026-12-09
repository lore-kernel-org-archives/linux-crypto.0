Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824923;
	b=IrGJ+zUMb/7sZTAjVmZeu+KP4Y3lhMUlsNTWyq4uWLX52iUbGh2cB+mfS4FrDipcSwCv
	 q0hyBJGILxkN+Hnl8VV759ABRGRdWRf8S0dXv9sRiwlOGwIyRbNwhnuW+P9hRGYb+QUWo
	 LJ8bDvf3lsRASAsHnhJycu6t3hawJMpNbB3f5oDWEkgwdzppsBqBg/usgBnHyJPojIwLx
	 4Qaw5CXhloWm9BQPc36ljdzB/DlXzi+R1FwaWDSpT6QcKtCG+Ie66B8FGZeReV/GdbAew
	 3nkPCiE+7iK5Kvox9yeZIR1eFfEWwUiuzuiPtuTfsFyxgT9KB2/xHaEEtBsi9L2oVBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pLOyeXqEEvs4F9YucJ+NTNJqkLweyRuE2YeUhQeISUU=;
	b=ovDZZoS/rAD4xSUhscvga1znztNRjxOHjhqGmKDyh81BXHoMNFr1MGYTxdbBCAw9lnGE
	 oj3J1aAhYjlKU1bF0oqDHHaJTrGfRGRsh/7xuKotZ1PY5WZGsB/v9m/l+okzI8Q1Wzz5Q
	 KsRng+j9La2k4XwFijG1mnlGbhuzeMSbHMUt24kDBSv6btrwzRNbQvk+hLVYW/cN6snUw
	 YxK2k3bj0pgnLhuY+w6hAtyCQtJcN1q43FIUnWwW9Pf12BlhTAB/g2fcE5yWq72WHbCyp
	 zFN/BYMsWHh/L99z8EipfkNwc+4ylH/hptQPN6wRMycbKGMNXl/F1dcXWI2/X9/UIUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eCKnP/7t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602C1606A32F
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 14:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCKnP/7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C921F00936;
	Wed,  9 Dec 2026 14:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824923;
	bh=pLOyeXqEEvs4F9YucJ+NTNJqkLweyRuE2YeUhQeISUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eCKnP/7t1yUli/9deasIDN2W0luKi7tYIo2boI/hh5JowkCbZNY7Qc9gmJjICGmK6
	 5V/FxMSNjLXTseaRhfjeAB7d4EggMcvq2+HBIptTOkrvuOi8wv0XoePG5V5uS4l4YZ
	 +xXTfND18WRfASxp8r9gO3e2yIuAuKM68+dDvPKV6mrm2plrFyn6PI/RdcDIfi58tE
	 wr2aT4MFiqO88W/YQC3AZF//TrRt4SPi0qQq+kHBs8gYsrKjF/ArWDYoT5d27uTtT6
	 YYckVTIYKTac5nYUJXtt02HxfIckEXugnNMaLMRpAOuE3U3mPQNQveka+SCXi1mknO
	 N+ml1ajgSU90w==
Message-ID: <sashiko-outbox-258868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: talitos/hash - Use CRYPTO_AHASH_BLOCK_ONLY API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Herve Codina" <herve.codina@bootlin.com>, "Christophe
 Leroy" <chleroy@kernel.org>, linux-crypto@vger.kernel.org
In-Reply-To: <20261209-talitos-hash-block-only-v1-1-3c9958bc5f17@bootlin.com>
References: <20261209-talitos-hash-block-only-v1-1-3c9958bc5f17@bootlin.com>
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
Date: Wed, 09 Dec 2026 14:02:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] crypto: talitos: BLOCK_ONLY exposes private export state to
  core fallback
- [High] crypto: talitos: small cra_reqsize breaks hmac() wrapping of
  talitos hashes
- [Medium] crypto: talitos: missing FINAL_NONZERO breaks block retention
  on SEC1/SEC2
--

commit 4dc91444ff8d071ea69fe6e5987412f8bc3700fd
Author: Paul Louvel <paul.louvel@bootlin.com>

crypto: talitos/hash - Use CRYPTO_AHASH_BLOCK_ONLY API

This commit converts the talitos ahash algorithms to
CRYPTO_AHASH_ALG_BLOCK_ONLY, removing the driver's software partial-block
buffering and returning tail bytes via ahash_request_complete().  It also
tracks message_size in the request and export state for SEC1 software
padding on zero-length descriptors.

> diff --git a/drivers/crypto/talitos.c b/drivers/crypto/talitos.c
> index e9af242c7134f..bf97ede108e27 100644
> --- a/drivers/crypto/talitos.c
> +++ b/drivers/crypto/talitos.c

[ ... ]

> @@ -2038,62 +2037,17 @@ static int ahash_process_req(struct ahash_request=
 *areq, unsigned int nbytes)
>  	bool is_sec1 =3D has_ftr_sec1(dev_get_drvdata(ctx->dev));
>  	unsigned int nbytes_to_hash;
>  	unsigned int to_hash_later;
> -	unsigned int nsg;
> -	int nents;
>  	struct device *dev =3D ctx->dev;
> -	u8 *ctx_buf =3D req_ctx->buf[req_ctx->buf_idx];
>  	int ret;
> =20
> -	if (!req_ctx->last_request && (nbytes + req_ctx->nbuf <=3D blocksize)) {
> -		/* Buffer up to one whole block */
> -		nents =3D sg_nents_for_len(areq->src, nbytes);
> -		if (nents < 0) {
> -			dev_err(dev, "Invalid number of src SG.\n");
> -			return nents;
> -		}
> -		sg_copy_to_buffer(areq->src, nents,
> -				  ctx_buf + req_ctx->nbuf, nbytes);
> -		req_ctx->nbuf +=3D nbytes;
> -		return 0;
> -	}
> +	nbytes_to_hash =3D ALIGN_DOWN(nbytes, blocksize);
> +	to_hash_later =3D nbytes - nbytes_to_hash;
> =20
> -	/* At least (blocksize + 1) bytes are available to hash */
> -	nbytes_to_hash =3D nbytes + req_ctx->nbuf;
> -	to_hash_later =3D nbytes_to_hash & (blocksize - 1);
> -
> -	if (req_ctx->last_request)
> +	if (req_ctx->last_request) {
> +		nbytes_to_hash =3D nbytes;
>  		to_hash_later =3D 0;
> -	else if (to_hash_later)
> -		/* There is a partial block. Hash the full block(s) now */
> -		nbytes_to_hash -=3D to_hash_later;
> -	else {
> -		/* Keep one block buffered */
> -		nbytes_to_hash -=3D blocksize;
> -		to_hash_later =3D blocksize;
>  	}

[Severity: Medium]
Should the ahash templates also set CRYPTO_AHASH_ALG_FINAL_NONZERO alongside
CRYPTO_AHASH_ALG_BLOCK_ONLY?

Previously ahash_process_req() retained up to one full block across update()
calls because commit 5e833bc4166e ("crypto: talitos - fix ahash for multiple
of blocksize") noted that the SEC hardware needs data to hash in the final
descriptor.  Without CRYPTO_AHASH_ALG_FINAL_NONZERO, crypto_ahash_update()
flushes block-aligned updates immediately and leaves a 0-byte final().

On older SEC2 revisions (SEC 2.0/2.1), submitting a 0-byte final descriptor
risks hardware failures.  On both SEC1 and SEC2, block-aligned streaming
hashes (init + update(blocksize) + final) now take two hardware submissions
instead of one, and SEC1 hits talitos_handle_buggy_hash() on every
block-aligned message instead of only empty ones.

Setting CRYPTO_AHASH_ALG_FINAL_NONZERO keeps the last block buffered in the
core and avoids needing message_size and padding_buf for non-empty SEC1
messages.

[ ... ]

> @@ -2216,12 +2173,11 @@ static int ahash_export(struct ahash_request *are=
q, void *out)
> =20
>  	memcpy(export->hw_context, req_ctx->hw_context,
>  	       req_ctx->hw_context_size);
> -	memcpy(export->buf, req_ctx->buf[req_ctx->buf_idx], req_ctx->nbuf);
>  	export->swinit =3D req_ctx->swinit;
>  	export->first_request =3D req_ctx->first_request;
>  	export->last_request =3D req_ctx->last_request;
>  	export->to_hash_later =3D req_ctx->to_hash_later;
> -	export->nbuf =3D req_ctx->nbuf;
> +	export->message_size =3D req_ctx->message_size;
> =20
>  	return 0;
>  }

[Severity: High]
Does keeping the driver-private struct talitos_export_state break
CRYPTO_AHASH_ALG_BLOCK_ONLY when the core exchanges state with the software
fallback?

When CRYPTO_AHASH_ALG_BLOCK_ONLY is set, ahash_prepare_alg() wires
export_core/import_core to ahash_export()/ahash_import() and clears
CRYPTO_AHASH_ALG_NO_EXPORT_CORE.  Virtual-buffer requests in
ahash_do_req_chain() then pass raw state to crypto_ahash_fb(tfm).

struct talitos_export_state is incompatible with standard core hash states,
and ahash_export() leaves hw_context unwritten past hw_context_size for
MD5/SHA1/SHA224/SHA256.  This corrupts digests, hashes uninitialized stack
bytes, and can return -EOVERFLOW or corrupt req_ctx on re-import.

Clearing CRYPTO_AHASH_ALG_NO_EXPORT_CORE also lets the generic hmac
template wrap unkeyed *-talitos hashes and import generic ipad/opad states
into talitos_export_state.  ahash_export()/ahash_import() and
halg.statesize need to use the standard core hash state format.

[ ... ]

> @@ -2925,8 +2880,10 @@ static struct talitos_alg_template driver_algs[] =
=3D {
>  				.cra_name =3D "md5",
>  				.cra_driver_name =3D "md5-talitos",
>  				.cra_blocksize =3D MD5_HMAC_BLOCK_SIZE,
> +				.cra_reqsize =3D sizeof(struct talitos_ahash_req_ctx),
>  				.cra_flags =3D CRYPTO_ALG_ASYNC |
> -					     CRYPTO_ALG_ALLOCATES_MEMORY,
> +					     CRYPTO_ALG_ALLOCATES_MEMORY |
> +					     CRYPTO_AHASH_ALG_BLOCK_ONLY,
>  			}
>  		},

[Severity: High]
Can setting .cra_reqsize to sizeof(struct talitos_ahash_req_ctx) with
CRYPTO_AHASH_ALG_BLOCK_ONLY break generic hmac() wrapping of talitos hashes?

Because CRYPTO_AHASH_ALG_NO_EXPORT_CORE is no longer set, hmac_create_ahash=
()
wraps unkeyed *-talitos hashes at priority 3100, shadowing both native
hmac-*-talitos (3000) and hmac-*-lib (300).  It computes parent cra_reqsize
from alg->cra_reqsize (233 or 297 bytes after blocksize + 1).

When hmac(<alg>-talitos) is allocated, crypto_ahash_init_tfm() clamps the
spawned child hash reqsize up to HASH_MAX_DESCSIZE (365/369 bytes).
hmac_init_ahash_tfm() then unconditionally fails its reqsize check with
-EINVAL and leaks the spawned child transform and its module reference.

With CONFIG_CRYPTO_SELFTESTS=3Dn, the broken priority-3100 instance
permanently breaks all hmac(<alg>) allocations and leaks kernel memory on
repeated attempts (for example via AF_ALG).  This persists even if
talitos_export_state is converted to the standard core hash state format.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-talitos-ha=
sh-block-only-v1-1-3c9958bc5f17@bootlin.com?part=3D1
