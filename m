Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424428;
	b=NjjOFpy5rNicL5sv3Ch/vKwFyMRWt9ePdfFTI20jxNJY+FpTs7ifuXq41HzDAhTdfO9L
	 T3yh5duPESn1+WXKWBy2zoMoqeD/MRVpWPzk9Hyii+xn7GJwzF+1SRF9ExK7/BKRyhUau
	 XW3DcUaaSIJ2W6cobrh8rI0KakMiz+gNmlsbtcCdXf5It6Jq63jMNuFVDPfAhTh5kjKph
	 a2fAol4uxP1/NP++UMlfv/Ztgkxuayo/xKX5VRfbFH1q1V2MFkiR0OsndxOtjq/6mpkce
	 zBYmHCAlqDDPKIv8ts48kNkDp4ZXLEgXs4YyGdJCb334+CffTQM81I4790yoDVbixuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424428;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qJ0gIYXB/hb+3R5HKjuLBORTTq9hJ0SdpUy9fSzPYTw=;
	b=aeb5sxLNwAH+Zp/Hgvd3utKsk2/cedP8+RcVtJaDXUy4oCeDdfIGQ/fWTBDaRlNGdNRO
	 a/tKdJ17nEaQuBXH0vlJA5H4rO0Q1bZ9sL8wilpmhTUXgs7nLJ4FGnpi9K4RltjvV1lU9
	 DwbLa2Byki7oin10LSHuGwkZivScycqBOGLlvbswx34jlFcFRDLKTRqtxmd5r9YuSYIkw
	 3eUpyuMlNgTBROJqb3oWIJTRq8B338btBHuIGLXewuCDgxP302zvbiYeO8LFsRCRpUggr
	 PLYB52C9+ZygQjzyR+z/FQISK+d3xtSSUZqjJ75n+Z6Gj3q6ecXLYka1ZsypyqaYQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oN3T6bEF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38587606A31F;
	Mon, 28 Dec 2026 02:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oN3T6bEF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8B8B1F000DA;
	Mon, 28 Dec 2026 02:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798424427;
	bh=qJ0gIYXB/hb+3R5HKjuLBORTTq9hJ0SdpUy9fSzPYTw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oN3T6bEFjnju1ALe8ba4Uq3c6l76ZqEx4Et6zB2syLSOoacw8kBSZJ+RAzWhsxxT/
	 WYUxMAhCFopV4GVfra79YYzioqoDBZwVxu65Yyih55mH3QvThD+VkvSdx3VaGWL7qe
	 uP8CRJjOyhqP//kFpstrv/VTeLDn/1L1HuNbTLL80qQ55NTR3vOeH090y3VQhG2r56
	 LDGzMZF4X/vuuY+vEuqv+s8SxymbJX/ya+2wsoT4ZvSC8MOpNB0wz5ZBINeCi9eRXv
	 I3QoQPxBMarLlZDTMUsrcyiNBsIditxnRrSu4c9WiPxsoox8840fLO5/cGP/YoX/ju
	 oAvxBBTDojoew==
Date: Sun, 27 Dec 2026 18:20:26 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: "Jason A. Donenfeld" <jason@zx2c4.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] lib/crypto: mlkem: Add ML-KEM-768 and ML-KEM-1024
 support
Message-ID: <20261228022026.GB13437@sol>
References: <20260525184403.101818-1-ebiggers@kernel.org>
 <20260525184403.101818-2-ebiggers@kernel.org>
 <CAHmME9oit+i61W3tJpWL9VZ04i9kz=xLBJMLLBvHdX1M2pFNuQ@mail.gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHmME9oit+i61W3tJpWL9VZ04i9kz=xLBJMLLBvHdX1M2pFNuQ@mail.gmail.com>

Hi Jason,

On Sat, Dec 26, 2026 at 02:23:49PM +0100, Jason A. Donenfeld wrote:
> Hi Eric,
> 
> On Mon, May 25, 2026 at 8:46 PM Eric Biggers <ebiggers@kernel.org> wrote:
> > ML-KEM is a "post-quantum" key encapsulation mechanism that is specified
> > in FIPS 203 and is based on CRYSTALS-Kyber.
> 
> Thanks for this implementation. I've been working with it, and in
> general it seems pretty clean and nice. When it's merging time for my
> stuff, I suppose we'll coordinate merging this too.
> 
> It looks like this implementation is pretty close to the specification
> documents. It's rather nice in that sense -- algorithm-by-algorithm,
> easy to follow, etc. I was wondering about the performance side of
> things, whether you've compared to this to other implementations, and
> whether you've investigated optimized implementations yet. Are there
> other representations that make it possible to implement this more
> efficiently? And so forth. If not, I'll probably look into that sooner
> or later.

ML-KEM doesn't really have any implementation-relevant alternative
mathematical representation (besides the number theoretic transform
which is built directly into the spec).  It isn't like elliptic curves
or GHASH where the way it's described in the spec isn't practical and
they're usually implemented quite differently, with a different type of
coordinates or a different field representation, etc.

But there are still various ways it can be optimized.  Some portable:
reducing mod 3329 less often, branchless tweaks, specializing
encoding/decoding by bit width, etc.  And some nonportable: SIMD
assembly code for multi-lane SHAKE and various other steps.  Using
gcc/clang's auto-vectorization like BoringSSL does is also an option.

It can get several times faster than the portable C code.  Whether it
*needs* to be faster, and if so how extensive the optimizations need to
be, I don't know.  It's already pretty fast, and in a hybrid with P-521
or even P-384 it's unlikely to be the bottleneck.  It would be nice to
avoid the situation where we end up forking a massive external project
with 40000 lines of code just to microoptimize this one algorithm.

> Also, it looks like this requires heap memory to run. This seems
> likely pretty unavoidable, or only avoidable at a cost we wouldn't
> want to pay. So we have three options for this:
>
> - kmalloc_obj - what you've chosen now
> - kmem_cache
> - percpu pre-allocated
>
> Do you have any thoughts on that decision? I may wind up doing
> something similar for my super optimized IFMA P-521 implementation
> I've been working on, so I figure it's good to talk about this so that
> things are done uniformly.

kmalloc just allocates from one of the slab kmem caches, so it isn't
that much different from having a dedicated kmem cache.

Per-CPU buffers are a possibility if failure is not an option, and I'm
planning to use that approach for the arm32 and arm64 NEON bit-sliced
AES code.  It wouldn't work quite as well for ML-KEM, since ML-KEM
operations need more memory and take longer.

It might be best for the ML-KEM API to take in a pre-allocated workspace
and let the caller do whatever works best.

- Eric
