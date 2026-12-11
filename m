Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986339;
	b=biu49MKCghJFetL8UAxA2SBpfxPZ0d4T/+qa9aqWuFqfY7YycpIxEvgDNMJdHzGEfpsi
	 jJ2O4lH9wa0jtYNZvd6NPKba5UrpcgfIECNDzJuEMyL0pjil8N5TJmdWMceBr/faNMXpY
	 6EJaA6TJM1i00XztyeE2OtjY5rGBeoJUG8WzEWfEoXycdplXrCCRKc/XA6anbWp3+8rDo
	 /nVF8i1JWsmzB6n7x4DIrASKIaQOhRY8wKKScirWmuG8kxFQpbn5gYiyaPcDGeCyXU1j7
	 n6xdZzuCIj11uqNn/I9y4xwjy8IFK18cGvtBTgFstlR/nYxeM9cFE06MhwKij3BwG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lkLIBOvodSEpGpUvBBSArzY377bdARuVeuNEPQpN1WA=;
	b=PLJ22srzVc/P1GtRFsxW7efG+0vBhd3tUaUPpR7KNR3jQwr79WZWbYDan1cen0qmzimt
	 mvXTldXJOf0Xa794aJ6c76m8cdvGHB/Fav/pSQZFfa774CvnWYt+/X785pagbKIde1n1O
	 vObZznP7UO5lTRX4f8CkyEgg7hcevfTaE7dzWmjRVWIiqvQqcLyepMICUHZUfw/nBFszs
	 jCt2nQOiubPYzfRcs79KbvIXNBsxOu3lOWagbfFZTEs/7S0fTmsz+puuwQOnOwSXKqiLo
	 7piNOAcmetAlgHfbcsDx8ps1AwVKfJq/XayEV+w9uiYz6yoJTRznGSMoa4u/dh3ip+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgidGOa7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97289606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 10:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgidGOa7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE1D1F00A04;
	Fri, 11 Dec 2026 10:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986339;
	bh=lkLIBOvodSEpGpUvBBSArzY377bdARuVeuNEPQpN1WA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SgidGOa7m5FK+FhRVhWJ3ussmFlrR7IOGfsrh3A10pH4/0PG7XOrkxm0vWj65t8j5
	 nxxJkSpfhopSDiG7vBNX9R1bV4KImOAfZCD1yikAVf3Ac4+JzyMFo5GnVLsMSLOX0W
	 LK8zjIGQnd0EXt26D0QG0jvxW7AwFdSccDpAaS2Bg/OZAnl5SBtRGAuc8O7ki4RdSg
	 OCv7eKQxoE2Y8naSQkW9aRXVzQbqXgks++BuvKQ3QBhEVoWi7aNgX5eMQIepTIByH8
	 DOpcrR/ycf1sdPUBKxaYqxwdnO83X/m1MmInSBmK1NxtlnDlKgYwT2E55O/+4/Pklh
	 DEzESV5cuifkA==
Message-ID: <sashiko-outbox-263171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] crypto: dh - add shared DH public key range
 check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "Giovanni Cabiddu" <giovanni.cabiddu@intel.com>, "Zhiqi Song" <songzhiqi1@huawei.com>, "Longfang
 Liu" <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org
In-Reply-To: <20261211101811.1378827-2-rc4d5a@protonmail.com>
References: <20261211101811.1378827-1-rc4d5a@protonmail.com>
 <20261211101811.1378827-2-rc4d5a@protonmail.com>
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
Date: Fri, 11 Dec 2026 10:52:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] crypto: include/crypto/dh.h missing linux/types.h for bool and
  u8
- [Low] crypto: dh: crypto_dh_pubkey_in_range() takes p_minus_1 instead
  of p
--

commit 2e2c4377380ca1c44af303e2ae5a4bf8ebf73744
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: dh - add shared DH public key range check

This commit adds and exports crypto_dh_pubkey_in_range() to check that a
raw big-endian DH public value lies in [2, p - 2], requiring callers to
pass precomputed p - 1.

> diff --git a/crypto/dh_helper.c b/crypto/dh_helper.c
> index 2d499879328b7..047cfe1667caa 100644
> --- a/crypto/dh_helper.c
> +++ b/crypto/dh_helper.c
> @@ -91,6 +91,38 @@ int __crypto_dh_decode_key(const char *buf, unsigned i=
nt len, struct dh *params)
>  	return 0;
>  }
> =20
[ ... ]
> +bool crypto_dh_pubkey_in_range(const u8 *y, const u8 *p_minus_1,
> +			       unsigned int p_size)
> +{
[ ... ]
> +	return memcmp(y, p_minus_1, p_size) < 0;
> +}
> +EXPORT_SYMBOL_GPL(crypto_dh_pubkey_in_range);

[Severity: Low]
Should crypto_dh_pubkey_in_range() take p directly instead of p_minus_1?

None of the in-tree DH backends store p - 1: crypto/dh.c operates on MPI
and does not use this helper, while both QAT (qat_dh_set_params()) and
HPRE (hpre_dh_set_params()) store raw big-endian p.

Because of this signature, commit "crypto: qat - fix missing DH public key
validation" and commit "crypto: hisilicon/hpre - fix missing DH/ECDH public
key validation" both duplicate the same per-request kmemdup() and
byte-by-byte decrement loop just to compute p - 1 and immediately free it.

Accepting p directly lets this helper check y <=3D p - 2 in one pass with no
heap allocation by comparing bytes from the most significant end and
handling the borrow case in place, removing the duplicated decrement loop
and per-request kmemdup() from both drivers.

[ ... ]

> diff --git a/include/crypto/dh.h b/include/crypto/dh.h
> index 7b863e911cb44..2c33ee90fe79c 100644
> --- a/include/crypto/dh.h
> +++ b/include/crypto/dh.h
> @@ -95,4 +95,26 @@ int crypto_dh_decode_key(const char *buf, unsigned int=
 len, struct dh *params);
>  int __crypto_dh_decode_key(const char *buf, unsigned int len,
>  			   struct dh *params);
> =20
[ ... ]
> +bool crypto_dh_pubkey_in_range(const u8 *y, const u8 *p_minus_1,
> +			       unsigned int p_size);

[Severity: Low]
Does include/crypto/dh.h need #include <linux/types.h> for bool and u8?

Before this commit, include/crypto/dh.h had no #include directives and used
only built-in C types.  Adding bool and u8 breaks standalone inclusion
whenever a file includes crypto/dh.h before any header that pulls in
linux/types.h, causing a build failure under -std=3Dgnu11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101811.1378=
827-1-rc4d5a@protonmail.com?part=3D1
