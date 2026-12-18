Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581509;
	b=e21hQ3GgvvgVI4HfrriPsnO9Hf4AK6dg4ZK0nVYTjo7ZD3mSZDLUp5K5+QACxhs/VFaZ
	 WHfJh1pq7w7CsQtVYvqR+QK6Cw2wWsV+qUZjcRkhD7HLYuDT3sfdXTTcjNoSJr/RYzkKC
	 nEYjrckG9HC8lPqoCzlVGwr2nptY3ouXOYLWjzVsJE4/VUIXknBYlPL7emV3zchW3kAEv
	 ZlPMTbpiNyqV8q4n14WqAp63avvpvvt2JHNOjEzByjqyqOUD73bWs8VrJTLb82pCgod+2
	 k9hbGqXQeLY5tqhTgGnFaBmAApmFqCO95exIjUy997h0wgqaeCZsG5xM1ECCPtLPXIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581509;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FOpkiuYE2gxZwdaZZVc2UZDQVlIb+yhFkfdA18NIAA4=;
	b=bpU4TiCgKMzDJOLR4KwyGIpniVw86/8g5TR65MV/xuhntICT1YmkDSUPB588YW4dxtlA
	 bkHuvSS4U/BXtbaHCOY6AchZLoN9jEDrPlXxF910nKvR/PTpoxXBOF1MS34rAGkBxO71+
	 k0UB1cRBUT0xB+MR2t0ChEnm4iFYo78mKmbPHJP9QUXsx2bfIIpFNPHulZ+HcUe34mbfj
	 a2EgFWDluw65AUmQuV1APJ7BIxcTiGnD1PanXF/QnkkOAuWxeMHmzdMq50EW7ZJyWPXND
	 0rwiLU/PImLGA7lcTNDwD3ax0J5q+8PBSGk35NQhNl1mpjWhSg2Ke9hQR2LB7ZVjkFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YQeVewq5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mxDR4QH5;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173E9606A32D
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 08:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YQeVewq5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mxDR4QH5
Date: Fri, 18 Dec 2026 09:11:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797581507;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FOpkiuYE2gxZwdaZZVc2UZDQVlIb+yhFkfdA18NIAA4=;
	b=YQeVewq5awPrfHLehzXRMAZjDBtdTzMVjheh8yOAEmldpNDkc7BUbLdJl8orXuZRLYTaMf
	cMQ+7FG8ibWSFQDQSVCFnSYLEFBJu/bRU3zo/AjIBC9Hf2ngLI9mtfXPafgwLiEtx7SE40
	cOr4Cl/f5ifvlzyPlQpOXSyeBFDdVFdtSwQ8O494qhsrUuCEcfzCKpvA58rJn4vrsSyV4I
	aCMCdr77MMoL2aVTPEG3741guDrBPmU9vu3IG9FG6OkaLJdsL7NrQUyCk5DfYFabNjPAOY
	uWZcbxjl/zjPj6CBB7DwAvXMkv4YotQRHi/iFeAlou/qSJ4mF5rLHuWG7nfSuQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797581507;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FOpkiuYE2gxZwdaZZVc2UZDQVlIb+yhFkfdA18NIAA4=;
	b=mxDR4QH57TOwboCQLpNp00R5txSyaYcdFjrpHyf+pD1okl5X+uLZEBTzp+pQFlBHFLUscG
	4EqUrw1s7Xd7WiBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Lukas Beckmann <lbckmnn@mailbox.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Message-ID: <20261218081145.Tp1nRCpt@linutronix.de>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
 <20261213184619.GA2106@sol>
 <20261217141014.yUYAtdbC@linutronix.de>
 <20261217233844.GC1493153@google.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261217233844.GC1493153@google.com>

On 2026-12-17 23:38:44 [+0000], Eric Biggers wrote:
> On Thu, Dec 17, 2026 at 03:10:14PM +0100, Sebastian Andrzej Siewior wrote:
> > > Do you think 4 KiB is the right number (3.1 =CE=BCs at 1235 MB/s SHA-=
256, or
> > > 11.0 =CE=BCs at 370 MB/s SHA-256)?  Some of the existing code uses 4 =
KiB, but
> > > I think it was fairly arbitrary, and it doesn't really account for how
> > > fast these algorithms actually are when acceleration is available.
> >=20
> > 4KiB is usually chosen because the crypto code does also scatter/ gather
> > page walk which bounded by page size. During the page walk we need to be
> > able to sleep (on PREEMPT_RT) so we ended up dropping the FPU between
> > each page.
>=20
> Historically yes, but in !CONFIG_HIGHMEM configurations there's no
> longer any other reason the steps of the scatterlist walks have to be
> limited to PAGE_SIZE.  I left in the clamping to PAGE_SIZE anyway (see
> scatterwalk_clamp()) to preserve the old limit for now, but it's now an
> artificial limit retained purely for the FPU/SIMD issue.  And of course
> PAGE_SIZE varies by architecture, so it's an odd limit to use.

Yes. It was a reasonable limit at the time :) For lower sizes the
performance gets often worse if you have to leave the assembly and
reload all registers. The 4KiB looked a like a good compromise. Yes
there are larger pages but no yelling so far.
Even for !RT it is probably not ideal to have long preempt-off phases
here.
If you intend not to have a limit here I would suggest to introduce
ARCH_HAS_PREEMPTIBLE_FPU and lift this restriction there. X86 could
follow arm64's example.

> (Also, the sleeping you refer to is caused by skcipher_walk's dynamic
> memory allocations.  That's being fixed in new code such as crypto/aes.c
> which does the scatterlist walk with no dynamic memory allocations.)

I see.

> - Eric

Sebastian
