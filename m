Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497178;
	b=aszuz/5VqSR50vcYny2NRVwRngrFUit8MNWAPyowLUWD6kpYxKE3CcpCB7c89qfPdgP7
	 nBXUnNOxv4rxM6oe1XRgYdtVMJs+Oa3P54Tg9o1KRUBnvmtAApaOmPcmXg7YOD5Pzp+TB
	 VYTTuT0JjgXcYIGDvQts8KrWicymNwt9MARdKytle2ogiX2yYnLVKZx1X1tkK+KNdsHae
	 CkBngW6W5t0e6pzwimCnhUjG2l2HraoYMdYL2+iFz35WmQPBeHO/qOnnqSKvPiwAE0pvo
	 0B7vxQlrQ7HsgeiRyClMEpB88qwIzLoOBzR6MjdGwVBCA68TAlKrn1dXkVbBDMjnw0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pGhWqYaBkvNfcd7lw3vsf0XhWENiy3v/oJqpW4QdnqQ=;
	b=soKINZq9hWTyT5I7hYGTzaAUU2AsWDVWH0m1tmbj0GbUWlwlQu1iQLJ5kO+wDOz2ux7p
	 ZzQ/CZlzWG7ILSaX2EeCOggS3onXLseECW1l5fWHJ5hAcGXjH2Vqp7K/7c4m2cXpi7jea
	 GjYbr9aVZ9XSDssDpQSItyp/80iZtn+GghtHRvL0HnBV587PiKhcRtFDbL1QtxJBEaJnS
	 U1ZuzGzbLuifQc8rzkdKc1j3GY8IWpeicbDJ0L+bqrVLRn/XsfFG6XYwaxh0jm5fnLDLw
	 qh/EvB1BH5IDdBG3yNetWAAz7gAQ9UHimXeaIzcZKYU0p42f6Z32VkdHpQPyHw8uKNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAwdjlRZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5C1606A335;
	Mon, 28 Dec 2026 22:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAwdjlRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61281F000D9;
	Mon, 28 Dec 2026 22:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497178;
	bh=pGhWqYaBkvNfcd7lw3vsf0XhWENiy3v/oJqpW4QdnqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gAwdjlRZEEhxb2nleTyZkkOQwUi/tv1gmtqdKC7Jst8gebDNQ4SzgzUEORjkOgi/q
	 5lwdrSPV6svhunr/2RCZhJz9DINblnhgxrq5FJOGqU958cf58V5Z2ZzmwYxieBm5B/
	 JVJyXYiJcEGJ1fjdnRGm2YDPLvRJ7/3L+LIKPjDe2fs+sL/VPyvjX1KfsKWKPSNZ41
	 vc/xlerGa3ZhASPviOrcukbYk8rI42R+4uzPyfxBevgV8NqpcFaECFp/WZGdFNwYD1
	 Dx8wsjoQIH1ox91sZg0eQee9cFQEtoc5RyZ1AdnPnBagVd0QZ5ouF0MoV2z1cneOec
	 CtIIaOtjkPfLA==
Message-ID: <sashiko-outbox-290925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/40] lib/crypto: arm64/aes-xts: Migrate optimized code
 into library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org,
 =?utf-8?b?QnJlbm8gTGVpdMOjbw==?= <leitao@debian.org>, "Nayna Jain" <nayna@linux.ibm.com>, "Paulo
 Flabiano Smorigo" <pfsmorigo@gmail.com>, "Harald Freudenberger" <freude@linux.ibm.com>, "Holger
 Dengler" <dengler@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-16-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-16-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:32:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64/crypto: missing transitional Kconfig symbols for
  removed AES options
--

commit 950c62532abbeb2e11429f18e3ae6ac52094cd77
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm64/aes-xts: Migrate optimized code into library

This commit migrates the arm64 CE, NEON, and bit-sliced NEON AES-XTS
implementations into lib/crypto/ and removes the now-empty aes-ce-blk,
aes-neon-blk, and aes-neon-bs modules along with their Kconfig options.

> diff --git a/arch/arm64/crypto/Kconfig b/arch/arm64/crypto/Kconfig
> index 207caaad7d1ac..0776ad8e1388d 100644
> --- a/arch/arm64/crypto/Kconfig
> +++ b/arch/arm64/crypto/Kconfig
> @@ -14,60 +14,6 @@ config CRYPTO_GHASH_ARM64_CE
>  	  Architecture: arm64 using:
>  	  - ARMv8 Crypto Extensions
> =20
> -config CRYPTO_AES_ARM64_CE_BLK
> -	tristate "Ciphers: AES, modes: ECB/CBC/CTR/XTS (ARMv8 Crypto Extensions=
)"
[ ... ]
> -config CRYPTO_AES_ARM64_NEON_BLK
> -	tristate "Ciphers: AES, modes: ECB/CBC/CTR/XTS (NEON)"
[ ... ]
> -config CRYPTO_AES_ARM64_BS
> -	tristate "Ciphers: AES, modes: ECB/CBC/CTR/XCTR/XTS modes (bit-sliced N=
EON)"

[Severity: Medium]
Should CRYPTO_AES_ARM64_CE_BLK, CRYPTO_AES_ARM64_NEON_BLK, and
CRYPTO_AES_ARM64_BS be kept as transitional Kconfig symbols?

Existing arm64 .config files (including ones based on the prior arm64
defconfig) that enable one of these options with DM_CRYPT will silently
lose xts(aes) on make olddefconfig, as DM_CRYPT does not select CRYPTO_AES
or CRYPTO_XTS.  This can stop LUKS/dm-crypt root filesystems from mounting.

Commit 26b08a558ca5 ("crypto: x86/aesni-intel - Remove empty module") kept
CRYPTO_AES_NI_INTEL as a transitional symbol in crypto/Kconfig selecting
CRYPTO_AES and CRYPTO_XTS on CRYPTO for the same reason.  Adding matching
transitional entries for these three arm64 options would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D15
