Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497799;
	b=hOBoaqwcmmoKhcGs/0MyUAkkGZTogUgym5EXwbwC96UqueGK/Q9tLXPGvH1qzyZ7iRjf
	 4DlGfYkuAN4lk2Q2Y/WK67dHfJ8FjmlX55BZ47LuFAzamfDFqrBHwZeLyy6bwNZKRqGRy
	 R0wnm80FMtZTk+psyh7g26AE3m67v9YIVzXGcswThuf+epfH+6pjyeWp+txNS8v4ngu3G
	 unxehVNAKFDeAh42PW2CkFS5JsIFL0empekQ6VJ0W0DuCAorOjatViE2EaBhEqx8qws2f
	 pKEooX/C6AoIMnZgNE/Ge1pZgy+DCezmn189uF4Tt4JxXqZXnlf3pWpNaVhO8gCpsxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oqOOsTzPR+URf2p10wsEAKkufwuapxKJu9ZoqNEo+qQ=;
	b=jq7Mw38orxTulnFTfZtNem7OePen1c/AbUgzB4GPWRIgU4mczk8cUgAgH26YC9jQQZ/9
	 PJEfbAakfq2ArsAXHSJAJLs1Eh0AzdV3Y2H/oW4P+h0S/e62/k+Kqa7wmlVfxSCUl1FOg
	 EvuM5fH0tFgEL0gCN9fwjMoJNBSIgWEBsG5UkBI+iRduT9ICZq5dApqgiILowed6HdW5z
	 ga29NrF7x/m8UUnD8pPiYIQt9Xt+O109HKssZmh6N6WHLLqf6O5pg/5oOsijvC+RKcZZL
	 6VPE51619+H/0j4Wd+5L2avHll8PdJeTFkUlQdEFoawGIkleGCbWx/Ej78dona/2Www==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENUXM8M9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87229606A31F;
	Mon, 28 Dec 2026 22:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENUXM8M9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E751F000D9;
	Mon, 28 Dec 2026 22:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497799;
	bh=oqOOsTzPR+URf2p10wsEAKkufwuapxKJu9ZoqNEo+qQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ENUXM8M98OVgmRfx6Nb+AzibS1hRqIp3atOZ/1S//bnKre6lAq7LvXuDAHWgNfUpI
	 FiaiwYSTg258yak6jkmHWVx+5f9TP3DavbZeSJx74RIpvYTQgTZ1wbAzck0Sd3pOAr
	 iQmbSdi1m8s5H8441BJBqS9VKBbHXeNl1HG8RLF5s/Gyh14dt3R1PaVMFOXPvHX7LH
	 c7px8J545r5t33JTGcWMI5gK6k4cXoxhvmnJ6Xsc7gIHQqps3vz4XFKTI+yRd6qeCm
	 2Fx8PXnGguyqCFua2rVlchvNCBTatpUZ/wsNFTm1ZYyzyUhufFbLUBY+avMQ4m4Z+m
	 e58iBpmr0bznA==
Message-ID: <sashiko-outbox-290953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 40/40] crypto: aes - Drop obsolete per-architecture
 priority adjustments
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org,
 =?utf-8?b?QnJlbm8gTGVpdMOjbw==?= <leitao@debian.org>, "Nayna Jain" <nayna@linux.ibm.com>, "Paulo
 Flabiano Smorigo" <pfsmorigo@gmail.com>, "Harald Freudenberger" <freude@linux.ibm.com>, "Holger
 Dengler" <dengler@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-41-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-41-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:43:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: aes - unconditional priority 410-520 shadows offload
  drivers
--

commit f5c656fcf3812a753e89890cf77bbec85ef94df4
Author: Eric Biggers <ebiggers@kernel.org>

crypto: aes - Drop obsolete per-architecture priority adjustments

This commit removes the per-architecture IS_ENABLED() checks from
cra_priority in skcipher_algs and aead_algs in crypto/aes.c, assigning
fixed priorities of 410 to 520 to all *-aes-lib algorithms.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 5d45de5fa3389..5f61abe7bd2c1 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -631,13 +631,7 @@ static struct skcipher_alg skcipher_algs[] =3D {
>  	{
>  		.base.cra_name =3D "ecb(aes)",
>  		.base.cra_driver_name =3D "ecb-aes-lib",
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM) ||
> -				      IS_ENABLED(CONFIG_ARM64) ||
> -				      IS_ENABLED(CONFIG_PPC) ||
> -				      IS_ENABLED(CONFIG_RISCV) ||
> -				      IS_ENABLED(CONFIG_S390) ||
> -				      IS_ENABLED(CONFIG_SPARC) ||
> -				      IS_ENABLED(CONFIG_X86)) ? 500 : 110,
> +		.base.cra_priority =3D 500,
>  		.base.cra_blocksize =3D AES_BLOCK_SIZE,
>  		.base.cra_ctxsize =3D sizeof(struct aes_key),
>  		.base.cra_module =3D THIS_MODULE,

[Severity: Medium]
Can setting cra_priority to 410-520 unconditionally across skcipher_algs
and aead_algs shadow hardware and VirtIO crypto offload drivers on
architectures without accelerated AES?

Architectures where CONFIG_CRYPTO_LIB_AES_ARCH is disabled (such as MIPS
and LoongArch) run generic C AES in lib/crypto/aes.c.

Offload drivers like SafeXcel (priority 300) and VirtIO crypto cbc(aes)
(priority 150) previously beat the 110-215 generic priorities.  They are
now shadowed by pure-C *-aes-lib, causing encryption workloads to silently
fall back to software AES.

Gating the elevated priorities on IS_ENABLED(CONFIG_CRYPTO_LIB_AES_ARCH)
would still drop the manual architecture list without advertising generic
C AES above offload drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D40
