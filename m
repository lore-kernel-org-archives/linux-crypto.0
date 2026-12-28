Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456299;
	b=wH5cK0uZUjNtXHB2F1I6nHx88fST87f60Pm+p8dtsbCT9EOP7L8Rw+gxmub0PjIflhkL
	 XH4eMoW9Dz0nAEVb1yJ4arP9Dlr2qWMacCOBnsXohxFucN9eN3RwSVb4ZXfoSkfZ7MnMs
	 aIWx9JCoU93+ks/OCZeHoPF1x2qIOcquQcT3mVjcT9Ds7/aQLInaZHCxY+vuX0NFnwFP+
	 QL+Tg/kCJlItBOcEA5Gb2/oRMMPOTjhzEsC/flW4zWls7NR+EBFqZbyjnOn5QTyKDdUTZ
	 7xRYYbBTo5F6zWlblUDoRTPC9pySuNBwUm4KJqLZYeZNuooIF9CbHFy5Kg387FzUkyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MWjfyGGtmn2007wwzAkSoLhuIKAsj0WMWTYrj9pdK04=;
	b=lylza8NVC0YOepfzkxQHDoJJgRBskUISNT7eK7VI2hnPHP06yR55or8SMBP93Q2CsN3C
	 WvY59l8bRIMffd9tIEg1mMFr+btAGdo1PwY7486He0IMg53KBoQChKa0ng1SmScKxft9q
	 HT5QnPNKvWC8qXGPk8uLTMUEFc4PXsS/I9+j6woYTCI8Sp7xAp7jxoCrUHvbMUg+IXAbz
	 2mapxpdgluxxsu2GeX71GxayHsm9nRlOKLkVuO12molZGW1vUFfmibYSi6TlCARKVgXAU
	 yozZqbwPNZBnbZYumkRlda3a55bilSW6jQ5rJV06jhoBEgNUTZrGRBKcbjzMUoLs5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HabKVXXC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF30606A6AC
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HabKVXXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A921F000E7;
	Mon, 28 Dec 2026 11:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456298;
	bh=MWjfyGGtmn2007wwzAkSoLhuIKAsj0WMWTYrj9pdK04=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HabKVXXCeWIbGirScGjSx1qr2co1Dk2U//3fmyW/y2QzhI9k8GT7oLzLQ4u47/Dhy
	 JVRyK1gL7OzVy6H+LBOlKehNK28GTlVUYaeTGT/fZxxo5FqBaz8X394bv6bFxRJ8w8
	 h20TWZQmnyppy4O1bwhvz/PNnDrMT2qU/nnvm3+1YCKw1+yaj8WjAptRowhmpyn6Mq
	 hpJnNl0Ed6hvIWW62j1w0tQIJ53DuxV0zr2Pxvnyk/bTV66D0IabS7GRj1h2qQ54bl
	 lz/+Lc3/8cDXwmf+flUsHx+M//u68csfE2rHThxkb2j/x0viNtqW3U4WEFCVKqKUlI
	 0MQ4J8pj+xqUQ==
Message-ID: <sashiko-outbox-290282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/25] crypto: sa2ul - calculate DMA metadata length
 from the command label
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-19-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-19-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:11:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] crypto: sa2ul: dead type and mdata_size fields left in struct
  sa_req
- [Low] crypto: sa2ul: SA_MAX_CMDL_WORDS exceeds DMA PSdata capacity
--

commit f92b51ce96a7389503d164f4619efacacdcd37f2
Author: Manorit Chawdhry <m-chawdhry@ti.com>

crypto: sa2ul - calculate DMA metadata length from the command label

This commit removes the request type/subtype trailer appended after the
command label, calculates the DMA metadata length from the EPIB, header
word, and actual command-label size, updates the 3DES CBC IV index, and
increases SA_MAX_CMDL_WORDS to 24.

> diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
> index e479c499074b7..2bd1251f2337f 100644
> --- a/drivers/crypto/sa2ul.c
> +++ b/drivers/crypto/sa2ul.c

[ ... ]

> @@ -1197,9 +1189,9 @@ static int sa_run(struct sa_req *req)
>  	 */
>  	mdptr =3D (u32 *)dmaengine_desc_get_metadata_ptr(tx_out, &pl, &ml);
> =20
> -	sa_prepare_tx_desc(mdptr, (sa_ctx->cmdl_size + (SA_PSDATA_CTX_WORDS *
> -				   sizeof(u32))), cmdl, sizeof(sa_ctx->epib),
> -			   sa_ctx->epib);
> +	req->mdata_size =3D sa_prepare_tx_desc(mdptr, cmdl_size,
> +					     cmdl, sizeof(sa_ctx->epib),
> +					     sa_ctx->epib);
> =20
>  	dmaengine_desc_set_metadata_len(tx_out, req->mdata_size);

[Severity: Low]
Can type and mdata_size now be removed from struct sa_req?

With the trailer removed in sa_run(), nothing reads req->type, yet
sa_cipher_run(), sa_sha_run(), and sa_aead_run() still assign it.

Callers also no longer set sa_req.mdata_size, and sa_run() only uses it
to pass the return value of sa_prepare_tx_desc() to
dmaengine_desc_set_metadata_len(), so a local variable suffices.

[ ... ]

> diff --git a/drivers/crypto/sa2ul.h b/drivers/crypto/sa2ul.h
> index c2c51b441a197..55efe63a13bb2 100644
> --- a/drivers/crypto/sa2ul.h
> +++ b/drivers/crypto/sa2ul.h

[ ... ]

> @@ -215,16 +202,8 @@ struct sa_cmdl_upd_info {
>  	struct sa_cmdl_param_info	auth_offset;
>  };
> =20
> -/*
> - * Number of 32bit words appended after the command label
> - * in PSDATA to identify the crypto request context.
> - * word-0: Request type
> - * word-1: pointer to request
> - */
> -#define SA_PSDATA_CTX_WORDS 4
> -
>  /* Maximum size of Command label in 32 words */
> -#define SA_MAX_CMDL_WORDS (SA_DMA_NUM_PS_WORDS - SA_PSDATA_CTX_WORDS)
> +#define SA_MAX_CMDL_WORDS 24

[Severity: Low]
Does raising SA_MAX_CMDL_WORDS to 24 exceed the K3 UDMA PSdata capacity?

TI K3 SA2UL PSI-L endpoints configure 16 bytes of EPIB and 64 bytes of
PSdata (80 bytes total metadata).  Because sa_prepare_tx_desc() writes
16 bytes of EPIB and a 4-byte header word before the command label, only
60 bytes (15 words) remain; SA_CMDL_MAX_SIZE_BYTES is also 80 bytes.

The setkey/setup paths bound cmdl_len by SA_MAX_CMDL_WORDS, so a label
over 60 bytes would overflow the metadata buffer and make
udma_set_metadata_len() return -EINVAL.  Current algorithms emit at most
32 bytes, so the overflow is latent, while cmdl storage doubles now.

In addition, sa_run() does not check IS_ERR(mdptr) or verify that the
metadata fits within ml before writing mdptr, and it ignores the return
value of dmaengine_desc_set_metadata_len().

Keeping SA_MAX_CMDL_WORDS at most 15 and validating mdptr, ml, and the
return value of dmaengine_desc_set_metadata_len() in sa_run() would
avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D19
