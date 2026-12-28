Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496971;
	b=I/fRpNyCHv1MV6DjuhMTHDvhQWXebN4KprbSo6LHWH3AKPBy1NjP7V7xsLkDszuOwaYi
	 gFFuC4vjwvOo1udKESRZP+zkuYLu5PbhbpWzRVp4KNQiTvMFYpAUlaePqXrEQsswgVlsY
	 1497u16lgyl/IBnonV9QS9n/C4DR/OseVw1j5+4/5/KBdY8TslHxBBHZxWIJ6eNURXlC8
	 i0Ao1CbT1RoPVDup3kyL+scAn41ibh5GJJUzOUi5avrkp96s6DqJ+Q0/c6KKpsIenOTD1
	 Qfp41CjVrZQCaZSxijMdoaR5vL+LMGQPp1EgBjZ3eTYDSbHeoengcwG64k0z5CK9+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sY5jPjOKxHyz/oeOxX8O7kAKMt5ClAJWMvf01TZrAjo=;
	b=CW5bC23ocexL75UTkxUDcYfR6F0gLIhYekFNhKyp5bvzTKYdcjO/oOYVuwPeaZhn3M4s
	 Adb9yCEkmmc7Wa6AdORTfhKCRnRRuRgexGthL2Ezs9CJQSTi/BRVIzHRqdf8iBmoAK9k4
	 jznc4qNYEg9bD0gELF9OwPkhcNsuXQmrgwXvAIdEJcA7+oyutSjWc7gEfNnpbKdtBUDU4
	 kaxyVx+NwFfRobwMS2puCkqZN7Jie8KXyqgvFgAXqqQEjIU9kPwJyxBCQUmQrbmEyEp2n
	 pe/KF5DkQO/+hXhuxIKgM1RDNcVHtR5KvIr9Exh9UCYLCKzqpaL6cy3CpKP0LWBmPJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5u4t76s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BEC606A31F;
	Mon, 28 Dec 2026 22:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5u4t76s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67741F000D9;
	Mon, 28 Dec 2026 22:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496971;
	bh=sY5jPjOKxHyz/oeOxX8O7kAKMt5ClAJWMvf01TZrAjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U5u4t76sTr38Is6wavZqSOW00THb5hvgFOdCg15iNBPizgPb7JrDcU1yXlr6T4A/U
	 YDAdTUW/IayuVMarOS+MgSt02v14PaDbFziL6Wz0Uh1BtDO9tljfLPhNFvUBMPg/mo
	 bB9g90k3z2t6qSDOCutaXcZwiYRfeleoFBXMuLa7vycsDblQyL1J0qQ/qrfBObpgt7
	 9ytn6+VcBOgDtGCrSXq8ujctMxEkq6cjH9zNGZ1jByArls379IpY0qIDp5MfdV1dwl
	 0wi7CmBvFgboYM/j/Yvs0i+ecyNSEEbOVuB2RnJMKAtHYD/+S3ruTU6gMmEgTUjQJE
	 1VCQyJX1Qgm6g==
Message-ID: <sashiko-outbox-290911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/40] crypto: arm64/ghash-ce - Use 32-bit register for
 'int rounds'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org,
 =?utf-8?b?QnJlbm8gTGVpdMOjbw==?= <leitao@debian.org>, "Nayna Jain" <nayna@linux.ibm.com>, "Paulo
 Flabiano Smorigo" <pfsmorigo@gmail.com>, "Harald Freudenberger" <freude@linux.ibm.com>, "Holger
 Dengler" <dengler@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-10-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-10-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:29:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: arm64/ghash-ce: missing Fixes trailer for AAPCS64 rounds
  bug fix
--

commit 21626c9822bc8ef9618f871a2cfe2b7fe50f8503
Author: Eric Biggers <ebiggers@kernel.org>

> crypto: arm64/ghash-ce - Use 32-bit register for 'int rounds'
>
> Per AAPCS64, the upper 32 bits of registers holding 32-bit integer
> arguments are unspecified.  Zero-extend 'int rounds' in load_round_keys
> rather than relying on the upper 32 bits of x7 being zero, and use w7
> consistently in enc_block and pmull_gcm_enc_4x.
>
> In practice, this bug was very unlikely to be hit with the existing
> callers in ghash-ce-glue.c.  On arm64, 32-bit loads zero the upper 32
> bits of the destination register.  'rounds' is always loaded directly
> from the u32 field ctx->aes_key.nrounds, with no adjacent field accessed
> that a compiler might coalesce into a 64-bit load.  Still, the assembly
> should comply with the ABI.
>
> 'bytes' has the same bug.  A later commit will fix that separately.
>
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

[Severity: Low]
This fixes a bug in how 'int rounds' is consumed in the 4-way interleave
GCM routines.  Should this include:

  Fixes: 11031c0d7d6e ("crypto: arm64/gcm-ce - implement 4 way interleave")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D9
