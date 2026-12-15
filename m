Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310349;
	b=3rv5i6uvUjRohSJDt1ai1UqBD0sRztOErMvdUdRnhllgL7Om0/JJuX/PkcRaDhJtqJDb
	 YXe1VQqRYp9gLl33siI64QnqD+c3gsaw2ZBmGdzHB4Y8ouKRP5XTnsg+CcHKfZ1mcfoq1
	 yqrtxXxCLP5JYvhT2R29+pGAHL3bSWRt3vjutBd/xbsmZ74Mva65nkQFQLuP0zU/tMgcn
	 tsLj6/ILMYZIEy3VuM8+zg+s7+a+raFH1vAgj0lEP41EEl2fdirZcU+EPOzYNbatbV11c
	 iQ1bbqYefYe/HquVK31c4+RP3jPj1hU9gtHVB7qujTcQ3VTFn+jKVpk+OqoIhJEiU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310349;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=8+Qilv/h8bwxvQaJJx0EYb3Hgc0ze+Lrmsin2eKfpTc=;
	b=hrmgLNRsuRybMYeW8cQakLSdfC4aRPopVmXhCuXCL2ok0MjKFuPCSzgCGLbO0sML87Lj
	 v15yVFF/nINv0F64mB8RIbKHtcc996x+ZU8407X3LvMlB0swQLK9Gg+30cBJ/PElReB9y
	 1zTmotwj3nM7OW2g+Z9z9CjWY1MORx36qFwFs9fXR2Ndn6Y+WALPXFK47zlfAKEHAjRuR
	 feR47+5YnDsjejEkfWccrMrZmkER3PaIcO9Aff6uiFllbqPTPjuhd1H+I6Y0l2iXf8ZDo
	 eVAtMY/kF0G7Yev2asKcpztK8UCw/38BhM0u6H8cma6WJDOWMfJYMASKXsEupOug/Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLFYtD6S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E491606A338;
	Tue, 15 Dec 2026 04:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLFYtD6S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C86D1F00936;
	Tue, 15 Dec 2026 04:52:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310348;
	bh=8+Qilv/h8bwxvQaJJx0EYb3Hgc0ze+Lrmsin2eKfpTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TLFYtD6SbTrHgTifz9lCkFqoGqm8HiFlpaSjgoOOE/m0ix83sE9hHwlrI1rrb+Pay
	 qimXdrJLcs5tVuEf2/P6ckK5EvJbIyiT43GsLpKfXxO58Q43Es0mZAxUuRimmNUsmy
	 yh5TRXMvQnwNXF1tD3U69oHusWvQwy9I88/0ZszgRC0c4ZEK7KjuE5Qkhe3UN3cSJt
	 1xIJzmAYwyA8BLIc+y6pNVdWyosNg4CpnVtN3zDQN7YhJ1KB9IsE/3EC26bQBheCBo
	 Ml8fhRJmjcW3WgWKfCQei2b2smgm7YCIuZMMhhfMKQjRggnAkJtMxuFt88GFpVW0N4
	 UxECYiQuqmhsw==
Date: Mon, 14 Dec 2026 20:52:27 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Lukas Beckmann <lbckmnn@mailbox.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Message-ID: <20261215045227.GD2830@sol>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
 <20261213184619.GA2106@sol>
 <ax-nJgz1ks7sE82U@lukas-arch>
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
In-Reply-To: <ax-nJgz1ks7sE82U@lukas-arch>

On Mon, Dec 14, 2026 at 09:26:57AM +0100, Lukas Beckmann wrote:
> On Sun, Dec 13, 2026 at 10:46:19AM -0800, Eric Biggers wrote:
> > [ +Cc x86@kernel.org ]
> > 
> > On Sun, Dec 13, 2026 at 06:59:21PM +0100, Lukas Beckmann wrote:
> ...
> > > 
> > > Throughput was tested on a (PREEMPT_RT) system with an Intel Atom
> > > x7425E. Since the existing benchmark is capped at 16KiB (only 4 chunks),
> > > the 1MiB length was added locally. The CPU frequency was fixed to 2 GHz.
> > > In general there seems to be a slight performance decrease.
> > > 
> > > Throughput (median of 9 runs) in MB/s: 
> > > 
> > >        SHA-256 (SHA-NI)    SHA-256 (AVX2)   SHA-256 (SSSE3)
> > >     len   before  after     before  after     before  after
> > >      64      307    305         93     93         80     79
> > >     128      496    495        136    136        112    112
> > >     256      718    718        174    174        140    140
> > >      4K     1235   1235        235    235        184    184
> > >      1M     1297   1294        239    238        187    187
> > > 
> > >         SHA-512 (AVX2)  SHA-512 (SSSE3)
> > >     len  before  after    before  after
> > >      64     139    138       117    115
> > >     128     157    156       129    129    
> > >     256     223    223       181    180
> > >      4K     370    370       291    291
> > >      1M     382    381       303    303
> > > 
> > 
> > Thanks.  It's annoying that x86 kernel-mode FPU is non-preemptible
> > (compared to arm64 where it's preemptible), even on PREEMPT_RT.  And of
> > course the vast majority of users of hashing in the kernel don't pass
> > lengths that run into this.  But sure, I guess we do need to limit
> > these, due to the use cases you mentioned.  It's been done for some of
> > the algorithms already, but others including SHA-* have never had it.
> >
> Yes, adding the chunking here felt a bit "wrong" to be honest. At least
> for the SHA-256 and SHA-512 functions, I think realtime workloads are
> able to isolate themselfes from the existing callers with CPU isolation,
> but there probably should be some upper limit.
> 
> > Do you think 4 KiB is the right number (3.1 μs at 1235 MB/s SHA-256, or
> > 11.0 μs at 370 MB/s SHA-256)?  Some of the existing code uses 4 KiB, but
> > I think it was fairly arbitrary, and it doesn't really account for how
> > fast these algorithms actually are when acceleration is available.
> > 
> > You cited gf128hash_blocks_x86() using 4 KiB, but I'm actually bumping
> > that up to 32 KiB in
> > https://lore.kernel.org/linux-crypto/20261129200245.146503-1-ebiggers@kernel.org/
> > 
> Ah sorry, I started working on this a month ago and missed that during
> rebasing.
> 
> > However, GHASH is typically over 10x faster than SHA-256, and on my
> > system it will be 39348 MB/s which is only 0.8 μs per 32 KiB (granted,
> > that's with a desktop CPU with AVX-512; elsewhere it's slower).  So
> > maybe because of the speed difference, 32 KiB makes sense for GHASH
> > whereas 4 KiB makes sense for SHA-256.  But there are speed differences
> > everywhere else too, and the 4 KiB was a guess in the first place.
> > 
> > I'm wondering if you have any sort of specific number for the max μs per
> > non-preemptible section that would be considered acceptable.  If there
> > was, we could be a bit more methodical in how we set these.
> >
> 
> Yes, that makes sense.
> 
> In [1] (the thread regarding the commit I cited) 20 us was proposed as
> "ballpark upper bound" for this.
> 
> On the Atom x7425E at 2 GHz 4096 results in:
> 
> Implementation  Throughput  single FPU section
> 
> SHA256 (SHA-NI) 1235 MB/s   3.1 us
> SHA256 (AVX2)   235 MB/s    16.62 us
> SHA256 (SSSE3)  184 MB/s    21.23 us
> 
> SHA512 (AVX2)   370 MB/s    10.56 us
> SHA512 (SSSE3)  291 MB/s    13.42 us
> 
> So SHA256 (SSSE3) is already aligned with the 20 us on this system.
> 
> Would you want to use different numbers (depending on the
> implementation)? E.g. 4 KiB for AVX2 and SSSE3 and a larger size for
> SHA-NI? 
> 
> Throughput probably varies quite a bit between different CPUs so we
> would need to decide which CPU is the slowest one we size the chunks
> for. I can run the benchmarks on the CPUs I have access to and also
> check how much performance improvement a higher chunk size for e.g.
> SHA-NI even has. At least in the benchmark above, having no chunk size
> at all for SHA-NI is only about 0.2% (1297 MB/s vs 1294 MB/s) faster
> than 4096 which is probably still within the run-to-run noise. 
> 
> [1] https://lore.kernel.org/all/CAMj1kXGRNCEkTFPGM03h1N+HtOiLVMcm89UJYMZcuWjyFAp5Ag@mail.gmail.com/

I'll just apply these patches as-is for now.  The overhead of a
kernel_fpu_end/begin pair is low relative to 4 KiB even with SHA-NI.  So
these patches are good enough for SHA-{256,512}.  I'd be more concerned
about adopting the 4 KiB limit for 10-80 GB/s algorithms like CRCs.

Also, taking a closer look at what preemptible kernel-mode FPU on x86
might involve, it seems quite unlikely to come anytime soon.  The state
is up to 2.6 KB with AVX-512, so x86 can't "just" store a copy of it on
the stack for the registers to be saved in if the task is preempted,
like arm64 does.  Extending task_struct by 2.6 KB just for this would be
very questionable.  That would leave some quite complex and likely still
unreliable alternatives.

A trick that the arm64 code used to use (before it became properly
preemptible) was to have the assembly code check occasionally if
TIF_NEED_RESCHED was set, then exit early.  It's possible, but it adds
complexity in every assembly function and it's hard to ensure it gets
tested properly.

Anyway, I applied both patches to libcrypto-next.

- Eric
