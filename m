Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987670;
	b=f7KNTj8WT6tgzwnZ/GPKlzFUsOm/GPu7Z7U2Q4CidJAzxzRKW77eNsFV/uP8u7+uq7FZ
	 aer9qQGvftolcuB9HlN70LS4iNM+Ll46SYfchEtQ0/wJ8mp2iP1AnmJmJzUr4SYwZ3/7d
	 LAtkTx8S5+0f+TY1F4buLdAfB3UXk7cu+WL3HFr1j0w5Jf8LbS4+JBTmf80iAQDi+4dUy
	 o+3HAmIIgsD3Rmg09E5zWIV1u9qX06aAdlE0OyjqNAL6FBlCx/LsNOERP/W7ERfqMYVoi
	 OPxPDXBNK+0N5U6jHNKTvk3dHbcmQwDuY4xhF+6UcxlDK7FmSf3SGbaVkyTDySsMyUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l2c/8ZhLVduB4MQKdM6SNmYx3kkV/yvd8xPrEDcAe8U=;
	b=dqwBeirggCub8Q9wa22PQGgrCHIZZmgwusVXRv+OZrc4dhvHsn1uwDcHdZOnrfcl/zku
	 jjrFf9ZoIO4oZT/D3yHXLPGyfs4kc04LdNKxsPjcdQgjUvv1XP152Zg7csvy+YsXaXqy+
	 H/Dy18qgiQ4El54PPEVfoL+e4/QktZK1Btz0lfhmMncnTdKS6wvm2H+W1L6SNOBkRyhVk
	 3M/WMmtqwf2TUjgBN6WsBH0XPACrGUtXFL38AVmQWdcH3hZkKYb1wEzdeXT5uViAjB+fU
	 08GFiBY6wi+8brkbWbjibkZpAgf4gNJsB29SprQJHvXuIofFF025Zp5sGBhviV7NCzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io5BIwV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24510606A680
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 11:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Io5BIwV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1281F0092B;
	Fri, 11 Dec 2026 11:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987670;
	bh=l2c/8ZhLVduB4MQKdM6SNmYx3kkV/yvd8xPrEDcAe8U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Io5BIwV9WxC5tWesKruDbnrAnjxuNdoKqNSNMrSaoZP1sDR3rNtDECdHUqxtqsu/J
	 wteJmdpASHJRfGe8lOkeSFc5nmwFHAv385A2me64HyZvp/jB29U5ke7K9RIUpX3ibI
	 iw4sqkGwFcK5iyrwOhQsPDN/cT8ET/1I6dcKFMEJ5L/ZWfgs6g6PE6YIRWZJt27uxr
	 kQOzQGrSIYVDRcV9Npvjtu/KTUPp4H+xbzddal0MEO02zsY6PtvnO/a4UJxgSgf7R/
	 FshKo0QQTJpsdYAOPSzSlExPtrZIc3wIDkcgEVpIlqFZLRh295qvHUB2PGC5ScO2rX
	 cVZCpHH8bm7Gg==
Message-ID: <sashiko-outbox-263240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] crypto: hisilicon/hpre - fix missing DH/ECDH
 public key validation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "Zhiqi Song" <songzhiqi1@huawei.com>, "Longfang Liu" <liulongfang@huawei.com>, "David
 S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261211101811.1378827-4-rc4d5a@protonmail.com>
References: <20261211101811.1378827-1-rc4d5a@protonmail.com>
 <20261211101811.1378827-4-rc4d5a@protonmail.com>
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
Date: Fri, 11 Dec 2026 11:14:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: hisilicon/hpre: unratelimited dev_err() on invalid
  peer public keys
- [Low] crypto: hisilicon/hpre: commit message contradicts
  hpre_ecdh_msg_request_set()
--

commit 4011317988f757c4a84ceec594e693282b3bf7b1
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

This commit adds peer public key validation to hpre_dh_compute_value() and
hpre_ecdh_compute_value() before submitting requests to the HPRE hardware
queue.  It checks DH public keys against [2, p-2] using
crypto_dh_pubkey_in_range() and validates ECDH public points with
ecc_is_pubkey_valid_partial().

> - net/bluetooth/smp.c allocates "ecdh-nist-p256" for LE Secure
>   Connections pairing and performs no validation of the remote
>   device's public key before calling compute_shared_secret(); it
>   relies on the crypto_kpp backend. On real HPRE hardware this call
>   fails before reaching that point today, for an unrelated reason:
>   hpre_ecdh_msg_request_set() requires dst_len of 2 * key_sz for
>   compute_shared_secret() as well as generate_public_key(), while
>   compute_ecdh_secret() only ever provides key_sz. That's a
>   pre-existing bug, not something this patch depends on or fixes.

[Severity: Low]
Is this description of hpre_ecdh_msg_request_set() still accurate?  Commit
5184debe075b ("crypto: hisilicon/hpre - fix ECDH compute_shared_secret
dst_len requirement") already updated hpre_ecdh_msg_request_set() to accept
curve_sz for compute_shared_secret(), so net/bluetooth/smp.c already reaches
hpre_ecdh_peer_pubkey_valid() on HPRE hardware.

> diff --git a/drivers/crypto/hisilicon/hpre/hpre_crypto.c b/drivers/crypto=
/hisilicon/hpre/hpre_crypto.c
> index a4e48da463d6a..8d5359a0229a0 100644
> --- a/drivers/crypto/hisilicon/hpre/hpre_crypto.c
> +++ b/drivers/crypto/hisilicon/hpre/hpre_crypto.c

[ ... ]

> @@ -485,6 +529,15 @@ static int hpre_dh_compute_value(struct kpp_request =
*req)
>  		return ret;
> =20
>  	if (req->src) {
> +		gfp_t gfp =3D hpre_req->flags & CRYPTO_TFM_REQ_MAY_SLEEP ?
> +			    GFP_KERNEL : GFP_ATOMIC;
> +
> +		ret =3D hpre_dh_peer_pubkey_valid(ctx, req->src, req->src_len, gfp);
> +		if (unlikely(ret)) {
> +			dev_err(ctx->dev, "invalid peer public key, ret =3D %d!\n", ret);
> +			return ret;
> +		}
> +
>  		ret =3D hpre_hw_data_init(hpre_req, req->src, req->src_len, 1, 1);
>  		if (unlikely(ret))
>  			goto clear_all;

[ ... ]

> @@ -1592,6 +1710,12 @@ static int hpre_ecdh_compute_value(struct kpp_requ=
est *req)
>  	}
> =20
>  	if (req->src) {
> +		ret =3D hpre_ecdh_peer_pubkey_valid(ctx, req->src, req->src_len);
> +		if (unlikely(ret)) {
> +			dev_err(dev, "invalid peer public key, ret =3D %d!\n", ret);
> +			return ret;
> +		}
> +
>  		ret =3D hpre_ecdh_src_data_init(hpre_req, req->src, req->src_len);
>  		if (unlikely(ret)) {
>  			dev_err(dev, "failed to init src data, ret =3D %d!\n", ret);

[Severity: Medium]
Can these unratelimited dev_err() calls allow a remote peer to flood the
kernel log?  An unauthenticated NVMe-oF initiator (via
nvmet_auth_ctrl_sesskey() -> nvme_auth_gen_session_key() ->
crypto_kpp_compute_shared_secret()) can send an invalid DH public key such
as 0 or 1 to emit an error message on every attempt, which can flood syslog
and stall serial consoles.

In hpre_dh_compute_value(), hpre_dh_peer_pubkey_valid() can also return
-ENOMEM from kzalloc() or kmemdup(), which this message misleadingly reports
as an invalid peer public key.

Removing these dev_err() calls or replacing them with dev_dbg() or
dev_err_ratelimited() (as hpre_alg_res_post_hf() uses, without mislabeling
-ENOMEM) would prevent log flooding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101811.1378=
827-1-rc4d5a@protonmail.com?part=3D3
