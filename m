Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187581;
	b=H8oUXTRzWi6cBqbj+Ixk+7aO4tOTj/gN3Atm0/efBKyeE1zpbkSYA8S88WZ/NG+kLm9n
	 raYBpjLSVHPNQ2uNG31myxBgRxO5MKMIGdaA09g9lWrTUORaT1RRP+v3QRvUN3bVmhRCU
	 lTxTWcJ/TyXV5Ka+uIHQrGLRGcoYXYFW9z+pBikjFtUD0z0n4r5+1Q3CybrzINFej9cAx
	 vT/AroxVeu+gZEXO40ybSYMPikjwrodrJ4qpLgdFmzZ3mh6IV3eyWnmMx4/n3Z+zkPgYQ
	 0ZhnZVFA+BNixyewyq7oRcaqj0hP4D4xqAsB9xxrLHORvwDQgDRUcM5wlrurbzOly/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WBVJnNNdKjyRnpwwv/OdG2lnjVHALAZ2Z+71K6jsTn8=;
	b=SWoAMHcmJeIDj+C7Sb3G9jZnKUD3oMUQD7Q56MhdoqmHZpa1tX0hqr2joTdQHEAqadT6
	 6ii4C7cDgVKY2OMkhWBwhBakRE2BsUw8bIQ7sEv5bQPNH6uP8y27IFwjHnFTcgISpFYeS
	 G5I3Occ8lK4v8LJkqgV7uHS2voLXXSdBMLpLcx2tg3Hf7dFDIhwMVhosvOwfPqbS6qmUJ
	 PC0dXh6KwZHcjXUmrFhPAr7GpTK2wy+R2oen9peX1iaN24RO8fKBzwq34Ca5e02AIkGMM
	 m7G4v2F/Gag9/Sfjbrx5bmFEmL2vEJk8dA4P1U9Mwn9DVKV3HVVGUfgMXtF9BKUUdXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5iqGdDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7A4606A31D;
	Sun, 13 Dec 2026 18:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5iqGdDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B886E1F00936;
	Sun, 13 Dec 2026 18:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187581;
	bh=WBVJnNNdKjyRnpwwv/OdG2lnjVHALAZ2Z+71K6jsTn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F5iqGdDnikh/0HWxjqiI1euNJzuDp3ihr1yXXJB+MCmF6N55/+rK4Bi3MarZ4LB/0
	 Pdwh04BJOQruaUH7dRX579aHLKW9fHajoNsH5A7uymE+EqriOv0TSXnAnezm2eEZ1c
	 sXbYgYDZ9//MIOcKo189b+lPSTLG6ev4mJa/DVPinD7mez8kHVIPVfWckpNZl4VPtV
	 yZDF4TSVae+xS43b4t/e01PikCsj1puD382FiZQXSciACFrxPX/SMbuTx95vBIWxTY
	 yUSKRZZtGFli93vqS+Y77GC+M1BwJtdfg6l2XIpr5zDjyLMjL4lLdnyw4C4XofxWk2
	 pUFBUmEjxb/ZA==
Date: Sun, 13 Dec 2026 10:46:19 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Lukas Beckmann <lbckmnn@mailbox.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Message-ID: <20261213184619.GA2106@sol>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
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
In-Reply-To: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>

[ +Cc x86@kernel.org ]

On Sun, Dec 13, 2026 at 06:59:21PM +0100, Lukas Beckmann wrote:
> The x86 implementations of sha256 and sha512 process all blocks inside a
> single FPU critical section which, for large inputs, disables preemption
> for milliseconds. I have encountered this while tracing latencies on a
> PREEMPT_RT system in two ways so far:
>  
>     - (unexpected) module load (wget caused the tls module to be loaded)
>     - AppArmor profile (re)load
> 
> Searching with an LLM for additional callers which pass large data to
> these functions also revealed BPF program and firmware loading.
> 
> This series limits the FPU critical section to 4 KiB, allowing
> rescheduling in between chunks in the same way as gf128hash_blocks_x86(). 
> The chunk size was chosen based on the rationale in 
> commit 706024a52c61 ("crypto: arch/lib - limit simd usage to 4k chunks").
> 
> The patches reduce the max latency reported by cyclictest during loading
> the xfs module a couple of times from 5133 us to 19 us. 
> 
> Kunit tests of SHA-256 and SHA512 are passing.
> 
> Throughput was tested on a (PREEMPT_RT) system with an Intel Atom
> x7425E. Since the existing benchmark is capped at 16KiB (only 4 chunks),
> the 1MiB length was added locally. The CPU frequency was fixed to 2 GHz.
> In general there seems to be a slight performance decrease.
> 
> Throughput (median of 9 runs) in MB/s: 
> 
>        SHA-256 (SHA-NI)    SHA-256 (AVX2)   SHA-256 (SSSE3)
>     len   before  after     before  after     before  after
>      64      307    305         93     93         80     79
>     128      496    495        136    136        112    112
>     256      718    718        174    174        140    140
>      4K     1235   1235        235    235        184    184
>      1M     1297   1294        239    238        187    187
> 
>         SHA-512 (AVX2)  SHA-512 (SSSE3)
>     len  before  after    before  after
>      64     139    138       117    115
>     128     157    156       129    129    
>     256     223    223       181    180
>      4K     370    370       291    291
>      1M     382    381       303    303
> 
> Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
> ---
> Lukas Beckmann (2):
>       lib/crypto: x86/sha256: Limit FPU sections to 4 KiB
>       lib/crypto: x86/sha512: Limit FPU sections to 4 KiB

Thanks.  It's annoying that x86 kernel-mode FPU is non-preemptible
(compared to arm64 where it's preemptible), even on PREEMPT_RT.  And of
course the vast majority of users of hashing in the kernel don't pass
lengths that run into this.  But sure, I guess we do need to limit
these, due to the use cases you mentioned.  It's been done for some of
the algorithms already, but others including SHA-* have never had it.

Do you think 4 KiB is the right number (3.1 μs at 1235 MB/s SHA-256, or
11.0 μs at 370 MB/s SHA-256)?  Some of the existing code uses 4 KiB, but
I think it was fairly arbitrary, and it doesn't really account for how
fast these algorithms actually are when acceleration is available.

You cited gf128hash_blocks_x86() using 4 KiB, but I'm actually bumping
that up to 32 KiB in
https://lore.kernel.org/linux-crypto/20261129200245.146503-1-ebiggers@kernel.org/

However, GHASH is typically over 10x faster than SHA-256, and on my
system it will be 39348 MB/s which is only 0.8 μs per 32 KiB (granted,
that's with a desktop CPU with AVX-512; elsewhere it's slower).  So
maybe because of the speed difference, 32 KiB makes sense for GHASH
whereas 4 KiB makes sense for SHA-256.  But there are speed differences
everywhere else too, and the 4 KiB was a guess in the first place.

I'm wondering if you have any sort of specific number for the max μs per
non-preemptible section that would be considered acceptable.  If there
was, we could be a bit more methodical in how we set these.

- Eric
