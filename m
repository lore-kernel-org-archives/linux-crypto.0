Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027963;
	b=ijqtR+42uMGVStHLGlH5JC7XfyHcZBW4undAb7IJaOppqhDWBhuA5mn2X68xY+PsaHB3
	 r+nIzM5M1nUyf2b6P4v1J4ULUf3ZygdknzRPY71rypk02g6GPpXtsoUVAB9ImOSZ6q6c7
	 rRsqnXmAAzAs3+aD7G1uQQ1bZBMh1M2VjiX+s4hxpa4nadr5IehPr7JM6nibDOvHZqe3a
	 IYkt4GGrf2equtVKZBFeaHZEBS4sOzyW1SnLsiEbWS0pydB9LepFamx8dz61OKV9T8KNB
	 GPdQrOLeqtMGWJqB36fwLP4uHCGc5F2Xhz9iGiDMoRhiuKcK/b/+IJfGyhtaiJvBWWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tVWPY3fp5PyU9RF5SinMbUtvymz6MZ+IfLAOeofjLnY=;
	b=GnG4I8aovT8zaE3Gt3LKHYklAm/6WzRqRz3TIu6ZHLJH3JgXSUb+Mt2rLZ99NbEoaOrw
	 IrkBwndhBQ/nQud4E+JkIYY9TLcTMQJCKVZ1i9E/LaCUIl/k87C65hZCJb7mHG6YhQEDd
	 Bnf0FsO71nRLNF5uA48RFoWYzqm9T06ZZQX2mVgpfZyPyB1neZt9YClhUAnuLwOic1Cmt
	 jCxsalAcJbZTteFV0obdLf1JEnOoekAlwUNCfPUvquoWLTCBiaLRbPZetc33qM8WsynlA
	 hkOrdeD3/Py2Op8YnfyNpDBmHqS4cL1xvc18cI67UZ+y0tR9WoXS8zyXK/sAEANZnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHyw7D+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8F5606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHyw7D+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE531F01563;
	Fri, 11 Dec 2026 22:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027962;
	bh=tVWPY3fp5PyU9RF5SinMbUtvymz6MZ+IfLAOeofjLnY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dHyw7D+GxXmhbZZ4HYQ2nS9hHFcSIzYQzJvRCnZArA5QGjd11RAa2D5SRey76aPM8
	 T8/QX0IOfjDT/LZo5uBEiqTgISaLrd0IPQPrIDOaLVAMHwXRzNYX8RHa58eMzYWrc2
	 3nseNgMv5C0PLjbrJuozzpMCDYwtwoZZViV3aKafuPN9yOGHzWkbUNOe7ViGKlzamE
	 KdnjDy1xJ334CQjZrbew/X2cF3j4eL594STSvT4qfWRl5Rp9u9DBDiYIfQdsbUE9sL
	 wQqVoN+rpo4oLRH2q8D49C4vGhhbsCmMW+vcDBEtGzik33PCBP8XRDFTiDTT+Ds7KY
	 9vblowSAtaOxw==
Message-ID: <sashiko-outbox-264674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] lib/crypto: x86/aes-gcm: Process short associated
 data in one asm call
Reply-To: sashiko-reviews@lists.linux.dev
To: "Antonio Quartulli" <antonio@mandelbit.com>, "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org, "Ard Biesheuvel" <ardb@kernel.org>, "Jason
 A . Donenfeld" <Jason@zx2c4.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, x86@kernel.org
In-Reply-To: <20261211222034.2106918-1-antonio@mandelbit.com>
References: <20261129200245.146503-1-ebiggers@kernel.org>
 <20261205195107.181324-1-antonio@mandelbit.com>
 <20261206022721.GE362402@quark>
 <20261211222034.2106918-1-antonio@mandelbit.com>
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
Date: Fri, 11 Dec 2026 22:26:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] lib/crypto: missing Signed-off-by trailer in commit message
- [Medium] lib/crypto: commit subject and body contradict
  aes_gcm_process_ad_x86() diff
--

commit a37480751405cab3024a913cbed5bce0c45ca0f9
Author: Antonio Quartulli <antonio@mandelbit.com>

> lib/crypto: x86/aes-gcm: Process short associated data in one asm call
>
> On 06/12/2026 03:27, Eric Biggers wrote:
> > Thanks.  Yes, I'd like to optimize the 1 <=3D ad_len <=3D 15 case a bit
> > more.  That was intentionally left for incremental patches to avoid
> > bloating the scope of the series too much (as the libgf128hash arch
> > hooks currently handle full blocks only).  So, thanks for taking it up
> > already.  It likely would make more sense to have it be supported at the
> > libgf128hash layer, but I'll look into it.  Another option (which would
> > be much simpler, though not optimal) is to simply replace the
> > byte-at-a-time XOR loop with a 8 =3D> 4 =3D> 2 =3D> 1 sequence.
>
> Yep, makes sense.
> To help with the choice, I measured the simple option (diff at the
> bottom) against v1 and against the asm in my RFC.
>
> Cycles per one-shot operation (AES-256, 1420 bytes of data, perf stat
> counts over 3M operations in a VM pinned to one Zen 5 core); in
> parentheses the difference to the pre-migration code called directly:
>
>                      decrypt                   encrypt
>                   ad 8        ad 12        ad 8        ad 12
>   v1           520 (+24)    522 (+26)    511 (+12)    514 (+14)
>   8/4/2/1      514 (+17)    514 (+18)    504  (+4)    504  (+5)
>   RFC asm      506 (+10)    505  (+9)    505  (+5)    505  (+5)
>
> The 8/4/2/1 sequence gets encryption to the same level as the asm, but
> recovers only about half of the decryption overhead. Compared with the
> asm it executes ~36 more instructions per decryption and spends ~14
> more cycles per operation with retirement blocked on loads, which fits
> the 8- and 4-byte stores into the accumulator being reloaded as one
> 128-bit vector right after (no store forwarding).
>
> In an ovpn UDP tunnel in the same VM (receiver-bound, 3 rounds, library
> vs direct calls): v1 -1.1%, 8/4/2/1 -1.1% (-0.5% without one low round),
> RFC asm -0.1%.
>
> So the simple version is a fine first step, and the rest of the
> decryption gap goes away once the partial block is loaded straight
> into a register, which a partial-block entry point in libgf128hash
> should give as well.
>
> All three variants pass the aes_gcm KUnit suite
> and my cross-check against the pre-migration code (associated data
> 0..40 bytes, data 0..1420 bytes).
>
> Anyway, I'm happy to run the same tests on whatever you come up with.
>
> Cheers!
>
> The 8 =3D> 4 =3D> 2 =3D> 1 variant as measured, on top of v1:

[Severity: Medium]
Does the commit message match the actual change?

The subject says short associated data is processed in one asm call, but
lib/crypto/x86/aes.h touches no assembly: aes_gcm_process_ad_x86() only
replaces the byte loop with an 8/4/2/1 sequence of unaligned C accesses
before the existing gf128hash_mul_x86_fpu() call.

The body is also an unedited mailing-list reply comparing three variants,
so both the subject and changelog need to be rewritten to describe the C
change actually implemented.

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
merging into the kernel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211222034.2106=
918-1-antonio@mandelbit.com?part=3D1
