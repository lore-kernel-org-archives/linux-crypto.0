Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515328;
	b=NfyRkl6bMlAlMptsOnvWcAX9Wo9EeF9X6fDvJo7GAT39HqPwWnDhDi1kK0dU4EBPjNk/
	 xPynHKrr/V2Y9c8LsGqILZFcS8/FtrqVvsiZqjmm6Lg0IqGiTVk98Y1f0CQnWitegbfar
	 eFX/FHriD4Jpq1/Qzcdarubxp+Wn8HNrwl9rVxtiIHh5NJly5yfDp10ONRu6LEDb5d8Jl
	 IcJfBv29n9GGDUOpgFz1BT/uuql0TAswsE+KaCFzhO2XetsbrVeNSJIMS6pFHQc0XrerE
	 A4AAuv5WSkUB9RG9TvnLIMKNZ58QocdnSdHOBmTzWDgrzJS2tzesn8tb05KXmo6bWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CafbCt2dvwFUlRAshrVr/NDWF0Ki3rTjwXl6FWBVpPs=;
	b=IIo6We5KT6DcqrpulKxbN28uh+u3www7snj+46dRlGHDAN4gaVqjcEA/ji4SRluITnWz
	 rdsJDb6DEwyMWIrZ+QFiLQi2YDH9J7bFFYrY4K5EQINl3LsX5TFs1ypBJLdkzqpU/1mT/
	 6adKIGAmWKds1OTw/dxhRdcHFVO12oOcQ42C8cD3UzgU+JL7+CUqJoOnA9631LbN94hdb
	 g5ME5LUzOUyWDG8xnLvubuQvy9bGEVgvoLLRUImrvPoV4nc2U5LbkY8CdwHZBK/KMjqOa
	 aBhNnGB/3g1/tD4iRYBHyOl4uuyd7uBqa6WUhw5JCftHCJcPwbDBZr402FrHRRIfx9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFT7j1eQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF93606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 13:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFT7j1eQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1371F00936;
	Thu, 17 Dec 2026 13:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515327;
	bh=CafbCt2dvwFUlRAshrVr/NDWF0Ki3rTjwXl6FWBVpPs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VFT7j1eQRZ1t9vFFMbRbmrKIL65ELsFJ9g//n+l6DN+zvAQU7DbpHFdjvSR+DFqPg
	 +Vt5UuW40gfeJysIkevQFv70Yqgo6HXSq9rSy6mH5s31IcAZavMWqVsb6MHuulrRPR
	 5E3Jf9SkcRYEwzXeTxtFWouxCEPepyD4fJRDQehjZGtUNlalX7BOk1N5V961cIAmVv
	 rcMHp5dEJYwRbOu+lvLxTa/3fVZxETeooxb9iht5IVd1Agluce9sLP+POE6bdzb16W
	 i5PF/xrdAFEwbDdEuzvA865on9Bp1227lx+7gagCTUd+UouCQs8e9DlnUz9zLI2uCn
	 XeLI2cTB8QK7g==
Message-ID: <sashiko-outbox-275409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] crypto: af_alg - wake peer before sleeping in
 sendmsg and recvmsg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guicai Ma" <maguicai@kylinos.cn>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
In-Reply-To: <20261217133040.2983234-3-maguicai@kylinos.cn>
References: <20261217133040.2983234-1-maguicai@kylinos.cn>
 <20261217133040.2983234-3-maguicai@kylinos.cn>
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
Date: Thu, 17 Dec 2026 13:48:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: af_alg: Fixes tag cites consolidation commit
  2d97591ef43d
--

commit 0c20d0185c02e59087c3b705c5041d193bb71d52
Author: Guicai Ma <maguicai@kylinos.cn>

> crypto: af_alg - wake peer before sleeping in sendmsg and recvmsg
>
> af_alg_sendmsg() only calls af_alg_data_wakeup() on exit, and
> skcipher_recvmsg() and aead_recvmsg() only call af_alg_wmem_wakeup()
> after exiting their receive loops.  When either side blocks mid-loop,
> the peer is not woken:
>
> 1. If a reader is already sleeping in af_alg_wait_for_data() and a
>    blocking sendmsg() larger than sk_sndbuf fills the send buffer and
>    sleeps in af_alg_wait_for_wmem(), the reader is never woken.
> 2. If sendmsg() is sleeping in af_alg_wait_for_wmem() and a blocking
>    recvmsg() drains ctx->tsgl_list while msg_data_left(msg) is still
>    non-zero, the receive loop enters af_alg_wait_for_data() without
>    reaching af_alg_wmem_wakeup(), leaving the sender asleep.
>
> Wake the peer in both wait functions, after the MSG_DONTWAIT check:
> af_alg_wait_for_wmem() calls af_alg_data_wakeup(), and
> af_alg_wait_for_data() calls af_alg_wmem_wakeup().
> af_alg_wait_for_wmem() takes min for the data wakeup, and
> af_alg_data_wakeup() moves above it to avoid a forward declaration.
> Both wakeups run with the socket lock held, before the task is added to
> the wait queue, so a task cannot wake itself.
>
> Fixes: 2d97591ef43d ("crypto: af_alg - consolidation of duplicate code")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guicai Ma <maguicai@kylinos.cn>

[Severity: Low]
Should the Fixes tag point to the original commit rather than the
consolidation in 2d97591ef43d ("crypto: af_alg - consolidation of
duplicate code")?

That commit only moved the existing wait and sendmsg paths into
crypto/af_alg.c; both missing mid-loop wakeups were already present in
skcipher_wait_for_wmem() and skcipher_wait_for_data() when they were
introduced:

  Fixes: 8ff590903d5f ("crypto: algif_skcipher - User-space interface for s=
kcipher operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217133040.2983=
234-1-maguicai@kylinos.cn?part=3D2
