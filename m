Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708423;
	b=JqVOkcqTSkbDWQTxUYPw0CB0Iv6kgu/yeW2tce24hQwget6/35mNjccy3/orjka27Acn
	 /GoAIjinGSZxjr40QWJsxvvYQH3BDoQo1MP5ajHwpBeYDHyGeEJjxT7/+crf12Km25yno
	 swyGLIk1v7o/yRmj8r7cTN1wsiqlK77JMus9D8KJfEidkJU1RJL63v3OFj8BAn0s0/wy7
	 vLWP4HFF4DzQUKOv8o67oTSoaAfC2wgt0Ah8KlNVcBciGvux3LSrU3+kRaGbc902Jx5Ny
	 LG7iNEPiN6ldQPmsRLAxS737kRss2vZfVJ7kBCx3b247mKWqrb2g8pizGnm18qbV7FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708423;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=P1RsDi4Z1c0CS3rzCPp+czNN8TQ8r6wVDnCRY1AFDu8=;
	b=vjDCahNL+dZG6ipQHI2DuNH4nSq9SV9XGpwf2QTphqI6dBRYLLZJAy1iwaSTwtEWdpMe
	 TDXpP63RIAD8LqqqDf+1KYdK41gNk0taFqtVjQSIoaE5n8KoN4ecjmxubMRiVWm4gV3W7
	 TIaW1yzjD/xFkTi0EKZoxsPW0vkUsRVQqnLiwbqW0XzSxDygorga23eyrU9pfG3rpJmEM
	 Uzak5ZTpxFFQXI9PtBicOCBA7/jAc6hlRAi6MSs6T1L6CNEf3/hafA7RkWGn39HJbSw3W
	 U5c1UiEuBEXiFrBwq3LuoSNFphOvwZhVMHdnZsIOJH+/Jn6j6Wws5TNhinzNpulTt+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGnIq8JC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2839606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 05:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGnIq8JC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 810CF1F0092B;
	Tue,  8 Dec 2026 05:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708423;
	bh=P1RsDi4Z1c0CS3rzCPp+czNN8TQ8r6wVDnCRY1AFDu8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LGnIq8JC5YyC2gY1c8XNx5aQYCoVMUrCH5S7eT/ycil7WBjcBOAG/6SdRv54bnD5M
	 93rUAjhWNc5XQYotn+q5GGkxjDGuiAac+Cl+Zkv4nCHpEWuk2u+vshT/jy1ygq44I0
	 o83JfqcbP3VHFxKHtxNSzd75X1WTNT96PdgEYEAvcE9dHiZoobZ6LINBbgMW480a5H
	 pyDWq1trJd0QHp4XxpH7AuEoxzNCn1ezKBThMkGH5+mNVbVwY06HZP3WQlpIrQXuWt
	 uUjmy7U8JaqaK/QEI1cJBKAwRh7V1R8H6DVa9SbA+YHS/WE601R84ExJwCJv1P/FA2
	 4Uz+99mLukGrw==
Date: Mon, 7 Dec 2026 21:40:22 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: Re: [PATCH] lib/crypto: tests: Add KUnit test suite for ARC4
Message-ID: <20261208054022.GE33613@sol>
References: <20261206205111.172248-1-ebiggers@kernel.org>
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
In-Reply-To: <20261206205111.172248-1-ebiggers@kernel.org>

On Sun, Dec 06, 2026 at 12:51:11PM -0800, Eric Biggers wrote:
> Add a KUnit test suite for the ARC4 library code.
> 
> Previously, the ARC4 library code was tested only indirectly via
> testmgr.c via "ecb(arc4)".  However, "ecb(arc4)" is being removed.
> Adding a KUnit test suite, which we should have had anyway, ensures that
> the ARC4 library code remains tested.
> 
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
>  lib/crypto/.kunitconfig       |   1 +
>  lib/crypto/tests/Kconfig      |   9 ++
>  lib/crypto/tests/Makefile     |   1 +
>  lib/crypto/tests/arc4_kunit.c | 271 ++++++++++++++++++++++++++++++++++
>  4 files changed, 282 insertions(+)
>  create mode 100644 lib/crypto/tests/arc4_kunit.c

Applied to https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git/log/?h=libcrypto-next

- Eric
