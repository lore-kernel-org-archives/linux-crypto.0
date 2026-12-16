Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421317;
	b=IMrlA+EB9Mf32lvKTHymyvMKc5zIHzR9Cp4cuF5et9AdTytCHit4GjrdNU662eDQMAqD
	 /ERUD60dczseK4qzG2sevdcdHEMVW809GlmA8zcD80MyozKHk9IwLFlelyK5Hpf+aFWRf
	 FLUKGU1xs3hdBOWQrqP4sBCuXOaES7TsbDLR+zgSVfUqRga9KSD2vdMOByqWoPy8mw+Hc
	 LOL1HK/UYupsxGgEEZBX0SzI203ph01yO9MgmWK3Cy6x2Z4iavN3N4ZNpwiKlirlMsyUO
	 DUd1hGPjkFkqVfQS50K44AuQwW7VdcYNkRYmZ8bZIoSNYN+lhLOK8TwnEaz/V6VTlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3XiPv68pqToqa5Jqqp7wFiK+SNyMPwbroSERWz2xQdY=;
	b=4cpwvp8j5T4+8bYFmFI/LEJHFdkbRNoWbIOr7EbCdEzmjc7NRW84rezZCwCiBGy2jUuy
	 GgrHZPg0dLqYhYHon8VV4goZf0MnWEWLcW19Sbm/HYCvW0qkZV1gK3vHCK/6tHEHnyAvO
	 /HzGA4l5oRA3FOGnfkyqUVyOf398ZSphF6mQ/VCkbm2nHPx0zirceLl0vJ9hg177J/lV8
	 BmMypdUAzC4T93Mr1mLTHO2L4ldiEocW81GhWU8hFlZBxTE04rxile36+navzoJHCE0zU
	 30WRQi5dGN2ZV9sNxX88n+UkPd1Qd43xw3N8VcZQ8Q14SSwX4pcZ178mUXtVepnmIWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsdADq6E;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2234D606A320
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 11:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2234D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsdADq6E
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ccca948203aso898840a12.3
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 03:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421316; x=1798026116; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3XiPv68pqToqa5Jqqp7wFiK+SNyMPwbroSERWz2xQdY=;
        b=EsdADq6EFgI7oLgg7NwK9GDi/Y21JflwIFabh78ksNkXbfZzlpvAtNAt285Czqf0yk
         H7+xEHU4K0ANuUr4DRW3fbX/vRQLK9nWr1LmH3rlaTPZegBhddkpVFtYyxm21qq2pRaV
         FFaMMNIUZFbTFgG95ZBc4GWVNhFjyo/TFJubpkKcB4B/igyYhgq7xWJcGOx/16vuzlrg
         q3+Lvp84W5nVAso0H2bZezjy8UtQ27HwRpXCoQeX6yu3d13icOv0Uid25I5gfSkDrbhi
         8cZFRkA1rnGgwSpP/wC/OfpFt9SZ+VQLLe6oLXU9F9bTgh1WMTBaG6LChHj5pHpvnQdn
         dzaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421316; x=1798026116;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3XiPv68pqToqa5Jqqp7wFiK+SNyMPwbroSERWz2xQdY=;
        b=CPk9H6mLTKpU+dw76SIXcXNq/h4tYBXfE1rFjfgzQtMcBb2k7RlgBPWSQdVZ7+BDQ9
         jEn98soWhW8ik/Ctb6ZEc+PHJutaEEXGbvlhanJJn75OX/WBJgjaMWzWhHKdkdRvn174
         TWJkiFjSg4pxRNTzluraID64s1DStsgr08I+PJtmb/0yOZ7BU6ZSFQFOojYF75gmmCdY
         EI9P9Wq15Xzoq3WiEJaXluWp0zGPFD0X+pvk40ZN3GHR53v8P+rI4TZMM2DwHHNPvjuG
         fAYCBBLIYUTtC/QnDxzwBkt1gS/BpnU+BnlW306ZiBPBKN9QmQTCybVsZX2mLg0THoCZ
         lblw==
X-Gm-Message-State: AB4q+uH1mFZ3g8L2FtqDITkCz/DY+ZbHepP3TKHFGSNb2wZ/8mEhMb8J
	mJi7Ge9/0NnNyALMUS+Y8LF0mOeAQnBAbYa7KOt8tVgjKQbd2RqBVElW
X-Gm-Gg: AZFdTZdys0kNqP4/HUUn21W4R9fefsDmI2nBQTjFWW4x5T1NRP4AuIu+HYrRWrgzEUw
	Vbn1eAS7pmAynuXW/E4Uk9sGeiD2eJax05l6qkvhnZ9rPHpMyg1qLyZyMgt1bEVVdjwJkOsxz9T
	4KBz3k+E/iNMDBRV2CL0/n8bucjFina6gdMn04JDJshjZc56H2wv9jZBiugKQX5UFZIa1wxcdpO
	uT+c+vslgYyHfHZsWna5hz+KFhxPydQZROmh7uATQo2jZPTWT8q1tf4FnwoziePELPv20QrUm6V
	wlfuAdO7V+4IbQ10lyoxTebewkDx6zZhPpmf1cOhCQxIAWNP4Tw+Qjb657EvVbL37g7tpnLo88N
	LmbIDSuwaKLjjBg33WCdLyQsGnHmWFGy4HJXnQt8PtBHRNFqy5KY7CpudlYwbPMxQxM6L0QPGTo
	/lHK+S4VZLlpnGbEFFZAyLag5DqYKFifFEeDvdZiH4oznN/bBaVkelBf9SwXtBaKmmkgI8+fyoj
	XSogdYWeMBZp9ATFLz1mQ/hwb6g8DvqOJYSjSdvoGNXIA+NJ04w4uVcONZ43CF3KUcjzK5ypGBV
	snS9tqN7iEgoHhKCz1rtPBuy2aqF3Kst62UX4f1PwL15N67c+Ca349lbVADSv9Tq648xbA2GvRX
	3ynlM71l0UkftZGF3ZbcdJmNelmHP4eBBuPq2O1BjDNBW
X-Received: by 2002:a05:6a20:e290:b0:3f9:9114:8029 with SMTP id adf61e73a8af0-42831cd2ddbmr2200294637.90.1797421316207;
        Wed, 16 Dec 2026 03:41:56 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8b60asm2530184a12.25.2026.12.16.03.41.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:41:55 -0800 (PST)
Message-ID: <8d07873c-d164-49f1-bac4-5c3a543e7bcd@gmail.com>
Date: Wed, 16 Dec 2026 18:41:49 +0700
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] crypto: sun8i-ce - enable hardware hash padding on H616
To: clabbe.montjoie@gmail.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org
Cc: linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-kernel-mentees@lists.linux.dev, shuah@kernel.org,
 skhan@linuxfoundation.org, me@brighamcampbell.com, jkoolstra@xs4all.nl
References: <20261209143912.241803-1-woradorn.laon@gmail.com>
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
Content-Language: en-US
In-Reply-To: <20261209143912.241803-1-woradorn.laon@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/12/2569 BE 21:39, Woradorn Laodhanadhaworn wrote:
> Allwinner H616 crypto engine supports hardware hash padding, which avoids
> CPU software padding. This also allows the driver to utilize all MAX_SG (8)
> source scatterlist entries instead of MAX_SG - 1 (7).
> 
> Tested on Allwinner H616 with CONFIG_CRYPTO_SELFTESTS and DMA_API_DEBUG
> enabled.
> 
> Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
> ---
>  .../crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  1 +
>  .../crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 92 +++++++++++++------
>  drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h  | 13 ++-
>  3 files changed, 75 insertions(+), 31 deletions(-)
> 
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> index 21762bd408e5..2e180479230e 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
> @@ -99,6 +99,7 @@ static const struct ce_variant ce_h616_variant = {
>  	.hash_t_dlen_in_bits = true,
>  	.trng_t_dlen_in_bytes = true,
>  	.needs_word_addresses = true,
> +	.hash_hardware_padding = true,
>  	.ce_clks = {
>  		{ "bus", 0, 200000000 },
>  		{ "mod", 300000000, 0 },
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> index d01594353d9a..08499d1a4acb 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
> @@ -201,8 +201,10 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
>  	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
>  	struct sun8i_ce_alg_template *algt;
>  	struct scatterlist *sg;
> +	int max_sg;
>  
>  	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
> +	max_sg = algt->ce->variant->hash_hardware_padding ? MAX_SG : MAX_SG - 1;
>  
>  	if (areq->nbytes == 0) {
>  		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
> @@ -210,8 +212,8 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
>  
>  		return true;
>  	}
> -	/* we need to reserve one SG for padding one */
> -	if (sg_nents_for_len(areq->src, areq->nbytes) > MAX_SG - 1) {
> +	/* Without hardware padding we need to reserve one SG for padding one */
> +	if (sg_nents_for_len(areq->src, areq->nbytes) > max_sg) {
>  		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
>  			algt->stat_fb_maxsg++;
>  
> @@ -326,9 +328,11 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>  	u32 common;
>  	u64 byte_count;
>  	__le32 *bf;
> +	__le64 *total_length;
>  	int j, i, todo;
>  	u64 bs;
>  	int digestsize;
> +	bool hardware_padding;
>  
>  	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
>  	ce = algt->ce;
> @@ -341,6 +345,9 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>  		digestsize = SHA512_DIGEST_SIZE;
>  
>  	bf = (__le32 *)rctx->pad;
> +	total_length = rctx->total_length;
> +
> +	hardware_padding = ce->variant->hash_hardware_padding;
>  
>  	if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
>  		algt->stat_req++;
> @@ -352,6 +359,10 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>  	cet->t_id = cpu_to_le32(rctx->flow);
>  	common = ce->variant->alg_hash[algt->ce_algo_id];
>  	common |= CE_COMM_INT;
> +
> +	if (hardware_padding)
> +		common |= CE_COMM_HASH_LAST;
> +
>  	cet->t_common_ctl = cpu_to_le32(common);
>  
>  	cet->t_sym_ctl = 0;
> @@ -392,34 +403,50 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
>  	byte_count = areq->nbytes;
>  	j = 0;
>  
> -	switch (algt->ce_algo_id) {
> -	case CE_ID_HASH_MD5:
> -		j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
> -		break;
> -	case CE_ID_HASH_SHA1:
> -	case CE_ID_HASH_SHA224:
> -	case CE_ID_HASH_SHA256:
> -		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> -		break;
> -	case CE_ID_HASH_SHA384:
> -	case CE_ID_HASH_SHA512:
> -		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> -		break;
> -	}
> -	if (!j) {
> -		err = -EINVAL;
> -		goto err_unmap_result;
> -	}
> +	if (hardware_padding) {
> +		total_length[0] = cpu_to_le64(byte_count << 3);
> +		total_length[1] = 0;
> +
> +		/* 64-bit length for 64-bytes blocks, 128-bit for 128-byte blocks */
> +		rctx->total_length_len = bs / 8;
> +		rctx->addr_total_length = dma_map_single(ce->dev, total_length,
> +			rctx->total_length_len, DMA_TO_DEVICE);
> +		if (dma_mapping_error(ce->dev, rctx->addr_total_length)) {
> +			dev_err(ce->dev, "DMA map total length\n");
> +			err = -EINVAL;
> +			goto err_unmap_result;
> +		}
> +		cet->t_key = desc_addr_val_le32(ce, rctx->addr_total_length);
> +	} else {
> +		switch (algt->ce_algo_id) {
> +		case CE_ID_HASH_MD5:
> +			j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
> +			break;
> +		case CE_ID_HASH_SHA1:
> +		case CE_ID_HASH_SHA224:
> +		case CE_ID_HASH_SHA256:
> +			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> +			break;
> +		case CE_ID_HASH_SHA384:
> +		case CE_ID_HASH_SHA512:
> +			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
> +			break;
> +		}
> +		if (!j) {
> +			err = -EINVAL;
> +			goto err_unmap_result;
> +		}
>  
> -	rctx->pad_len = j * 4;
> -	rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
> -					DMA_TO_DEVICE);
> -	cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
> -	cet->t_src[i].len = cpu_to_le32(j);
> -	if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
> -		dev_err(ce->dev, "DMA error on padding SG\n");
> -		err = -EINVAL;
> -		goto err_unmap_result;
> +		rctx->pad_len = j * 4;
> +		rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
> +						DMA_TO_DEVICE);
> +		cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
> +		cet->t_src[i].len = cpu_to_le32(j);
> +		if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
> +			dev_err(ce->dev, "DMA error on padding SG\n");
> +			err = -EINVAL;
> +			goto err_unmap_result;
> +		}
>  	}
>  
>  	if (ce->variant->hash_t_dlen_in_bits)
> @@ -448,7 +475,12 @@ static void sun8i_ce_hash_unprepare(struct ahash_request *areq,
>  	struct sun8i_ce_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
>  	struct sun8i_ce_dev *ce = ctx->ce;
>  
> -	dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
> +	if (ce->variant->hash_hardware_padding)
> +		dma_unmap_single(ce->dev, rctx->addr_total_length, rctx->total_length_len,
> +				DMA_TO_DEVICE);
> +	else
> +		dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
> +
>  	dma_unmap_single(ce->dev, rctx->addr_res, rctx->result_len,
>  			 DMA_FROM_DEVICE);
>  	dma_unmap_sg(ce->dev, areq->src, rctx->nr_sgs, DMA_TO_DEVICE);
> diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> index 468d99bf5bf6..60fdba963023 100644
> --- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> +++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
> @@ -37,6 +37,7 @@
>  #define CE_ENCRYPTION		0
>  #define CE_DECRYPTION		BIT(8)
>  
> +#define CE_COMM_HASH_LAST	BIT(15)
>  #define CE_COMM_INT		BIT(31)
>  
>  /* ce_task symmetric */
> @@ -131,6 +132,7 @@ struct ce_clock {
>   *				bits or words
>   * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
>   *				bytes or words
> + * @hash_hardware_padding: Does the hardware support hash auto-padding
>   * @ce_clks:	list of clocks needed by this variant
>   * @esr:	The type of error register
>   * @trng:	The CE_ALG_XXX value for the TRNG
> @@ -143,6 +145,7 @@ struct ce_variant {
>  	bool hash_t_dlen_in_bits;
>  	bool trng_t_dlen_in_bytes;
>  	bool needs_word_addresses;
> +	bool hash_hardware_padding;
>  	struct ce_clock ce_clks[CE_MAX_CLOCKS];
>  	int esr;
>  	unsigned char trng;
> @@ -298,20 +301,28 @@ struct sun8i_ce_hash_tfm_ctx {
>   * @nr_sgs: number of entries in the source scatterlist
>   * @result_len: result length in bytes
>   * @pad_len: padding length in bytes
> + * @total_length_len: total length buffer size in bytes (8 or 16)
>   * @addr_res: DMA address of the result buffer, returned by dma_map_single()
>   * @addr_pad: DMA address of the padding buffer, returned by dma_map_single()
> + * @addr_total_length: DMA address of the total length buffer, returned by dma_map_single()
>   * @result: per-request result buffer
>   * @pad: per-request padding buffer (up to 2 blocks)
> + * @total_length: per-request message bit-length buffer for hardware padding
>   */
>  struct sun8i_ce_hash_reqctx {
>  	int flow;
>  	int nr_sgs;
>  	size_t result_len;
>  	size_t pad_len;
> +	size_t total_length_len;
>  	dma_addr_t addr_res;
>  	dma_addr_t addr_pad;
> +	dma_addr_t addr_total_length;
>  	u8 result[CE_MAX_HASH_DIGEST_SIZE] __aligned(CRYPTO_DMA_ALIGN);
> -	u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
> +	union {
> +		u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
> +		__le64 total_length[2];
> +	} __aligned(CRYPTO_DMA_ALIGN);
>  	struct ahash_request fallback_req; // keep at the end
>  };
>  

Please drop this patch. It is superseded by 
https://lore.kernel.org/linux-sunxi/20261216-hmac-v1-0-c8228105579b@gmail.com/T/#t
