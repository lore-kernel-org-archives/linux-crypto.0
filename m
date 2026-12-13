Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797141804;
	b=GVp5nGVZY4PwbaXtlyqrmGmN3b01qfLbXAnjAnI8GqrwL3dEzR4aT3hrna03Ww2SxG9x
	 mYfqTNfb3u2yiwSTBZtAZIaKe18RLSbwYIYbXx9i5srHqE6mc4N3WsjSeIVtLC5I+N6UA
	 dB/zoWA/KRzbCsuog7XrJJW8ySL3rA5pLFNDKrMyhr5mJZnnbV9bqASqX9gnsiI1t/BC3
	 NC1+3G9Exh4q9DdLJcTsOCKfRtpTQY2rlCqxEPzcEoV7Gxj64022z+0vXqI/qmc4P1DL/
	 3tUtV9Y20OcCAn4nFeVGCd03AhtXajHz1wAREcBzXxyLhYWL2gTVyoKLrF5d1Mi9RVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=M/DVF+8e5g1NCbV5pZlTkpOT0Xw5cWy5eyLrLPQ9z7c=;
	b=X+eXVk3jbfuYd3LM1sQQX5emMCIyP4ZppQE9bBCgct4eOG+RhjD3onDkrUvsSaxcdz0M
	 Xu4keOuQ1D990hy59mbcpZ3g2rh44DtVnxVEDZHlBGX1rMssFBE3wt8Z1YEgFYqfL8EqK
	 1aSAsWx+iilAdX2JNu/kx2tmdng5hk5urvpAuMzam8eqB1QZ4mpEiBkeoUU3qOTCqQYYl
	 dQiQs084H4EzmoWJaCjjZv3G0cfN7Ovl9sTX0SFolxkG39ie8P+bySSobXfLayLFOoe2L
	 bq7t981lGcmj9yfnA4m+DIEEISpVTXR2cYIBsHIQaXu9B7SARp2WtSJyWb0TuI2oysw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHNI5gKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763B4606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 06:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 763B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHNI5gKv
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1690405a12.1
        for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 22:03:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797141803; cv=none;
        d=google.com; s=arc-20260327;
        b=jWhchrVb3BqGOWVcnAgekNDP1KlTxUmKeFhcKOE93wf4p7oqOvBJgQfu3lO1CDNnX5
         ywN+Bq40aJqU36gj27sZI3PsxeffNv7QSSbqVa4hX9pRoZ1BAkPNOfsnwCr4/896A9lW
         Mprq7Lj3m42whN5b06c/CLdP4clfBjCZxdx6eBwB2AQV/zjJd+zE3vC4tMuXs6aQ+BrO
         Eu3e7zU6PbtHMonygHgEr0VVEc1O7tT/uaXWNqZPfMOS0yjXEcvjFKJx1YmliCNamjIo
         RKiNqnaBbLFj509UCXegW3Kkbw42DNoRp3fYb0uHSgK40QJxS8hN8hH7qdkhZJeYzX8E
         bFTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M/DVF+8e5g1NCbV5pZlTkpOT0Xw5cWy5eyLrLPQ9z7c=;
        fh=6Iv/oOdp3ekPmtDXNC77p5Xpb/njmNBc1ngoFntEFQo=;
        b=GkqHsErK1cj3tl0/FEjYOsRVZxhgLudgYKU+mCvH+PrsJYgIxOkAmlF8KZvG5KliGD
         M+G8lEcI/WbTC+WuBwm7JETpgqdH2XWAKVzbqAmhf6mbEfhR87V2ti8Gf7PgKSv+uXuX
         +9o9FL1xnzAckm0/7XBfR6EOk3HH862XN29atjBkYjP/LSVQbojJE8tFt9bDQh5BOEgP
         DPbs6PVMf9rz1B0812XVkt8AoeI/pokXCKEnJzMOmPlaDI9c5tNe5SEVZ+2dL0qEmzXd
         xOEfGUSIckO0SmMEOgTcqkNYNegDQreD/lxBb2uiH4cCLS55E1552dAJt1IYE7TFJaZp
         Lt2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797141803; x=1797746603; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/DVF+8e5g1NCbV5pZlTkpOT0Xw5cWy5eyLrLPQ9z7c=;
        b=OHNI5gKvnOyDV77idXIVqZ2t/Nv0XlSbcW8w+Ew3euVGfrI8GlipBEjarmUsmwLhb3
         txWBQFSjRM4u087QLu9uK0NBzftCYIX3wteV843Fekzm43W7RpmTCk1/i9lch3fV18w8
         wPCQmZdqpvPsCPMUNaqKcRTL3iUqR3u/rCYpi5l6r/yTMwH450jStQ2TUQYCZqvwEeOx
         z0I1fRiAgjFyYJ0TPi/D22ntx68mdcYDiRB/QGl1JdeqxObpBJYe9IHhg9PdxXTS/S1U
         zVW51c1ICzcxEsaeyknl8ifo+9XMvkQ7gCS28Raf9/zECKUKEn0bf4UnuLY5KFpBT/E2
         X/qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797141803; x=1797746603;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/DVF+8e5g1NCbV5pZlTkpOT0Xw5cWy5eyLrLPQ9z7c=;
        b=2o7agPrQSrgVLct0ph6l5+2z4J4ebSRSQ31f9AB4bFJnM0DzKa6AvgNg0wE93Ny3rs
         oxTXOAMBPPC51KmHkrGXMI+QTSVr3dTytoKGb3U1vkxGdwVkU5sUHhiXJI4HpYsncGXk
         uWNsw0StWpNQeYcotFP88z3EF2bM/qbO6Lj/zvT219v9w7ApdysgLenrUHru5GQMFd5h
         4jntjZECkCJ7HGwoALRkBf8zAWwZ9IQyRSK2oV0cIXz4R1Yr24kxRyIHwhunrIrwMgGl
         YptVpjaR31JKvYVn/aQNmce/YlkVVysOv+YeV7cfGZM58uSefdsfnHa6Hy8BmdHv8nrZ
         m7yA==
X-Forwarded-Encrypted: i=1; AL+hErHa6T27GD1nNgbzDCtFSTC8vPg6TwRRVE+NcVG1us9lnON1uuHd3pbM2El96gDfjHVQz1LhjH0Sl04eVww=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ccvhutc+3huFJ8Or5uaPf8ev4/736KotPFQFIX1p8IkG5cUv7
	EdS9OEeIHAb61vdpN7voIFkUdkPo9eynaSU2/YHMsedI7mG/k5aOjR2k0fvhv1/7bD4GZt70Aqe
	QlpGBUmReoVcfd4jp1/YKnikVJcWfWYc=
X-Gm-Gg: AZFdTZeEEyJ9qEDLoCkDeFim/82gkRk83oD42Qk07b7Fn4Yh95FJMCZ5UxorzwQSixH
	XvLJhZpb6X899XsX5J+dg5QbvsNMNimMG/9IrCdMJFZ87Ysx9JbTF3fg8iCRKjfYlHS8OIXHrgm
	3X6M/34CNsu9AXBgm1dfo/tU3sNtBwVK35auCUuvf30KiUB8o/lURDRBBp6OFkY7cXBfvir+2dE
	xjV17YQ8V2+Wsarcz8R9mtRAE3XUPSqoSXxaaCtnmLnqw0c6kINUuSCpTwD8wWgCf2igJRpC2eS
	cahfTY2S5l8ie08JmtNY214Fe4pp+tbSNCVbRRlQV/hc/TTT2j4cl3zvfOIGiSQslm+j44Ujmsl
	sYTG+U1DTR5b16ANTbR//WwHaEnd8Oqpalizb14RS0O03q9Ve67EvSgnrUV0=
X-Received: by 2002:a17:907:9494:b0:c51:3b09:f7f8 with SMTP id
 a640c23a62f3a-c55f3971c31mr138868166b.25.1797141802593; Sat, 12 Dec 2026
 22:03:22 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212152328.1326895-1-16567adigashreesh@gmail.com> <20261212210749.GB8422@quark>
In-Reply-To: <20261212210749.GB8422@quark>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Sun, 13 Dec 2026 11:33:10 +0530
X-Gm-Features: Aa3M54ov5MgwUc8WoGsfRV9HzUB1dZd01yY1Ixn14577PIODumzCZ2j2Tv4aY8g
Message-ID: <CA+-x59bPi-6DA9vH79yzCB3Z01PA4VduQSeJqxhaYZzAgh0gMg@mail.gmail.com>
Subject: Re: [PATCH] lib/crc: Improve Barrett reduction for arm and arm64 CRC-T10DIF
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Eric,

On Sun, Dec 13, 2026 at 2:37=E2=80=AFAM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sat, Dec 12, 2026 at 08:53:27PM +0530, Shreesh Adiga wrote:
> > Use 64-bit polynomial structure to implement the Barrett reduction
> > sequence with 3 PMULL rather than 4. This is based on x86's
> > implementation and is described in the Intel Whitepaper for 64-bit CRC
> > reduction.
> >
> > The fold constants are kept as 16-bit values, as they are shared with
> > the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic=
,
> > x^128 mod G(x) can't be taken from the 16-byte fold constants, and is
> > kept as a separate final fold constant instead.
> >
> > Also change the Byteshift table to be similar to the crc64_nvme one
> > and replace EOR with 0x80 by bitwise-not MVN which saves one
> > instruction.
> >
> > Tested for correctness using KUnit for AArch32 and AArch64 using QEMU
> > for both PMULL and fallback cases.
> >
> > Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
>
> Thanks.  The math and instructions look right.  At some point I would
> still like to unify the different CRC variants (as x86 has), rather than
> optimizing each one separately.  I would also suggest that
> linux-arm-kernel@lists.infradead.org be Cc'ed on arm / arm64 assembly
> code changes.  Anyway, a few comments below:
Thanks for the review and below suggestions, I've incorporated them in
the v2 revision.
I've cc'ed the linux-arm-kernel@lists.infradead.org as well. Will try
to keep in mind for future as well.
I'm not sure about the unifying the CRC variants at the moment given
that the 3 implementations for crc64_nvme, crc-t10dif and crc32 all
have structurally different implementations like the p8 case here and
interleaving the scalar crc32 instructions in the crc32 case.

> It would be helpful to include before/after benchmark numbers.  I would
> not consider it mandatory in this case, since the 3-pmull reduction is
> known to be better (both from other implementations, and from first
> principles).  But it would be nice to include.
I don't have any ARM device with root access to measure reliably,
hence have omitted it.

One more separate follow-up optimization question in this file: For
reversing the vector after loading 16 bytes, it seem to perform "rev64
v; ext v, v, v #8" sequence in the hot loop. Whereas the x86 version
uses pshufb to reverse vector with [15, 14, ... 1, 0] indices.  Given
that on aarch64 we can load that vector with 3-4 instructions at
routine startup once and then use a single tbl to replace rev64 + ext
which seems to be better on most modern cores, should this be done in
a future follow-up? Only thing I noticed was that in Cortex-A72's
Software optimization guide the TBL has worse latency and no
throughput mentioned compared to rev64+ext sequence. Just wanted to
check if this was already considered and not done due to some perf
reasons.

Thanks,
Shreesh
