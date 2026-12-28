Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456357;
	b=r5uxePI0wVDw5IKRa8Rvgjm6g1LMmIC/nR9++uQ6v0ieod0yub1y8ukMQaA1iBaga3rU
	 ZPYOywfzEDgT7NMLjz7eBNKzO/Boc34r9k0Gp0FNRaCTGxu6221nfBm/yGg0a6E0EMF9m
	 bTUxMVYxVioH8Z6FdwZgKtMo4MbkbqZz44Wi9Z4gmMCR76Iv9b5l6jIUPLBD9SQRhjfvB
	 rM2S5tiEHwkFA1J1Iq5t4YFnWap5uHhRHy3feFDsMsjl2AQjoj5IGcTD8x+Qc2YV5U5+h
	 +FHLbsPSsN23ta0cFxXlM8rOvdO+ThafZ8g3M7T5i6Nf5FHWeiUNU6Dned0AWg8VoGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1dmtPde7ewwyalvRlm96gCFndYNltvIE7YumkI4Sf7Q=;
	b=vYyXhzC+1lbPzY0jSSuzs7m30YglxtmE2f6PNiWPiY+GfaVZyp2KQYwbJ6wz2mc0pMmT
	 loPijXbTT7pzNyn3hVF0cgGpZC3pN7NaNtfz7sRfI/Ig8NHyT/qaWAFahvaZsUF0JszFK
	 lL4f3pwYI2Olg+lkjQ2Tg6dv09kyarJNMX2Fd8rYUcXezCQYq9ijqBg1gMiq4xzMwNhft
	 kUo6hXGLLOTPoOh/ss79D9qENXHVLKM8/03xsEOE8Zl2qIJOl80gfLKTtwP1WiPfJwy7h
	 HaISL57q70MxoUHRd8QC5Q+XLMAuOIO1xUgnW8jbLlkyd1+bkrg/DDsfat96VKOtnag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9QsEFD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835D9606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9QsEFD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7181F000D9;
	Mon, 28 Dec 2026 11:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456357;
	bh=1dmtPde7ewwyalvRlm96gCFndYNltvIE7YumkI4Sf7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C9QsEFD329n1ulnBEc/ZGMHzFO8j5sQxTcadeQXpGcLteaRV+OmES8B81X/QDyLYB
	 DkzXE+49nCPm4TeVRNTEuIw7RH4d7+oP1D4dxK8oc18bBv7ipYW9CK7qOlLhgT1HdZ
	 A5v9/XGs7/M5YGJ7D5xghoON48PCfPUw5k2oYTuap4SxleiLhyOXXJV6v6hOxBUibT
	 CKfaD6LAOtPBK4JNidB7ZMONs93POiv/+oRK2xSnMMC2vfyGQS3SkSee9PKbyk9Qq7
	 BiDoDadx4DZB1gkqEechIyn4vgW8qn/9vccLyq4/6qNGKDauHUuc9GIn5LenlV93ny
	 WXH4uYxRKiNZA==
Message-ID: <sashiko-outbox-290287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 20/25] crypto: sa2ul - correct scatterlist DMA
 ownership transitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manorit Chawdhry" <m-chawdhry@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, Keerthy <j-keerthy@ti.com>, "Colin Ian
 King" <colin.i.king@gmail.com>
Cc: "Andrew Davis" <afd@ti.com>, "Pratham T" <t-pratham@ti.com>, "Kamlesh
 Gurudasani" <kamlesh@ti.com>, "Udit Kumar" <u-kumar1@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261228-b4-upstream-sa2ul-cleanup-v3-20-851e10a43d67@ti.com>
References: <20261228-b4-upstream-sa2ul-cleanup-v3-0-851e10a43d67@ti.com>
 <20261228-b4-upstream-sa2ul-cleanup-v3-20-851e10a43d67@ti.com>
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
Date: Mon, 28 Dec 2026 11:12:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: sa2ul: sa_sync_from_device() uses u32 for DMA direction
--

commit 7ff4ca63a30ae90d938af494c2cc7eb1f0908ed8
Author: Manorit Chawdhry <m-chawdhry@ti.com>

crypto: sa2ul - correct scatterlist DMA ownership transitions

This commit updates scatterlist DMA sync calls in sa2ul to use each
mapping's recorded direction and skips implicit CPU sync on unmap.

> diff --git a/drivers/crypto/sa2ul.c b/drivers/crypto/sa2ul.c
> index 2bd1251f2337f..4be2c5339f357 100644
> --- a/drivers/crypto/sa2ul.c
> +++ b/drivers/crypto/sa2ul.c
> @@ -923,13 +923,17 @@ static int sa_3des_ecb_setkey(struct crypto_skciphe=
r *tfm, const u8 *key,
>  static void sa_sync_from_device(struct sa_rx_data *rxd)
>  {
>  	struct sg_table *sgt;
> +	u32 dir;
> =20
> -	if (rxd->mapped_sg[0].dir =3D=3D DMA_BIDIRECTIONAL)
> +	if (rxd->mapped_sg[0].dir =3D=3D DMA_BIDIRECTIONAL) {
>  		sgt =3D &rxd->mapped_sg[0].sgt;
> -	else
> +		dir =3D rxd->mapped_sg[0].dir;
> +	} else {
>  		sgt =3D &rxd->mapped_sg[1].sgt;
> +		dir =3D rxd->mapped_sg[1].dir;
> +	}
> =20
> -	dma_sync_sgtable_for_cpu(rxd->ddev, sgt, DMA_FROM_DEVICE);
> +	dma_sync_sgtable_for_cpu(rxd->ddev, sgt, dir);
>  }

[Severity: Low]
Should dir be declared as enum dma_data_direction instead of u32?  Both
struct sa_mapped_sg.dir and dma_sync_sgtable_for_cpu() use
enum dma_data_direction, and passing a u32 weakens enum type checking
with -Wenum-conversion and static analyzers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-upstrea=
m-sa2ul-cleanup-v3-0-851e10a43d67@ti.com?part=3D20
