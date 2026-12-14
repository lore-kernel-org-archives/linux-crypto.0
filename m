Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236842;
	b=CHp+f3OaeojqOmT7Nz/NZq63/qZUoaw0ekj97Ztixon83BY9y4EBMG8QEuGJmzgNCqsP
	 i8wL0zHe4FC95dcvKSFMrbu4t3QemhKgP6FnqUXuOtEwQkTS2FO0iQ3iYdgTqm9EV/S56
	 GYpH/Oy3jLLk1jY0VYcptBbxj5LL9bART1zLnLxE3E7vzodfqEQaZCdyr50VtgmGOaKJh
	 itrEdYaka9xdQUewFspHSi1pLfm1QTk/i+L3jURnbU+JyhxNuRjgeuc49cczmOOJcUrzq
	 3zWuoUZvVr3igesA/B0M4fDdJKbnCz9xCZpDV48vCY/kzEKXG+ix17iyp+m4vz6tjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236842;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META:
	 X-Rspamd-Queue-Id;
	bh=lLvUWwk45tbuuIngvg+vz2avoO8ur5S8RAGYvGG4cyg=;
	b=nysFhlva25n6n2J5Mhjusv641RUM7BHPx01TrzSTw9C9tM5ATqb6YSpoTeCbfu6UPSmI
	 16+Dq6viqMgmA7V1DbsPtVTAhDSAFJERSBm6oc9eSbfhOsJAhKfHRQ0neD5zCIAP980N6
	 4fDb+H6CQNh1FPj+xK1GR6nXeR+LPxJfggZA/61M0wGTt249vTMtbmwIUpl5JkxTovYjc
	 7RK7hxv+wcbls7sRILY1yHZ5cY7IVKTKOYrrptzZBX1YI2XWyiplMDDpIPehxdV7Y9ODn
	 oGlaPuDHbmxVTTqJVpVv4f3nao1zvo0++l92klKvddn2as0Ac/WtOYV/6awK3Go/z2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=XZKDlY5h;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B770606A31D
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 08:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B770606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=XZKDlY5h
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jntZk6jTwzMlrs;
	Mon, 14 Dec 2026 09:27:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797236837;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lLvUWwk45tbuuIngvg+vz2avoO8ur5S8RAGYvGG4cyg=;
	b=XZKDlY5hyeXyu4r3TuoPenFpiUuzyInPfUvXuSiLQ6NbvWTsEGD66roq54H+HTxjKBMv5x
	mGLIqZcS03/qpv/66Zo7jI7Ug5oj1f4nX746zIlvtVvcnj5FEgTeDdjfTPEBIlcjon84YA
	oB1vJVNUsPFib5wsCTIlev+mCL7AtKHRTJ6wPnzY+2RE4PG7SmMZ5OIyfoDiL6gMxMgwiL
	HaZp/RnVpDvSzEMrcbHUCN4ZklnQ0Ywb2gH7laNH9+747rtfgDuaN77U5jxWUqeCBIfxKO
	4b30r8VLfyzNuWBsBhRBkb8dzEW9QG2X0TWbILC0aV0h4g6ItvwRTMsHbhtLvA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of lbckmnn@mailbox.org designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=lbckmnn@mailbox.org
Date: Mon, 14 Dec 2026 09:26:57 +0100
From: Lukas Beckmann <lbckmnn@mailbox.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Message-ID: <ax-nJgz1ks7sE82U@lukas-arch>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
 <20261213184619.GA2106@sol>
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
In-Reply-To: <20261213184619.GA2106@sol>
X-MBO-RS-ID: 1112d6ba008acb29d1a
X-MBO-RS-META: qecpykdbokbmum731nu5yk1rmxp96oww
X-Rspamd-Queue-Id: 4jntZk6jTwzMlrs

On Sun, Dec 13, 2026 at 10:46:19AM -0800, Eric Biggers wrote:
> [ +Cc x86@kernel.org ]
> 
> On Sun, Dec 13, 2026 at 06:59:21PM +0100, Lukas Beckmann wrote:
...
> > 
> > Throughput was tested on a (PREEMPT_RT) system with an Intel Atom
> > x7425E. Since the existing benchmark is capped at 16KiB (only 4 chunks),
> > the 1MiB length was added locally. The CPU frequency was fixed to 2 GHz.
> > In general there seems to be a slight performance decrease.
> > 
> > Throughput (median of 9 runs) in MB/s: 
> > 
> >        SHA-256 (SHA-NI)    SHA-256 (AVX2)   SHA-256 (SSSE3)
> >     len   before  after     before  after     before  after
> >      64      307    305         93     93         80     79
> >     128      496    495        136    136        112    112
> >     256      718    718        174    174        140    140
> >      4K     1235   1235        235    235        184    184
> >      1M     1297   1294        239    238        187    187
> > 
> >         SHA-512 (AVX2)  SHA-512 (SSSE3)
> >     len  before  after    before  after
> >      64     139    138       117    115
> >     128     157    156       129    129    
> >     256     223    223       181    180
> >      4K     370    370       291    291
> >      1M     382    381       303    303
> > 
> 
> Thanks.  It's annoying that x86 kernel-mode FPU is non-preemptible
> (compared to arm64 where it's preemptible), even on PREEMPT_RT.  And of
> course the vast majority of users of hashing in the kernel don't pass
> lengths that run into this.  But sure, I guess we do need to limit
> these, due to the use cases you mentioned.  It's been done for some of
> the algorithms already, but others including SHA-* have never had it.
>
Yes, adding the chunking here felt a bit "wrong" to be honest. At least
for the SHA-256 and SHA-512 functions, I think realtime workloads are
able to isolate themselfes from the existing callers with CPU isolation,
but there probably should be some upper limit.

> Do you think 4 KiB is the right number (3.1 μs at 1235 MB/s SHA-256, or
> 11.0 μs at 370 MB/s SHA-256)?  Some of the existing code uses 4 KiB, but
> I think it was fairly arbitrary, and it doesn't really account for how
> fast these algorithms actually are when acceleration is available.
> 
> You cited gf128hash_blocks_x86() using 4 KiB, but I'm actually bumping
> that up to 32 KiB in
> https://lore.kernel.org/linux-crypto/20261129200245.146503-1-ebiggers@kernel.org/
> 
Ah sorry, I started working on this a month ago and missed that during
rebasing.

> However, GHASH is typically over 10x faster than SHA-256, and on my
> system it will be 39348 MB/s which is only 0.8 μs per 32 KiB (granted,
> that's with a desktop CPU with AVX-512; elsewhere it's slower).  So
> maybe because of the speed difference, 32 KiB makes sense for GHASH
> whereas 4 KiB makes sense for SHA-256.  But there are speed differences
> everywhere else too, and the 4 KiB was a guess in the first place.
> 
> I'm wondering if you have any sort of specific number for the max μs per
> non-preemptible section that would be considered acceptable.  If there
> was, we could be a bit more methodical in how we set these.
>

Yes, that makes sense.

In [1] (the thread regarding the commit I cited) 20 us was proposed as
"ballpark upper bound" for this.

On the Atom x7425E at 2 GHz 4096 results in:

Implementation  Throughput  single FPU section

SHA256 (SHA-NI) 1235 MB/s   3.1 us
SHA256 (AVX2)   235 MB/s    16.62 us
SHA256 (SSSE3)  184 MB/s    21.23 us

SHA512 (AVX2)   370 MB/s    10.56 us
SHA512 (SSSE3)  291 MB/s    13.42 us

So SHA256 (SSSE3) is already aligned with the 20 us on this system.

Would you want to use different numbers (depending on the
implementation)? E.g. 4 KiB for AVX2 and SSSE3 and a larger size for
SHA-NI? 

Throughput probably varies quite a bit between different CPUs so we
would need to decide which CPU is the slowest one we size the chunks
for. I can run the benchmarks on the CPUs I have access to and also
check how much performance improvement a higher chunk size for e.g.
SHA-NI even has. At least in the benchmark above, having no chunk size
at all for SHA-NI is only about 0.2% (1297 MB/s vs 1294 MB/s) faster
than 4096 which is probably still within the run-to-run noise. 

[1] https://lore.kernel.org/all/CAMj1kXGRNCEkTFPGM03h1N+HtOiLVMcm89UJYMZcuWjyFAp5Ag@mail.gmail.com/
> - Eric

Thanks, 
Lukas
