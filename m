Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798497347;
	b=YPHzppU16+QM9SplNLSNDHEB2xyv3y7gw0GMn9SeHKDLeZafAX55Xd/KR6t9jtT+U8P2
	 AMaeUwctjTXh8w3k7mQjZzv3GEVXIDL3ypsrFxpx61ElIt43QKp/R7uk0//LTmyBwinV+
	 Bn/YCYIfGf8uANRQqjfudaBhssYunabxNvjBC3l9NyTW1wT6W3MkuahX+pUdwVHL3ONnq
	 hbDwOklBmWgmeqJ1klEJx2lj3++XaeNlE98sGAl1iBxe++w4oIOFqrFnL+mNE8cwMFzqY
	 aEcnHIZu7TXAmLbbm/ijaBRV+ov/T9K0fdgXQlkj2dS0M07LsVfdfMMzc+qXbiqq0GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=22xeLEVKSwgSBWx3406qoxDUDXadp/qelRQBRGebiwU=;
	b=LRzBdAJaFN5pQP9euD/MTmkqPbhx1F0oaUf+M36FCjybBbsLOMYb/pdXOMxF7j7Jh5WV
	 lfEKtSpzzQfvBWltk/PjvHVcNPLySZ+9RkfToEiaotZpEdUnSt/eftOgFcwKEtSgt0fv1
	 YiqugJjbBAYQ7YGfdc65WtsVYFbPGDHYfZ9VvWn8yO9R+8zPxW6uySMghn8JrldWbUtvM
	 16wnsTNDfo2CcODKs+ztReSs/MThw0MBcO+KhdAREzF+M9BS2yWokiO7SBx/4vNy60blB
	 /mbyTFk/zDC2oa3iSDvDwQFwAUByLTFXUZD+6psam4v0W01In/0RRy699VpMn4gbSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACgVSzCT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B01606A31F;
	Mon, 28 Dec 2026 22:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACgVSzCT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F2E51F000D9;
	Mon, 28 Dec 2026 22:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798497347;
	bh=22xeLEVKSwgSBWx3406qoxDUDXadp/qelRQBRGebiwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ACgVSzCT6iFlcxNxhb0J1GQI3BQGxKHrcdkQNQuyuzjU1ccDQJl6O+OxcZsjb8MAa
	 Zt7w5XL0Sp0Dt5fnC45ChnWy41KETZ/uUzuvLsN/Vzv2hW6YkGhXc+WAnqzvg0IzPV
	 IdkVlpP/nNPrx7kINkd8CIy2/q6fgLEqWOYaEFqlQIPn7tYZLJgU6iCTypVvqA2x5i
	 yIwjGR6yGDhNUNhyzfN3uJ1AtEQTlcv9oNVwYfyQft2h8I4GsHVNMFZS+8u2f90jI3
	 4y3iBbI5Z+Azptix/V6vflshVqex2asVtYKPUEozMlnirH9XyPBKw7UHRkKjUwaJmH
	 sPL9pVI9qhh+w==
Message-ID: <sashiko-outbox-290933@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/40] lib/crypto: arm64/aes-ccm: Migrate optimized code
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
In-Reply-To: <20261228222145.1157409-17-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-17-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:35:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crypto: arm64 ccm-aes-lib priority 410 shadows hardware
  offload drivers
--

commit 811001c92228b9ac30c5cd8b5e334bc2f3359140
Author: Eric Biggers <ebiggers@kernel.org>

lib/crypto: arm64/aes-ccm: Migrate optimized code into library

This commit moves the arm64 ARMv8 Crypto Extensions AES-CCM implementation
into lib/crypto/arm64/, removes the standalone aes-ce-ccm module, and
re-enables ccm-aes-lib in crypto/aes.c on arm64.

> diff --git a/crypto/aes.c b/crypto/aes.c
> index 5ca03c3ec9208..da6749e51ffed 100644
> --- a/crypto/aes.c
> +++ b/crypto/aes.c
> @@ -1262,7 +1262,6 @@ static struct aead_alg aead_algs[] =3D {
>  	 */
>  #if IS_ENABLED(CONFIG_CRYPTO_CCM) && \
>  	!(IS_ENABLED(CONFIG_ARM) || \
> -	  IS_ENABLED(CONFIG_ARM64) || \
>  	  IS_ENABLED(CONFIG_PPC) || \
>  	  IS_ENABLED(CONFIG_S390))
>  	{
> @@ -1272,7 +1271,8 @@ static struct aead_alg aead_algs[] =3D {
>  		 * 10 above ccm_base(ctr-aes-lib,cbcmac-aes-lib), which averages
>  		 * ctr-aes-lib (500 or 110) and cbcmac-aes-lib (300).
>  		 */
> -		.base.cra_priority =3D (IS_ENABLED(CONFIG_RISCV) ||
> +		.base.cra_priority =3D (IS_ENABLED(CONFIG_ARM64) ||
> +				      IS_ENABLED(CONFIG_RISCV) ||
>  				      IS_ENABLED(CONFIG_SPARC) ||
>  				      IS_ENABLED(CONFIG_X86)) ? 410 : 215,
>  		.base.cra_blocksize =3D 1,

[Severity: Medium]
Does giving ccm-aes-lib a static cra_priority of 410 on arm64 shadow
hardware offload drivers, especially on CPUs without ARMv8 AES Crypto
Extensions?

Previously, ccm-aes-ce registered at priority 300 and only when
cpu_have_named_feature(AES) was true.  Now ccm-aes-lib unconditionally
uses priority 410 on arm64, even when have_aes is disabled and
aes_ccm_{en,de}crypt_update_arch() fall back to two-pass NEON or generic C.

Because crypto_alg_mod_lookup() picks the highest-priority registered
ccm(aes) driver, this silently overrides arm64 hardware offload drivers
with priority <=3D 400 (such as ccree at 400 in arm64 defconfig, or
ccm-aes-dthev2 at 299 on non-CE SoCs) with software fallback execution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D16
