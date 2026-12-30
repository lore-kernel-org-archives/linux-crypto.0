Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656116;
	b=BDV32wZFXAACqWLqaMlkcw5/RC2ycMvjuQCjW3puRYJCZtmLXx7vd2h0EgzMFzLz0INC
	 jPxYBvS7FmNT/BrPTQD7Rh+bNFYJacYqCp8W7TQKmro9Gi+hkqM150HQ4C1mUP3n/gGHp
	 wFTaIiYB0/Hp8g1HPpKNOoDSVb595mxCxH/HRwp8stcWR6+V6DppsFQTk6SeVcMB7rtYv
	 pmqWT/aZmgcYZIpvwqv0nWE/54fPhCjqa+B2S2K9buua7pX0d0Inc6oT4m3L1H8OfhjuZ
	 61GOGBuCnSfKBQ/Z0YlxmW9hEa0eqJNzyKlF4rAyW338HKYCU45S9GQ869AdpmxH/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=E2Mpd7U0fAXOZcL0+TJZ+qORn3KO8ns+mtvhkVThty4=;
	b=W2ipur1CSslxOaZWTORMhfzcppalYO9zlYtlvl4q/VhuflhekRgd7flbF78wgiFoU7V6
	 LXRTSBKAcWtsLRpatY0yljn8SiuxoVL5U3/DAri/vvgR/IMnIOuDmILG43ApO+0MzdGZS
	 eRgi12n93ZQA4Kjdl5Yt3CYLMihGRchUkgTm49HpufJ3DXX5szq8YtNl493SLXrF2Sxdw
	 BOJeaqLIhQc2wXAe4HmdCqYaYCmwIiB9qeYooOhSbJC7QQdiLXRaullLitteDg5xhjHcu
	 n5pCDGLWNGs80fCGXH6ysdrZFJMK3TPrSVMO1glrr8Mfm9rGXUshGyx23rAltxxTMQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEuAaiYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1925606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 18:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEuAaiYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519A01F000DB;
	Wed, 30 Dec 2026 18:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656116;
	bh=E2Mpd7U0fAXOZcL0+TJZ+qORn3KO8ns+mtvhkVThty4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kEuAaiYF5E1j6KM0LSPihMYKgyporzBxm69FIzHoBw0+9Vdjz/LDrzgGIg6GHqBtn
	 OPKpzJ02Ig39hSCI/B63gbx2PhVnzoPqHvZ0PnbA0AfJCEsfH1e6OxLSM6YbxhYPKl
	 Iv1xOgF2kDwu/hKUe+8bpPdlSIoMAqfNY5426zYDlTdhqtLAoGvX1wixEtjjDTq1kf
	 sl4jvpXWC+Lh43WmCcAZq1n7VMKmpL0FUzmCzMd5bjwB86MBhK+UqXKpOIPpk+v5Cx
	 4XV2E7sdnZvJ8ViK7yFoXaF9Iw8yMpXGinlRL0yfhLOiz1vM5Tjrz7Eskdg/NcyD8X
	 zzptFRVnXyP0Q==
Date: Wed, 30 Dec 2026 10:41:54 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shreesh Adiga <16567adigashreesh@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing
 bytes
Message-ID: <20261230184154.GA2498@sol>
References: <20261220133943.1347593-1-16567adigashreesh@gmail.com>
 <20261223203401.GG6642@quark>
 <CA+-x59ZhefHq_B7fZzfN0=MNJzUmRcKC9ta7ZPp4LCmSBbUNjg@mail.gmail.com>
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
In-Reply-To: <CA+-x59ZhefHq_B7fZzfN0=MNJzUmRcKC9ta7ZPp4LCmSBbUNjg@mail.gmail.com>

On Thu, Dec 24, 2026 at 11:40:49AM +0530, Shreesh Adiga wrote:
> Hi Eric,
> 
> On Thu, Dec 24, 2026 at 2:04 AM Eric Biggers <ebiggers@kernel.org> wrote:
> >
> > On Sun, Dec 20, 2026 at 07:09:42PM +0530, Shreesh Adiga wrote:
> > > Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and use
> > > tbl with bswap_mask like x86 does with pshufb for reversing the bytes
> > > of a vector to perform equivalent of rev64+ext.
> > >
> > > This improves performance for 4kB input size and observed around 15-20%
> > > speedup on Cortex-X925, X4, A720 cores using userspace benchmark
> > > for the same logic.
> >
> > Could you clarify whether these results are for the p64 path, the p8
> > path, or both?  It would also be helpful to test smaller input sizes
> > such as 16, 64, 255, and 512 bytes, since this adds prologue overhead on
> > every call.  If you can run a kernel on that hardware,
> > CONFIG_CRC_BENCHMARK in crc_kunit benchmarks a full range of sizes.
> The speedup seems to hold for p64, for p8 it is lesser (around 5%).
> The 16 byte case seems to be slightly slower given it only uses tbl
> once, 64 bytes and above seems to be better with tbl.
> Given that it is based on a C implementation which doesn't map to same
> asm, it might not be exactly accurate.
> I only have an Android device without root access, so can't run custom
> kernel to try the crc_kunit accurately :(
> 
> > > +     // bswap_mask = {0xf, 0xe, ..., 0x0}, the tbl indices for reversing
> > > +     // the bytes of a vector. The first 16 bytes of .Lbyteshift_table are
> > > +     // {0xff, 0xfe, ..., 0xf0}, so load from that and clear high nibble.
> > > +     adr_l           byteshift_ptr, .Lbyteshift_table
> > > +     movi            v8.16b, #0xf
> > > +     ld1             {bswap_mask.16b}, [byteshift_ptr]
> > > +     and             bswap_mask.16b, bswap_mask.16b, v8.16b
> >
> > Since crc_t10dif_pmull is expanded twice, movi + and adds 16 bytes of
> > .text to save 16 bytes of .rodata, while adding extra instructions and
> > latency to every call.  Did you consider storing a dedicated 16-byte
> > .Lbswap_mask constant instead, or did reusing .Lbyteshift_table measure
> > better due to cache footprint?
> I observed that we have 96 bytes of fold constants and 32 bytes of the
> byteshift_table. So I thought we could reuse it instead of adding
> another table which is only used once. I didn't really observe any
> measurable difference in both approaches given that it is done only
> once at startup and amounts to a couple of clock cycles only, even for
> small 16b cases.
> 
> At this point I think for reducing latency we can use another
> dedicated 16b .Lbswap_mask storage and avoid movi + and. Kindly let me
> know your thoughts on whether that is sufficient or if we should move
> loading bswap_mask inside the 128b loop only.

I think the dedicated .Lbswap_mask would be better, as long as it's
placed before .Lbyteshift_table.

- Eric
