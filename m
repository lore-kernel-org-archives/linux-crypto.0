Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798313;
	b=vtjG16vg8IZB0aQmEKKIEexyhBF2A3h/BZIym13mcQp0HjdfwvC50denzcGIhjSx+8cc
	 DS7oKByjxYVteARZV2xODECLHHY1hCJ3iuSQKUOmNXs9zrTWUdU9R6rBIKo4ykr5dSkWX
	 k4gI2HeKCydTI5hiUt1dmxlc/KgXSnBjzNsrkF4XrgzznFEPvafqLbze/OvEa5HHWaL7t
	 lb7emgOEX2Sd+4oN59Knly9dcWEgMnbzz0AhhPPO/YldEXaAh4WWSV3Mm2E6ewb8lDtAi
	 VUDkZXn9yx5ykEApSW6ElhZQFtcWUySY5fMxchTN0J3G+KZ4GZy8VDqbWXfeQK7Xb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798313;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TDM3VS+ErHzrg7jpwuBtPoYYCp+J5AGKCHOrIULm5Wk=;
	b=GqaCi/GiXh9yWVzExXE4N+pC5n+tocpmsXm4BsTZKgzESHHs+GXsDfX9x1GT2sy0fBi+
	 MHJNnPoM40uDkP0Q7jKGyZ3oydV4cCv7xlnfS7fHQi9TEUT6YEyPpHxVqN9V/E5vd7YBq
	 memqTYQGc9sThfyRi5BUdjCsmBqKi+1duB9qnqnmV4HDXs1B4M726ajKoP48TvcJmn7Rh
	 nuhq3NM1hXQP8j6Jb9VyLdXAPPdK6+OrEAoN/3/giDj4VX5O28WxZZC7FIo+lgEqRNjsr
	 m4MKDiobzh2L/nah2ZbOk2c+mYx679L1bPQPxzUo7T5xSMw+OxhI3Sb+wTmnp40wVow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnROrYMb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E30606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 06:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnROrYMb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6F61F0092B;
	Wed,  9 Dec 2026 06:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798312;
	bh=TDM3VS+ErHzrg7jpwuBtPoYYCp+J5AGKCHOrIULm5Wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PnROrYMb2WlJbqXUSft7HUv+eqWysCDLy2X2NGNZRqoR+eApTIu7z4QJk0FwDQjMJ
	 CHEIP7+O/e2vrNhZ0gyZEtkRBj8CE0gUa1AmSG9/jKvsJl+hjFjaKy1DM910ni4jGq
	 XIMRH9X7QtA5X0tbJ0W9XVTyOYBiWEObrBVqwtukdxPoYQUth9kf/W9TzgURrDIf53
	 5JNKvdxE9PyVeTzj80rVkN29LorxUEccbX1m1tez5LtIlFAc8/AS5qXe0XQAbcHtIv
	 8SHD44Xc0rKZeXx4ALIm+OxtuCccRjV1IBCtmxVBiLfSfeHOEG2vs2cot1cztgSpw4
	 TrnvTennfaB3A==
Message-ID: <sashiko-outbox-258138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/8] crypto: acomp - Define a unit_size in struct
 acomp_req to enable batching mm: zswap: Set the unit size for zswap to
 PAGE_SIZE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-2-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-2-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 09 Dec 2026 06:38:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: zswap: unaddressed maintainer objection to compression
  batching
--

commit 7b28f8c4a503bb2dd36d151500c45b863a040c70
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

crypto: acomp - Define a unit_size in struct acomp_req to enable batching m=
m: zswap: Set the unit size for zswap to PAGE_SIZE

This commit adds a unit_size field and acomp_request_set_unit_size() helper
to struct acomp_req for batching compression and decompression requests, and
sets the unit size to PAGE_SIZE in zswap_acomp_req_init().

[ ... ]

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 811e240d71c8e..1def7fdcd8006 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -829,6 +829,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_r=
eq *areq,
>  	crypto_init_wait(&areq->wait);
>  	zswap_set_acomp_req_callback(areq->req, &areq->wait);
> =20
> +	/*
> +	 * This should be called after acomp_request_set_callback(),
> +	 * which initializes req->unit_size to 0.
> +	 */
> +	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
> +
>  	mutex_init(&areq->mutex);
>  	return 0;
>  }

[Severity: Medium]
As reported by Yosry Ahmed on v2 [1], should this compression batching prep
and the acomp_request_set_unit_size() opt-in be split out from the
standalone zswap store patches?

The zswap maintainer objected to compression batching because v4 profiling
showed the synthetic usemem speedup came from zspage locality in zs_free()
rather than faster stores, and did not hold on realistic Silesia data (the
v6 Silesia results remain within noise at -0.35% sys time).

This patch adds unit_size and acomp_request_set_unit_size() to struct
acomp_req with zswap as the only in-tree user, and no in-tree crypto driver
implements batching.

[1] https://lore.kernel.org/r/auOZBtRqQGzFcbAT@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D1
