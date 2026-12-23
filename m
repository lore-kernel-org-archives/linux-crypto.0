Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993453;
	b=szycLhqk5/7j+itfZRhPcMPSvF2k+Ge1y3fx5Yy4mnM/xMXbswCj91vo8t7dc89ynxpu
	 WetYxoJl177vpsajuEZvEKppW7pi9HIdmfLiVJVZASztEbRjYTosp9c5erIHnznlmWsdU
	 eFjRXpTtw3C50B6H96EDjgVyvbgtMa+3zQJek1oF1IxHSBK2KJKN7wo6Z2K9Igvbq/Ber
	 aBoeIan8wpq3F4zzi640ttjuiq8JiZpwb/z/3RKSNrbwoDm+akmDE4i+2Iqb9nwAwF1tV
	 HN27XD2pUc3LgR3C0+2UYzKM/qXzmFOW/F9Uv0wmoTHwJ6C5wD1kUHnI0q6MxhjgkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Zo2/rSKrEfazw+46MFvySqwVP0XllTr02OU9hFJ9uqg=;
	b=xArpjvsRhmSfjSJKaGbFaSTJ86+qNchZMNX//cnUX/FtADm8nXT8mqTWp9VIJOCh+ITQ
	 BYbyEAzmWLehQx+41h2Zhe0i3O6mLK/WmmFpO1hMNky+bLmI0uRaiESAB3leEHtS9LA2W
	 U7rf37BoWFrgHpRTgm9uiLE6xUi2hDUITw0goqJlkHW6n27fA4Yn6FLh3el7zvVO9Wp/G
	 IhGh2OOZwFssuuF8wWgObLrTpUySZXYrvRMiuB2HhqRusqABD4OnXJbDRqaO0JanBZmOS
	 yu7zsclrfrg9kUOGfUzf/3tF8vWI4Fass8Z+vVe82OklWNO6wK9bUw+++3pGqFzBchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhPaMips;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B94606A31A;
	Wed, 23 Dec 2026 02:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhPaMips
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F132F1F000D9;
	Wed, 23 Dec 2026 02:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797993453;
	bh=Zo2/rSKrEfazw+46MFvySqwVP0XllTr02OU9hFJ9uqg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AhPaMipsYDrEeT4LJp3EOHhgnU3K+m9HPzHBpVQo9qhLX9rwBULp+sB0m3tn1lnyN
	 0E5avh6DtcLB3teOwr2ge6FTn2IfNWwfYjLv0flu4Cxc0IPr+dsHE1CqULgiaxNkK3
	 4htebFm0IzRPj74JgZq/eKMRAG4Fr44tSONSBJSvHIFBrYcZn8hNkjCohPf/XFKQ6X
	 e0JZCK9lHcq/p86xL3LnCIiHgBNBkaRzQqiEIneci9vaIGWtvJYyrmElf1KeWODNW2
	 1mmaWjImKLE7DUjAiIkQggVUr49FGi7x/QVqY5wMXqwfE62qu3qYZigJ/NA4jxm19A
	 MdtGFpLvn5L4A==
Date: Tue, 22 Dec 2026 18:37:31 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Lukas Beckmann <lbckmnn@mailbox.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-rt-devel@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH 0/2] lib/crypto: x86/sha1: Limit FPU section length
Message-ID: <20261223023731.GB5662@sol>
References: <20261219-x86-sha1-fpu-chunking-v1-0-ce54b69423ab@mailbox.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-x86-sha1-fpu-chunking-v1-0-ce54b69423ab@mailbox.org>

On Sat, Dec 19, 2026 at 07:21:16PM +0100, Lukas Beckmann wrote:
> This is a follow up to
> https://lore.kernel.org/all/20261216202933.GH2008@quark/
> It adds the yielding to SHA-1 as it has been added to SHA-2.
> 
> The first patch adds the actual yielding.
> The second patch is an optional cleanup that makes it possible to reuse the same
> yielding logic for AVX2 and can be dropped if not wanted.
>    
> KUnit tests pass. The benchmark was extended by a 1M length locally.
> Throughput on an Intel Atom x7425E at 2 GHz (median of 9 runs) in MB/s:
> 
>                SHA-NI            AVX2             AVX           SSSE3
>     len before  after   before  after   before  after   before  after
>      64    364    362      149    144      150    147      150    148
>     128    591    589      225    220      226    224      225    226
>     256    860    858      332    331      302    300      303    301
>      4K   1497   1497      561    561      450    449      447    447
>      1M   1574   1571      588    582      465    462      462    460
> 
> Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
> ---
> Lukas Beckmann (2):
>       lib/crypto: x86/sha1: Limit FPU sections to 4 KiB
>       lib/crypto: x86/sha1: Use DEFINE_X86_SHA1_FN for the AVX2 path

Applied to libcrypto-fixes.

- Eric
