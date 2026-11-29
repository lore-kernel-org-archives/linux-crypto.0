Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991900;
	b=mNrkGs7OOvSNKpt4D1rDiKOWxhdqmEAZjrgcpY6PPXSakVxuD3TOenhaVk71M/uHHHef
	 F7FGDMxpQeGfLXZ9gTTxZDcu8Jd8SgYiQBKdT/2KjBkzjJ+hIZWmQZP6dbN4LM/LHEH40
	 l9gWGul2Q17B5jNqLliwg2SgOmLc9xtkFNWXT/xDymOTkk1MvULwlUCVRvPloliWRGrpw
	 ydqYdWSplViFAJynCkvvW3yfU+LpdFV3oKBOCQAsez8HxgLSs1eblQ0MXmSuCI6+tEwvL
	 fQD+DmFxiwHw3VIyfRclWqH7l3GJ1sPgqVrADdD9pr+RKpYuCxgVO2BmH0d5EHlDCSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991900;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7ZZIyZYziHKt4MAy7vscp1A7EfTYb8xW5wBXuhi57iQ=;
	b=dfFqYHjWtadVSR5G3ArU+FFxcgusg3tUalYmd7sPtcHOWDrba644Z6tsC+WcXZVPPftK
	 +tVn6WamQWkS1iceiEGoEwO7WGXy6oa9Og1NvF2FTA7KRWNDpgiWi4E2o/TR57K7TKkeO
	 kNHDxR/tJXAiLv0WOUkqaGwvuZKyZunWx2adyryP/xOa1vSf6hMPU42FyfXs8GNwXLpOR
	 MuznAjM+vL/53ibhLZc9+zWX3Ae7sg5HvCNXCpmCEg2IHO9BiG/tedEfXGejYWfh298rJ
	 EORsTrplnbq2cNtJ5DiGRTEfICydhsbWJGZwmVOdRj+LLkg6GOxJPlbM5kjE6C4qLWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYv6lza0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DFF606A684;
	Sun, 29 Nov 2026 22:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYv6lza0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7DEA1F0092B;
	Sun, 29 Nov 2026 22:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795991900;
	bh=7ZZIyZYziHKt4MAy7vscp1A7EfTYb8xW5wBXuhi57iQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NYv6lza03zN9C7MX8gcXk9OeuMTrsHwfKFDKrHX5Dsf5MZA2LjstPJXE8CTpqSQOq
	 5Z6CMN/GwOYM2BVtk2amRNsGbJ6pi+WuVqV43sF64bJJU5hxGDGm1OdN/kHbupAcps
	 niRYQSgg6rUbUW00Q0AVukDuZoCSr9/SP4Hbvh0bPo/pkc1rvjrbSMQcA/6Dx0oS9+
	 /8/nW8zxHRDex62AEAoT3c9uzrajRorTJNNr7XdgspXeGYHPsEutXmc+UitQMvRHZw
	 u2wk/ME/ud/52wuDtnDEYZj4WU87/0y7Iadh3Mvq5I9RbeuKR2VvFgJG26KfG2Vq7P
	 tZ36Ghac9Ki5w==
Date: Sun, 29 Nov 2026 14:38:18 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Dickson Wu <dickson.wu@certik.com>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	Sam James <sam@gentoo.org>,
	Herbert Xu <herbert@gondor.apana.org.au>, leitao@debian.org,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
Message-ID: <20261129223818.GA2118@sol>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
 <2026-11-28-1-daily-reply-0015@kernel.org>
 <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com>

On Sun, Nov 29, 2026 at 08:03:36PM +0000, Dickson Wu wrote:
> On Sun, Nov 29, 2026 at 06:59:42PM +0000, Sasha Levin wrote:
> > This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> > nx_crypto_ctx_exit argument") rather than the upstream diff: only
> > nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> > crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?
> 
> Sure, thanks Sasha.
> 
> Herbert, Eric, Breno: could one of you take a look at the 6.12.y
> version above? 6.12 predates 9420e628e7d8, so the shash exit path that
> the upstream fix changes isn't there and only the skcipher half
> applies. It's a one-line change: nx_crypto_ctx_skcipher_exit() passes
> crypto_skcipher_tfm(tfm) instead of crypto_skcipher_ctx(tfm), so
> nx_crypto_ctx_exit() gets the crypto_tfm it expects. It's build-tested
> only, since I don't have NX hardware.
> 
> An Acked-by from one of you would let Sasha queue it.
> 
> Thanks,
> Dickson

Acked-by: Eric Biggers <ebiggers@kernel.org>

- Eric
