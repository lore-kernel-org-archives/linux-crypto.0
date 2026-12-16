Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450386;
	b=O+xvLUQpkEH1+LnBDtUVkxyxwqI+ou1SeBWOlCiF4lNidFTI4PWvIWUnZ3zMRfUe1scW
	 oTj7Fo8ktHRt5RRu+BHXrzXHSJA9WSHwq1lHUXbeL1xWoc6+PXjzuReL24J5rdbso8F3X
	 1ifZwxgzTwIV7FmV/bM/Dvgjk6wiPWf1h5b3neCptIMYd7h68tkruqKQRvs/I78gay9rQ
	 UGu2w83VQOEfsP+i2CcRW9/Rq4csmltRcUa1o5IRyGuihoUtbMuoVxWpLSbMeCFz3lL0v
	 vW8YJYIFNF1azFdoJT79Hkn3BbegY4PERX91kpAAwrYJMcavN5Jlsv6pOi0mwU0oHIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450386;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=JoKX5L79dmyugmSz7BK+fefNkZuxVaXIvgvYzq+Ub5Y=;
	b=qss2yZogSpjYx8GF4FTsiychj1sF0p/Tq6Fbb/GXxIpAOqJquxQcBZCvUVlpNOS+MSNB
	 VN1BQpUQ7QdBixqHJKU2Cg+TDXoJ/oObiztkJ2qQz8ShaYKg//qP0vhxi0rYt24hZUw14
	 XojY9IR+O4+0eJlk3jQK81cDETVbaPxxrlAdqcYRdyNGyp6T8pcTcxeZSx9vpKNOiRvt9
	 0ZhmbPW27wifFB4xpVdiLxHuYDOGhBLH3vz10K7hWyFNopdlCylwpFDtBFK1UdQ/X6HC0
	 GFPve+qhffsCsUwyq5ntychhJcE2n2YT2LlvbxG0uuon2Xh39RaiMyua93UoIHxMyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu9kmCqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE09606A31D;
	Wed, 16 Dec 2026 19:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu9kmCqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2F11F01562;
	Wed, 16 Dec 2026 19:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450386;
	bh=JoKX5L79dmyugmSz7BK+fefNkZuxVaXIvgvYzq+Ub5Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lu9kmCqDbmF0aJ1TWuSEo/LhMla/CUrhn0TVWPDCOIPonh4qEKDjENujtzUpCCewg
	 OkZ+5mEAHsU3xWO4ZXKROzRrfHp4YRA9OET8qtC8j6b6XwbCywM2zG/vvP5PvocZ9n
	 rK7URuaXVee1x7T3jcbB2k57EHxk6NdfNe/9MlaQz6VvKB7we92ZDM8Ddrn4rmQhVg
	 kQXS3HcPcp3kEmBLgowmjeOsgwsDL7slvlz8R/daUXo94JK+rSyKBPNGrEFBC2Z7TM
	 XQ3+IT6g514niCzE4E0dt+gDFRz9j/FPsY8jANSgjcr8/JQJwGFh6AtqPZ96Ap3cSb
	 gp2V27l2vEO1Q==
Date: Wed, 16 Dec 2026 11:46:24 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Lukas Beckmann <lbckmnn@mailbox.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org
Subject: Re: [PATCH] lib/crc: x86: Yield kernel-mode FPU section occasionally
Message-ID: <20261216194624.GB2008@quark>
References: <20261215064944.567323-1-ebiggers@kernel.org>
 <ayLVXy4yWkw3-I8y@lukas-arch>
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
In-Reply-To: <ayLVXy4yWkw3-I8y@lukas-arch>

On Wed, Dec 16, 2026 at 07:15:59PM +0100, Lukas Beckmann wrote:
> On Mon, Dec 14, 2026 at 10:49:44PM -0800, Eric Biggers wrote:
> > Since x86 kernel-mode FPU sections are non-preemptible (and also disable
> > softirqs), limit kernel-mode FPU sections in the CRC library to 32 KiB.
> > 
> > The choice of 32 KiB stays under 20 μs (the target requested at
> > https://lore.kernel.org/r/ax-nJgz1ks7sE82U@lukas-arch/) as long as
> > throughput is at least ~1.6 GB/s, which for CRCs is quite conservative.
> > 
> > Modern x86 CPUs achieve at least ~4 bytes per cycle, now reaching up to
> > ~15 bytes per cycle with 512-bit VPCLMULQDQ.  Based on published
> > instruction timings, the worst cases are old CPUs such as Intel
> > Silvermont, Westmere, Sandy Bridge, and Ivy Bridge, and AMD Bulldozer,
> > Piledriver, and Steamroller, which are limited to roughly 0.8-1.1 bytes
> > per cycle for PCLMULQDQ-based CRCs.  Even on those CPUs at low clock
> > speeds, 32 KiB should stay near or only modestly above the 20 μs target.
> > 
> > Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> 
> Hey Eric, 
> 
> Just fyi, I ran the CRC tests and benchmarks similar to how I did for
> the SHA2 patches on the Atom x7425E (running at 2 GHz).
> There seems to be a bit more run-to-run noise.
> 
> Median of 9 runs, in MB/s
> 
> len = 256
>               before   after  change
> crc32_le        8687    8508   -2.1%
> crc32c          5320    5320   +0.0%
> crc_t10dif      8075    7873   -2.5%
> crc64_be        8171    7949   -2.7%
> crc64_nvme      8894    8730   -1.8%
> 
> len = 4096
>               before   after  change
> crc32_le       15483   15447   -0.2%
> crc32c         14640   14559   -0.6%
> crc_t10dif     15182   15139   -0.3%
> crc64_be       15084   15181   +0.6%
> crc64_nvme     15461   15448   -0.1%
> 
> 
> len = 1048576
>               before   after  change
> crc32_le       15901   15750   -0.9%
> crc32c         14467   14221   -1.7%
> crc_t10dif     15860   15681   -1.1%
> crc64_be       15801   15656   -0.9%
> crc64_nvme     15877   15746   -0.8%
> 
> FPU sections are all well under the 20 µs target.
> 
> Tested-by: Lukas Beckmann <lbckmnn@mailbox.org>
> Reviewed-by: Lukas Beckmann <lbckmnn@mailbox.org>
> 
> if you want them :)

Thanks for testing it!

I applied this patch to crc-next.

- Eric
