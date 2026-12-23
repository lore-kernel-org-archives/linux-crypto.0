Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007846;
	b=WrCtJ2wJuXgeNVgEw6MapuF/oOotHxfKzC87WDMpPVPH7MEwh3PAYqcEg1n7c5/5UNYF
	 y9PBUk8DsZWgha14uLQ5ksA6h1VnvrlJMbAo8VdrpMt0sj5euxJJjTwhHLKPcjy5DwAz/
	 itFCIWp4P2J0QSMHoEpBB37CWPa2lH9xXw5xEdzunPQFxj4Pd/Xn/SqSlYs0k0p8Hv8DK
	 qGJcYWnakaeM77ZjqJS10Sh7jruXgCAyxvv0s+91ThqJNqY0z9jon4+5AQr+waMs/SNqu
	 C4866TTwQb75Z/bfHW1v3Xic25yy670bdbUTnmjpUhcXCWN0TfgsCH/plm87XEqPmRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Ck+v4P/r9kSS3eAGpuZaq4tCRIRkqXNdkq8b1UKyYY=;
	b=d0i5EcBAOFabVIqF4/oay2sqZcHZM177XfJfOH7DNsg6StCDdpCrfsaJMfvT7JJlmcCA
	 sT3vrAYQvLjrf+q/x6kmyRFDmtZCfWgVLdbvf6gFgjcOOfBvCZuwLWGaRgr/25SejM+ei
	 odRe7IBhoUCVl+jCKBNgvd/DSzCCEBJl2v5wHiaGbUL9brZwcFoAtIrHHsZFGVhcxq2WF
	 5LyF7QM3Z7qvG6D2r8kYX9GWnhKpjzotRAxuwzF6GNk4/E3yJOP1uAvdswi5+DMaZ0yEJ
	 qsUs4Fwj7b/XUYh0QAr4sND6Rfc+mnW71QF0PR3V/ywFPnZNzIV/Y+rGJwcsubJPrTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUDxcn6X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84617606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 06:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUDxcn6X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1AC71F000D9;
	Wed, 23 Dec 2026 06:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007846;
	bh=9Ck+v4P/r9kSS3eAGpuZaq4tCRIRkqXNdkq8b1UKyYY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kUDxcn6XkXC3rxVBGhDpKnPeycM4bY7gjdhg2to75V1EDVFCKF9M/jhbdrCLUWriI
	 iwkGs6oaR2+b0eG7M773rU4zI1dVWFZ5/uxHgHJt5fVd5kCcbUc3sM9bMYPTGCecH5
	 SdUb/KsjKu77HgpC4vsQ6WE22VXVqNDrFf4M0gRIuaJ+77O8rZKrOPAMnukJ7r8iOz
	 gBvdtFydJ+BgY2KVUjVVtDDRRcMY7C/3UaNNB4YuK3BEBtmb+0BKRORr8t1ILDyym7
	 OiEdsuwXu/w+smV9okZImOF35cSbBWbQCwtcaNvofXTRPDLOv/FedZSTGmbewv6UMo
	 rfP8TP0lcwtKw==
Message-ID: <sashiko-outbox-285651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: aspeed/hash - Remove broken software fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, linux-crypto@vger.kernel.org, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "Neal Liu" <neal_liu@aspeedtech.com>, "Joel Stanley" <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, "Ryan Chen" <ryan_chen@aspeedtech.com>, "Billy
 Tsai" <billy_tsai@aspeedtech.com>, "Tan Siewert" <tan.siewert@9elements.com>
In-Reply-To: <20261223062446.186411-1-ebiggers@kernel.org>
References: <20261223062446.186411-1-ebiggers@kernel.org>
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
Date: Wed, 23 Dec 2026 06:37:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crypto: aspeed/hash: commit message misstates AST2600 error-path
  reachability
--

commit c1a1420bb1e9fab3c8cf875da84e327875658e83
Author: Eric Biggers <ebiggers@kernel.org>

crypto: aspeed/hash - Remove broken software fallback

This commit removes aspeed_ahash_fallback() and changes
aspeed_ahash_do_request() to clear CRYPTO_FLAGS_BUSY and finalize the
request with the error via crypto_finalize_hash_request() when
aspeed_ahash_req_update() does not return -EINPROGRESS.

> Fortunately, this is reached only if a DMA mapping error occurs.  But
> for the same reason it is untested and effectively untestable.

[Severity: Low]
Is this description accurate for AST2600?

On AST2600, a 0-byte crypto_ahash_digest() reaches aspeed_sham_update()
with req->nbytes =3D=3D 0, so sg_nents_for_len() sets rctx->src_nents to 0.
aspeed_ahash_dma_prepare_sg() then passes rctx->src_nents =3D=3D 0 to
dma_map_sg(), which returns 0 and makes it return -ENOMEM.

So the ret !=3D -EINPROGRESS path in aspeed_ahash_do_request() is
deterministically reached and testable on AST2600 for 0-byte requests, not
only on genuine DMA mapping errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223062446.1864=
11-1-ebiggers@kernel.org?part=3D1
