Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674739;
	b=oXnzPG0n1LyZQFrhIujbKXdbstljTxriolfFNEyF5HH+FcAub9QUNmjvmYp2QvMHWeaG
	 rqF1/ZqHDnjJIMf+Wn1/GDRch6zrNzb+q+vVdS6v78RlJ0j6LZ+YQd0kUlxmQjcF0UOC1
	 LJ/M92O6mw31yd1QcQwp8jxwNMIvqmvnFtwahCV1REsoiHXxjCZWBqa44Mi4YLImDPwBi
	 tHZ+Reorb9MQfuhbQobRk+GeKc+1WcPSBdrxVTvBQKLGH/E7jQoSzyZ6jKyjKCBgunbZf
	 qwCaeZMuI/9mJb1s/vqa1bfwY7AWS56GgRxjp6WKqx8TM2IzHGBOKpOkHHyDzUEf6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=//rCGARCVtiK+KwPqAMHjlHdOeHcjUap+xYrB3t6eKM=;
	b=DT4FdVbc2tig94x3tQLuICLcHK+5jMzxEbRGHIc1W+kcztgsizVf944BTfoDh76kV9zi
	 a+1FSCFUBHr8oc4TxQlVEzxcTr0xGx7QXBrpNn3TceRJ1//pFOUC1xqgqDBBlMSPNIwdf
	 5pzNmZus8H4obTURK5zzUdJ4vUFOuHyyUX/JJ5nhAZOFOH619Q51uxrVpjYozW1Ule2cb
	 eoITMTNXwxG+tGq1Xy45v14KRb4odtdra6wnJZ//3AxRaBKG+KXkYnOSoFZIZYoQFWVqv
	 PCv1uPwx9YsdGihCdCnkxxHdIFHg5K3Xg19fK8YHMGdsvAQoN4NHDcJe2soCIyz0Lpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SR/5cJ0h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3671A606A31C
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 20:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR/5cJ0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0E61F00936;
	Mon,  7 Dec 2026 20:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674738;
	bh=//rCGARCVtiK+KwPqAMHjlHdOeHcjUap+xYrB3t6eKM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SR/5cJ0hW1zTTTC5WHBCZysGwTJxgNDL/yZocQJfvXR3BzvudzG9do4IeSPgd2jEo
	 YvKFWrwTD7epsZuWsHziMC7nlG/wBMzbArTRWIXUvVAN6MaIFb0TS4I9zvAI+YUwJy
	 c8yqIpwRZX/ULMcHJ7KSz9T7yQf23T3IHCM8ueDguZPQ2qf9HX0T95sp1kVVIvTTxV
	 yrKDdFY42hpkdn5kTb6W5oyCWRJ2Sa8lLKX6AC3NeikQnlcYgL52Qak1PRkOyfOXIM
	 sI8tuzBaOCPKntVjibQ6KwLMYJPzZWofKXy33ECdE1h/HH3jEgXunA/39WCXW0IDiE
	 bHQVrQWbbvi5A==
Message-ID: <sashiko-outbox-254995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] crypto: drbg - don't use the jitter RNG's output
 buffer after a failed read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ryan Prinz" <rc4d5a@protonmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org
In-Reply-To: <20261207193820.990842-1-rc4d5a@protonmail.com>
References: <20261207193820.990842-1-rc4d5a@protonmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:18:58 +0000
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
- [Medium] crypto: drbg: commit message and Fixes tag are outdated for
  baseline drbg_seed()
--

commit 45fd6fb66dfe3b1889929f285c2595a04a62f3b0
Author: Ryan Prinz <rc4d5a@protonmail.com>

> crypto: drbg - don't use the jitter RNG's output buffer after a failed re=
ad
>
> drbg_seed() fills the first entropylen bytes of entropy_buf from
> get_random_bytes(), then asks the jitter RNG for another entropylen
> bytes right after them. When that second read fails and drbg_seed()
> tolerates the failure instead of bailing out, crypto_rng_get_bytes()
> hasn't written anything into that second region, since
> jent_read_entropy() returns early on a health-test failure before
> copying any bytes. The code still fed the full, doubled range into
> drbg_hmac_update(), mixing in whatever was previously on the stack.
>
> get_random_bytes() already fills the first entropylen bytes
> unconditionally and meets the seeding requirement on its own, so
> this doesn't appear to weaken the DRBG output. It's still reading
> uninitialized stack memory as entropy.
>
> Fixed by only doubling entropylen when the jitter RNG read actually
> succeeded, and logging the single-length reseed on the
> tolerated-failure path instead of staying silent.
>
> Fixes: 97f2650e504033376e8813691cb6eccf73151676 ("crypto: drbg - always s=
eeded with SP800-90B compliant noise source")
> Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>

[Severity: Medium]
Does this commit message match the current drbg_seed() implementation?

Commit 84e9490f10e8 ("crypto: drbg - Don't use uninitialized stack data")
already zero-initialized entropy_buf in drbg_seed() to fix the uninitialized
stack read introduced by 97f2650e5040 ("crypto: drbg - always seeded with
SP800-90B compliant noise source").

On the current tree, unpatched drbg_seed() hashes 32 trailing zero bytes in
drbg_hmac_update() and logs an inflated byte count via pr_devel(), rather
than reading uninitialized stack memory.

The message also refers to crypto_rng_get_bytes(), which commit df64b8270213
("crypto: drbg - Use jitterentropy library API") replaced with
crypto_jent_get_bytes().

Finally, the Fixes: tag uses a 40-character SHA instead of a 12-character
abbreviated SHA, and still attributes the already-fixed uninitialized stack
read to this patch.  Updating the changelog and Fixes: tag to reflect the
current tree would avoid misleading reviewers and stable backport tooling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207193820.9908=
42-1-rc4d5a@protonmail.com?part=3D1
