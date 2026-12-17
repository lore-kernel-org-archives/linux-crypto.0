Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550726;
	b=4ZT7RNPKAXnQc4YZlNdmTbTH+C8Gj0BPter2Oqf73RxyswtesGmXFtfkcC6DSXTFpr54
	 avA6yo4Gu8/u2ADyq2bGEisarWEf7AmIuWElesxFaGIwUJtnhvvAJpjVuuvsOERPr+BJz
	 H3eSNPFHzxSQcQ1bBz6W9skdAoUEOenGN2AHF/gMblP8P/VWA/7UYLv98pjq/EmjCpwKi
	 NMkCOTHZmBIj+kaEk8JWHsXbpsu33R1YjmH+Tj4gMgQ8hTRQAEF1dUU7PotJLSoSzYAbS
	 lX2On2JTaPZ5KTtPw1sMOKRfkqZG0q8IdgEkCgbWf3xSok+nq5Jk4Kf2yyTqA83HfEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550726;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=fW1fMEAdEwm3RSr0/iDI2ZrxE0vnggjjXS+wvPAQ224=;
	b=GgIHdOi4hhueg7qXjWWKd9B33kuTQU7IWcTTGnO6WTT247uM+RH4kvDOBuhrFTKyp0ZR
	 WwNGY/yKgrX9ltoYaFbUVWEdf8K4O6gZkEvJLk4YtHe3UEXVsLb/7wqhoL/CVb+K4HfGW
	 yTbjfC0jGguV443IbnmCRjyhQV0x3Gc9HcxgVqECk94cCfqvEcHg+TvaSrs/O/W9pU7x9
	 Z2h1YmRu6KFAa9Cvi2xeNO2KRBk4og/GyU9JKXzRCfW4MVZHEKziWA6kcdWRE6oQ0k/R1
	 zwBDNDfjcsdIRa9G0uvZFl/+5cCusAG0sCAJ5m0E/Nc0XSzPdSzvbfhJqibOYuVd6hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHN1mPPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC64606A31D;
	Thu, 17 Dec 2026 23:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHN1mPPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0401F000D9;
	Thu, 17 Dec 2026 23:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550725;
	bh=fW1fMEAdEwm3RSr0/iDI2ZrxE0vnggjjXS+wvPAQ224=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gHN1mPPCb0+ga8ZRPt3NAqR4n0eLV7RtCEVHIYtbtAVrIfYF5HMcnG6DiQsdOM7gF
	 W+JBM4QSbbYUlzX3wdGK4YkXVjuZ39HAdm01LB5axkcp67toeGEIbJr3X2SlqO2mLQ
	 rwOT3P2yfx1xzLA7O5MTw8kU/9XA5qYBc2eonv2FLNJB7jvxGCqIyM/UrKBGBrcave
	 7WLl9Dmg7PslL780g64fsU1LXcPhyZ5+cnMnBr3ZZaIBsEA/C1gTbQNinu6Zo1biID
	 5K7xt+l3zGHvYgt7CN6dk1Qn5Y4S6+VEIayS8IKMjwFOoYlMAkWkLQY86fwi6y/t1D
	 EDIaMsTM2MaXw==
Date: Thu, 17 Dec 2026 23:38:44 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Lukas Beckmann <lbckmnn@mailbox.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha2: Limit FPU sections to 4 KiB
Message-ID: <20261217233844.GC1493153@google.com>
References: <20261213-b4-x86-sha-fpu-chunking-v1-0-2e5de73b7e92@mailbox.org>
 <20261213184619.GA2106@sol>
 <20261217141014.yUYAtdbC@linutronix.de>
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
In-Reply-To: <20261217141014.yUYAtdbC@linutronix.de>

On Thu, Dec 17, 2026 at 03:10:14PM +0100, Sebastian Andrzej Siewior wrote:
> > Do you think 4 KiB is the right number (3.1 μs at 1235 MB/s SHA-256, or
> > 11.0 μs at 370 MB/s SHA-256)?  Some of the existing code uses 4 KiB, but
> > I think it was fairly arbitrary, and it doesn't really account for how
> > fast these algorithms actually are when acceleration is available.
> 
> 4KiB is usually chosen because the crypto code does also scatter/ gather
> page walk which bounded by page size. During the page walk we need to be
> able to sleep (on PREEMPT_RT) so we ended up dropping the FPU between
> each page.

Historically yes, but in !CONFIG_HIGHMEM configurations there's no
longer any other reason the steps of the scatterlist walks have to be
limited to PAGE_SIZE.  I left in the clamping to PAGE_SIZE anyway (see
scatterwalk_clamp()) to preserve the old limit for now, but it's now an
artificial limit retained purely for the FPU/SIMD issue.  And of course
PAGE_SIZE varies by architecture, so it's an odd limit to use.

(Also, the sleeping you refer to is caused by skcipher_walk's dynamic
memory allocations.  That's being fixed in new code such as crypto/aes.c
which does the scatterlist walk with no dynamic memory allocations.)

- Eric
