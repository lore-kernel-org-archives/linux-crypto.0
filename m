Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659150;
	b=3QtDW8+uk8dPmfsdVyw5MpPMVS4+jAIEcI5d7oe+7kUerzli657JriCrKS8iFLUSaBbt
	 8kPHqJV7/8GMeoCN0CEx+Q7RRLmx7Xv0aYiaCanHWi3FtHSWkGOp+lCYBkiu1KeQhSxkN
	 74cS1sUFuB2E86BRU8NEHMtSBMVx5iAB7cgCbgavY41evNpnsDdw7WoqfOjqti6SXkmTh
	 aTkyKCuQbKFrn4CuW+xpH6ztoPfreMNodLbATpQY5pr9NfwRMYNaMu+Ww1uj9zP1AKXum
	 ySOj5zPsaMnzjNJ4lSQ3DTVL3dueDuD0RMXswdGZdzYc2MzHsesJFgicN5VVPHZm0Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ygFBsVV/qPxNC/f7OvJ8OMjGorzai6WbEw63yrYLTAE=;
	b=LYImV+dAngragWHTaDcnSS9nNh6cY2ccwxK3o6VZGCvGXo1cWpBcftao1+e9ntc4kLlG
	 utqxYhmuJT9z/hfBJ8lEXGXgEsL/JGYqZGf8XgaUIESDSdaW/jncsjiE2YPGwJh7kbgHQ
	 g/8D5USJFhJ2JP+R7yENAQaxN6O5xiNli++DtFbA68v3EDRNNaE6H4zC5lY8M6h5mZ8ov
	 /z9uefvoByDkPwh2wKI5VnumPAh/DLB6aycYfSiKgy1vG4jyGHRrlviCqXjVYTPX4Kd2U
	 hbW9YAIaaXCYqg0YXIbHm49vX1t4NVs722j9oy4zX0QlV1vxgFOn8n31z5absYYYDDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsCtBxTC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D88606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 15:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsCtBxTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47891F00936;
	Mon,  7 Dec 2026 15:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659150;
	bh=ygFBsVV/qPxNC/f7OvJ8OMjGorzai6WbEw63yrYLTAE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PsCtBxTCiii66wnAusQASgh+/LoBP+VV5FjWPhmUK4dY6oGYo1R97++D+dnWsHxBx
	 0nWIswyruCOGtuNW3mtZvL2SewROaF2dwwMbH1KXpYAWxeM0+DzwQwsJu85sF6jBoV
	 Fte22T4rEfQrYWwcn0N9LUD/rhK6kyazdTtnBZRJwkT98xYGYtHKBHcXWTGIud993L
	 AxDXc90ZTzUktqR5WHZTKbxlYGuCQPrbcpPFtMIzy7a+1g7mTlASBgtLYEHP7NQweS
	 fWq8LQDhQ9CNoMqk/RI1P3PxIu2VyknQ78ePTIpK4wsR3ONO2ZDZQg3r/RGd1dQy7b
	 ky5hmqOHKNW4A==
Message-ID: <sashiko-outbox-254414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: jitter - fix permanent health failure flag
 using &= instead of |=
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261207145701.961925-1-rc4d5a@protonmail.com>
References: <20261207145701.961925-1-rc4d5a@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:59:09 +0000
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
- [Low] crypto: jitter - inaccurate changelog claims on callers and -3
  impact
--

commit 8495a7a3bcab2d58ba91e23d64e62cd5adc3aca0
Author: Ryan Prinz <rc4d5a@protonmail.com>

crypto: jitter - fix permanent health failure flag using &=3D instead of |=
=3D

This commit changes jent_read_entropy() to use |=3D instead of &=3D when
recording permanent health-test failure flags in ec->health_failure.

> The function still returns -3 for that call, but the next read on
> the same instance sees health_failure =3D=3D 0 and proceeds normally,
> resuming entropy generation from a source that just failed its
> health test twice. That's the opposite of the guarantee this code
> exists to provide: SP800-90B requires a source that fails its health
> test to be permanently excluded, not forgiven on the next call.
>
> In this tree jitterentropy_rng is only ever used as drbg_seed()'s
> secondary entropy input, with get_random_bytes() already providing
> the primary entropy unconditionally, so this doesn't look like it
> weakens DRBG output in practice. It does break the health-test
> guarantee itself, independent of that.

[Severity: Low]
Are these two claims in the commit message accurate?

jent_health_failure() returns 0 whenever fips_enabled is false, so
jent_read_entropy() can only return -3 in FIPS mode.  Its sole in-tree
caller, crypto_jent_get_bytes(), immediately calls panic() on -3 when
fips_enabled is true, so a subsequent read on the same instance cannot run.

jitterentropy_rng is also not limited to drbg_seed(): crypto/algif_rng.c
binds it directly in rng_bind() via crypto_jent_alloc() and serves bytes
to userspace in _rng_recvmsg() via crypto_jent_get_bytes().

Updating the changelog to describe the algif_rng caller and note that the
fix restores jent_read_entropy()'s invariant despite the FIPS panic would
make it accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207145701.9619=
25-1-rc4d5a@protonmail.com?part=3D1
