Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482151;
	b=Ot8yWSst1TOOH37j0ctvvd9YXROpKMWbDl/cY1u7o2MjKlrKNEznUC8U39ifdaRM0afO
	 JqHBwYXYmMcGxv3OcwuzGgh1Ujn0VRbTHyOvq9hDqAs0EYX0D2PXzLaM1LeByeYYHls5u
	 TVclUh8SqLD/sII6tM1lvPTQLKFHpA7JLl8nHyVeXuWwZUJfKnMH4rjXir4/BAzkafG6B
	 A57CLoIIgGmqJblmUHyeVL32BRI/imNn1XdJJzuV8C7eteBj5W11UJiRRSZlkJliYMFDv
	 NNwrwBYWMgSIT/T7ShapIH10AqmoO/SjBtueuNwpJPBvF8PU8Lkv2toUY2HaUOAirxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482151;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=upLnjIiBNvbN7Kuh/sHv6WY/kstNLQsajNG1K4P5g1U=;
	b=MR2NPfNOUkwNX/YeWsn0CbWsO4Oc1SU1gsdIyp+z6TyD2x2N8W4vVj1HcPlaoOn8rx14
	 CXWp+iYOX7NgR2FJfNMECVpdDfBWwo0xNi8HftKhE9meXJuFSZTSlTzGWTmaydJF+6tnK
	 xElExCVX1xEA2Ik/5nrAbb7uQY2V859ol1aneLltH2hNfRLQaNo7SdcPmRpbQ0gAdQapn
	 SEUJA+wVC5td0a0gbrXHYi6By3eyh4cZUhrCBCJ5YXdaPxJ25pwJ/PSDDEQzhDqewVTsa
	 +wgZiuSLApefPGYdMg1AyfEsFPy84AkDYH0/z3vVlBm0ta71hlnUqj8Vn2tlYMpOT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9uRd5mg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EAA606A31F;
	Mon, 28 Dec 2026 18:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9uRd5mg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296471F000D9;
	Mon, 28 Dec 2026 18:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482150;
	bh=upLnjIiBNvbN7Kuh/sHv6WY/kstNLQsajNG1K4P5g1U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M9uRd5mgnMV6ivCawkPXyo7Px0IxqY8cphxSF8h2IphORZ3lDNC2UkM5ujIlfKQ1X
	 rb5LmFeiYqfO+BB87RaP+0Qtv9KbNsh+Lo1udlbsIym3+2wdS7pVQp1ollyVLsiZmm
	 AKN2g3gqkBb6I/aqfsIG9zt1vJCsXw6o/ZcXomPDdrzshZmhJrXTqliaP1haLeFRZO
	 +7wymuF72S5Fv2n47qRc8n0zjyW2SqDKktnNtWYbJeI6ZZfWO7JjYFBO9W0N98cZl/
	 VkpvQ1SaN0fFLG5+qjYaxYXOh7OPT+JEIcAhHxKKrmiXGZQCgobPngZSKste1suRz0
	 e49ZlHPUyzjPA==
Date: Mon, 28 Dec 2026 10:22:28 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] crypto: arm/ghash-ce - Disable on big-endian kernels
Message-ID: <20261228182228.GA2550@sol>
References: <20261227190600.38497-1-ebiggers@kernel.org>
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
In-Reply-To: <20261227190600.38497-1-ebiggers@kernel.org>

On Sun, Dec 27, 2026 at 11:05:59AM -0800, Eric Biggers wrote:
> arch/arm/crypto/ghash-ce-core.S has two big-endian bugs:
> 
> - gcm_aes_setkey() expands the AES round keys as CPU-endian u32 words,
>   whereas aes_encrypt loads them using vld1.8 rather than vld1.32.  On
>   big-endian kernels this loads each round key word with its bytes
>   reversed and produces wrong AES-GCM output.
> 
> - ghash_update loads the optional head block using vld1.64 rather than
>   vld1.8 before unconditionally running vrev64.8 on it.  On big-endian
>   kernels, the two byte-swaps cancel out and produce wrong GHASH output
>   whenever a head block is passed.  This affects split AAD in AES-GCM,
>   and in older kernels it also affects standalone GHASH.
> 
> For stable backports, just disable CRYPTO_GHASH_ARM_CE on big-endian
> kernels so that a working implementation is used instead.  A later
> commit migrating this code into lib/crypto/ will fix this to be
> endian-independent.
> 
> Fixes: b575b5a1e625 ("ARM: 9286/1: crypto: Implement fused AES-CTR/GHASH version of GCM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This commit is targeting libcrypto-fixes

Applied to libcrypto-fixes.

Reviews/acks appreciated!

- Eric
