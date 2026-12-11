Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030504;
	b=XJJR+A27yHRVOh6gL1liC2Xf7giqMkdbzZHiunsOWuhuH/YP1OYlHoL55wmmrqJYXGEU
	 VlLnSAxLSCwWoa3u0P2Uk0MoYhZ8vXsoxUYfWWFoHhrLA7I0gH3a3JLkIp8k1IcPEEUc4
	 pRSNsUe+AzpXhVTYK2Oj591F7evZdsSpzMUOfMEBQHwhE/YiOoQ8yf+Hpz4ubBXXg1F8j
	 UugyP7sTxUPx17YBUZsYeACBEAJesd5lVsoPPiCQuQOUvEi1jG/C6hdg9DW+JTa/t6IPg
	 7eM334BODQKFqFxW8HsnRDtwHRo8MyCFkrGxQQ4mxUbTxsI8DWLM511jEc1HDaJyA1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=09rC0GG0nTbKzob98Fpwii2zaNl4+mV4i0agaTUP/Tc=;
	b=0PX1TMqkZ9rqwfofgYmaimwwnVIvYrdIClqpSOaUBRVKBhDBC/lZOGXGfSyvzIxS61hM
	 mFmLFxhtt6Yy+Ju3jmxMYbUGnO7f3wCnrQUzSB015tuS46XOmKtyhJCtG9XcnsvAvk9o1
	 RzQTbNppqXlwcbwAwlow7ATkL6vQAeW/zISDsfqVoXfvdstvyE1hcRLI5Aw+z2jCKM0iv
	 W4GOYJ5fer+x+If8oJb0c1SZ+LUn/tAmECpspZmYu6JgI1n0cQogU+NwHLXHgZbFRwK5s
	 17JG5/vVd5DnD18m4RlvofYPvAgUWmVHZ5mWI/IZ6bdM54dECZtSVaO5EGqjQpSF/QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akMDU9Wt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C8D606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 23:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akMDU9Wt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 579361F01562;
	Fri, 11 Dec 2026 23:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030503;
	bh=09rC0GG0nTbKzob98Fpwii2zaNl4+mV4i0agaTUP/Tc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=akMDU9Wt063T3ity6UNglXFT8HGh9bxMH1Zs2HlokwlZR8OxS8eabYqp29JHPLorJ
	 Cj0fKk5Ys+/dXxGTTG+pXag4QnMv+W0XUi7T9gEzfps9oV7HD1Lp8pyg8xfD1g6rQu
	 ZC/3iJ0eD/aw60Nh3y32QKzrFO6asdNZ5iyJu7KeinhxD2ASf7IwffL3g1cjWuYfFi
	 MmXRRTSEnanCkPUn0XK8ikAGf9pgND37jAZmUClh1vuSKR26IyFGggJcXW2tswCYe/
	 roqJXlNf4McT4JCjXRACFc52pKVeSp4521hw512pbrL4rrPu6lncXD3ToVQ/xWLt7o
	 5zMr7TqUoQQsg==
Message-ID: <sashiko-outbox-264720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/7] crypto: amcc - fix missing DMA memory barriers
 in descriptor handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "James Hsiao" <jhsiao@amcc.com>, "Christian
 Lamparter" <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261211224859.570943-2-rosenp@gmail.com>
References: <20261211224859.570943-1-rosenp@gmail.com>
 <20261211224859.570943-2-rosenp@gmail.com>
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
Date: Fri, 11 Dec 2026 23:08:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: amcc: missing WRITE_ONCE() on pd_ctl handover in
  crypto4xx_build_pd()
--

commit 41c559c550328fcb5fee2c108f54efb2143eb19f
Author: Rosen Penev <rosenp@gmail.com>

crypto: amcc - fix missing DMA memory barriers in descriptor handling

This commit reorders descriptor submission in crypto4xx_build_pd() to
clear stale pd_ctl state, publish PD_ENTRY_INUSE with smp_store_release()
before setting PD_CTL_HOST_READY, and add DMA memory barriers on the
submission and completion paths.

> diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/c=
rypto4xx_core.c
> index a2ad8cf1d2d52..dd3d946c64c67 100644
> --- a/drivers/crypto/amcc/crypto4xx_core.c
> +++ b/drivers/crypto/amcc/crypto4xx_core.c

[ ... ]

> @@ -871,11 +877,20 @@ int crypto4xx_build_pd(struct crypto_async_request =
*req,
>  		}
>  	}
> =20
> +	pd->pd_ctl_len.w =3D 0x00400000 | (assoclen + datalen);
> +	/* Pairs with smp_load_acquire() in crypto4xx_bh_tasklet_cb(). */
> +	smp_store_release(&pd_uinfo->state,
> +			  PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0));
> +
> +	/*
> +	 * The engine may fetch the descriptor as soon as it sees
> +	 * PD_CTL_HOST_READY, without waiting for the doorbell below, so
> +	 * the descriptor and SA must be visible to it first.
> +	 */
> +	dma_wmb();
>  	pd->pd_ctl.w =3D PD_CTL_HOST_READY |
>  		((crypto_tfm_alg_type(req->tfm) =3D=3D CRYPTO_ALG_TYPE_AEAD) ?
>  			PD_CTL_HASH_FINAL : 0);

[Severity: Medium]
Should this handover write to pd->pd_ctl.w use WRITE_ONCE()?

Both union ce_pd_ctl and struct ce_pd are packed, and big-endian PowerPC
builds do not pass -mno-strict-align.  A plain store lets the compiler
split the 32-bit write, exposing PD_CTL_HOST_READY to the polling engine
before PD_CTL_HASH_FINAL is written and corrupting AEAD hash finalization.

Publishing PD_ENTRY_INUSE ahead of this store also lets
crypto4xx_bh_tasklet_cb() execute READ_ONCE(pd->pd_ctl.w) concurrently
with it, creating an unmarked data race.  Using WRITE_ONCE() here matches
the WRITE_ONCE(pd->pd_ctl.w, 0) clear earlier in crypto4xx_build_pd().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224859.5709=
43-1-rosenp@gmail.com?part=3D1
