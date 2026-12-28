Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496993;
	b=YdNCcpXU+xfUsfMWdh0e1iVZ6mFf5R2aejb9UwUeHLmk/gnNPf98S7NHihAX9jOvx60u
	 loUVi5Khz9aS6Asw81nUuFzgAMeX//kR+FOPvsQbMpC5wMQiIWuk3KGvoBuqD/GQ/EYn5
	 9NwkHv3WsCYgxqcY8En5PsPtHFPEV12yyGgoJPzMXTeiTvPDxOXjdLixJVQLnohemCQX6
	 DhtYGdobNE9tgNWruMDkHbvhhOuyytmBgI0X6kVPm9RXag54K8Ip5TajCP4V89FF4YD59
	 gnHZdaRe8Uc/9tYLDKg9LudKubfztDrX9RJJWt5Z+7iVIQbx2LORhBUJ25xqAbVqQzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jUQNTe86HR1dw/RqM9opWp2/JF6HHS72kQKy0HdjWE0=;
	b=t6ffNaYDUPtuSiUd8WpwskOLW0VxvrkRHQpEivErzXKpB4EkAv5qUevgWyplYYO5+niu
	 3/FzeBFL5dogKPpYdh9HDL2QdyXjz4RoyNqkeDNDI6kZoqOfEhz3h8+6ZvLqdWmrmBfHe
	 hD275H6icPHtM2EnAUGwaYWfd9LGaE1dKcfOxGS2WGE+VKIKMu9WIWqFI2NCNdRpEKTka
	 RRYx7DpIzPvF5o/qcmgm9vaf0lCxLGuIryCOzXzywub8n1N8CBTzeenaX+mtJ1hu1p/ZO
	 Tf9dR7iTWeIRDxV4Vj/O3VUdRFXSURHTUvjDPT3od3k6TWtywL80c8NGd5BJvIFG4eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1Uig5GB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6D5606A31F;
	Mon, 28 Dec 2026 22:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1Uig5GB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF42E1F000D9;
	Mon, 28 Dec 2026 22:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496992;
	bh=jUQNTe86HR1dw/RqM9opWp2/JF6HHS72kQKy0HdjWE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o1Uig5GBbI0NfkFm5AedGs/Ono4NQCwKWj8QALcD66rU07F4/4JklzFWb0SM9JDP0
	 zpC23y1WTfmm0H0p4w1yWLj4gspTtQQsgM1IApUK48RHSxKQh9v0Oh0Ul3tsJXKU5+
	 Y6HoGUHyQ2Nt1ZFmzZ4/7A8yXsyX7s3ViWDW+4CRSgsID7UqwnoLtbkVWaq0+fY88w
	 2O9FHQsp3IliVcypstCpmiE4qSBAU9u7Gy9Z2+YQhzL+mzmW9CYRFXAJ92y1qLVcgu
	 aBR6LWKW+QlSCjBbGhWl2WPOQ2Fz9uMF5BUe5hZXQe4cnbn0qa7jTJd38FK0ffmJDG
	 QysUFWbiWGPtQ==
Message-ID: <sashiko-outbox-290914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/40] crypto: arm64/aes-neonbs - Use 32-bit registers
 for 'int rounds'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org
Cc: "Ard Biesheuvel" <ardb@kernel.org>, "Jason A . Donenfeld" <Jason@zx2c4.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, linux-s390@vger.kernel.org,
 =?utf-8?b?QnJlbm8gTGVpdMOjbw==?= <leitao@debian.org>, "Nayna Jain" <nayna@linux.ibm.com>, "Paulo
 Flabiano Smorigo" <pfsmorigo@gmail.com>, "Harald Freudenberger" <freude@linux.ibm.com>, "Holger
 Dengler" <dengler@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261228222145.1157409-9-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261228222145.1157409-9-ebiggers@kernel.org>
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
Date: Mon, 28 Dec 2026 22:29:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: arm64/aes-neonbs: missing Fixes trailer for int rounds
  ABI fix
--

commit b93340876ff41aa25b16131de7c2625621f5a69e
Author: Eric Biggers <ebiggers@kernel.org>

> crypto: arm64/aes-neonbs - Use 32-bit registers for 'int rounds'
>
> Per AAPCS64, the upper 32 bits of registers holding 32-bit integer
> arguments are unspecified.  Use 32-bit registers when operating on
> 'int rounds' in aes-neonbs-core.S.
>
> In practice, this bug was very unlikely to be hit with the existing
> callers in aes-neonbs-glue.c.  On arm64, 32-bit loads and arithmetic
> instructions zero the upper 32 bits of the destination register.
> 'rounds' is always a small positive 32-bit integer, never narrowed from
> a 64-bit value, and has no adjacent struct field to coalesce into a
> 64-bit load.  Still, the assembly should comply with the ABI.
>
> 'blocks' has the same bug.  Later commits will fix that separately.
>
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>

[Severity: Low]
This fixes an AAPCS64 ABI bug in aes-neonbs-core.S.  Should this include:

  Fixes: 1abee99eafab ("crypto: arm64/aes - reimplement bit-sliced ARM/NEON=
 implementation for arm64")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228222145.1157=
409-1-ebiggers@kernel.org?part=3D8
