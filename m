Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626936;
	b=NA6hNcYDW7HSAQL/ubYAzAK0HKa1ZNEiiWAGAFFxry1J+u5iz7JF2DrY9Rl2qUlTIG2Z
	 hCo63vp4J76IGqE/z9qjDpAhnVmVuccYkOivpKw59yFUrdyKqd0LnQyFkso2LsHBaUToL
	 krz9chEIYKr+X3V7NzZo9ksIw4wcz1QjC3CNoKQj22GykreF0HqyNpJbNJQADmNtJgjfF
	 9C4wJ058n/wHPnR/AJamd0m4uCg1y+RX/rjCGWkmrsdu6VH255WR5QObVA9dVIfAWFmfR
	 nzRWgupJM535nj0wvhr2WTUz/9juE59mmiV++HVSKT5xNjfWq7w045GTNYEOeMA9efg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hGV3m6WUbfc6n3jLMDcyJ+8e8pHZIZnnvyCwyP1em8Y=;
	b=ABwHcjYCJ3PnlHSChxHFuAz5ooD2uwn1sDC+9VgMJ5zE2Mfk6tdC2+gFEn87tM6ExBqq
	 IqhneFbvzoLC0Vj//t3WnFRIjjmvmnhxwcV8hukCcS1F9Qydm7AiAhqXeyBeM6DcTUQ/h
	 Yh/MWaBEX/xdJGr1n5D1wZ4irpZDaKl5eXm/srUuQTc/ipE0rPhZSADbOULb6fDc5Y5wU
	 r3mgaQ9GUFcjiIRJ4lT5/VPZfbDbEwfvmtfZm4H4JRgK1jAp5qGVJafHYLy2LeKfOuHP6
	 aAC9e3LLoLFkyisyRfhKdoEwB3DBaHrShIlT9keb3Qq695yx8i19Fsqm0vjELuh246A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/P8YN7+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C753606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 07:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/P8YN7+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE04C1F00936;
	Mon,  7 Dec 2026 07:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626936;
	bh=hGV3m6WUbfc6n3jLMDcyJ+8e8pHZIZnnvyCwyP1em8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f/P8YN7+pwYehvCTNO9YIRkx3ckA2aysgYi0chpLX4JY4uNjgKi1F7nbU4BBT2j37
	 tWVMiSCwuPHPf25mNfhumZ39+L4Ak55ArxXhPDilHstOwNjGmMn4brt/a9lg/fTNhm
	 JmmVmkwrPUwxpYADGhNZc0nbRE9L3S44LiJC1v0ccuS5p7cFuvPIEKTwf+yk84OHqA
	 9e0J4muZ4YITe0Ed5Uq3jRJ86Mxx2cwZWpcHQPUgT0woq2ahpFIGLNX2pdV+N0IL/5
	 pumcbW+OrRjr8wyZkQ7TepAmU03+YPRtJCUZWk+W3FKXOBoOY7CZ3zPuEN4U+u29Mx
	 aBlKjIobp6t4Q==
Message-ID: <sashiko-outbox-253439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: cryptd - fix cryptd_aead_queued() return value
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohamad Raizudeen" <raizudeen.kerneldev@gmail.com>, herbert@gondor.apana.org.au, davem@davemloft.net
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261207065540.16376-1-raizudeen.kerneldev@gmail.com>
References: <20261207065540.16376-1-raizudeen.kerneldev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:02:15 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: cryptd: inaccurate commit message and Fixes/stable tags
--

commit e008259bd55c62b39287aa1b6454937d0244ba9b
Author: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>

> crypto: cryptd - fix cryptd_aead_queued() return value
>
> cryptd_aead_queued() subtracts 1 from the refcount to account for the
> caller's reference. If the refcount is zero, this causes an underflow
> and the function incorrectly returns true.
>
> Fix this by removing subtraction and checking whether the refcount is
> greater than 1. This make sure the function returns the correct result,
> even when the refcount is zero.
>
> Fixes: 81760ea6a95a ("crypto: cryptd - Add helpers to check whether a tfm=
 is queued")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>

[Severity: Low]
Is the commit message accurate in describing this as a fix for a
refcount-zero underflow, and are the Fixes and Cc: stable tags warranted?

Any cryptd_aead allocated via cryptd_alloc_aead() initializes ctx->refcnt
to 1, and cryptd_free_aead() frees the tfm as soon as refcnt drops to 0.
Observing refcnt =3D=3D 0 in cryptd_aead_queued() on such a tfm would alrea=
dy
be a use-after-free.

For a tfm allocated directly via crypto_alloc_aead() where ctx->refcnt
stays 0, cryptd_enqueue_request() skips refcount_inc() when refcnt is 0.
In that case refcount_read(&ctx->refcnt) > 1 returns false even when
requests are queued, so it still does not reflect the queued state.

Since this change is a readability cleanup rather than a fix for a
reachable bug, rewording the commit message accordingly and dropping the
Fixes and Cc: stable trailers would avoid unnecessary stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207065540.1637=
6-1-raizudeen.kerneldev@gmail.com?part=3D1
