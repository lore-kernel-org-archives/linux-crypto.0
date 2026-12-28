Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482195;
	b=BOmMKp1FXlIWIJBdQhCG8vKsLJT+Ibxa/WU9SuPO54WFxt7UKJu+DZBsOk5MK/YTbpbk
	 2+U0Alo4Pb739UJbKF1EKeT+5QvDxXQ90bPHQaVT44aOhz/IebaNsSVgr0X5H/ipFEPHC
	 cgkeTUBTJa5533pvu31ciIHBNOlns1Ds+a+lAsrU0yet4cmwbjMmxxDmAuA1lmEeee9Z7
	 lC4kCfHl+XS2+0GwwAxd0Yi7AKwF1MpjP8OAlN0pqhckv8rwoNqtz6nxH6LjncaKhlV/V
	 NJBR1F/a18muUA+Xn3id0IItHd+qtDfukXLtAW5isA6TfVrsTwirifvRlEs4/Zk4eMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482195;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o5iZldjBPI6AHimgy15uQB6SZ330jJqCy6Jq4/oRJno=;
	b=BlrZSemJg6cv33wHgXOqN2DOMXjYuDaq8tKNcQLwPppge36X04GBnXQ7ue3XhPeYovYb
	 AtVYwaSZor25d0PBZ5qTDrzxJCo11q4dfAeIkl9XKmsdsIzs9p20Sl4mzsDhnGwrFtRlN
	 zxCIbSAXL16VGDbRgRVuMXtM/HtPqrTesovi3xmwJQgneqXQ5AhYe0swXnvhq8G+yOOmD
	 GzzMpTNVgqwBbzKE2S3rPUrTQt5lz+IveKnV2GR0wPqyWuOiJwZICkJfZBIZYfh39Zc3B
	 o8wgE+ds2j6r8XrR+axMiEPFTAIAbHp75KFQN1DBtX+XNtC+H7tWZGDxKnMhIicYQIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA5DUmRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1142A606A31F;
	Mon, 28 Dec 2026 18:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YA5DUmRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46271F000D9;
	Mon, 28 Dec 2026 18:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482194;
	bh=o5iZldjBPI6AHimgy15uQB6SZ330jJqCy6Jq4/oRJno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YA5DUmRCUQSziUo0IgMfAhPL5Ihr+WCppPRbDKudtHiwUyrwcGsIcP57wc3yeK76M
	 tEwrdwESCGUjXjfNy71Pdx6prnRkO6r05NJ1oqpwNVSaufI4Gn7TFMCTtE/ojEGRKU
	 0F7XHAoTnDMl2ps5hNE8RzJFI1bxGjD6xlEdRZwPe8Ow0D7jLVJRjYap0IY/Xs81CF
	 ol5nmNq3PEKQJALvFZWevk16uFtHVsV0Xrn/ryFzjF4Blu/VHDav7MPCY1xv1gQhEw
	 al9JjXhciO/Qx1LRFf2XAhkVNZE0FKJb3W5tefZOag7sR05qZ/3p7IIP4J8ZqsgzSQ
	 XCrqMSeeIvONw==
Date: Mon, 28 Dec 2026 10:23:13 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linuxppc-dev@lists.ozlabs.org, stable@vger.kernel.org
Subject: Re: [PATCH] lib/crypto: powerpc/chacha: Avoid TOC-relative loads in
 assembly
Message-ID: <20261228182313.GC2550@sol>
References: <20261227193351.75442-1-ebiggers@kernel.org>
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
In-Reply-To: <20261227193351.75442-1-ebiggers@kernel.org>

On Sun, Dec 27, 2026 at 11:33:51AM -0800, Eric Biggers wrote:
> chacha-p10le-8x.S loads the vpermxor control vectors 'permx' using
> TOC-relative relocations permx@toc@ha and permx@toc@l against r2.  This
> is broken when CONFIG_PPC_KERNEL_PCREL=y:
> 
> - When built as a module, loading libchacha.ko fails with -ENOEXEC
>   because arch/powerpc/kernel/module_64.c omits R_PPC64_TOC16*
>   relocation handling.
> 
> - When built into vmlinux, the linker resolves the relocations, but r2
>   is no longer a TOC pointer.  The kernel poisons r2 with -1 at boot and
>   exception entry, and C code may use it as a caller-saved register.  So
>   a ChaCha call with len >= 256 reads from a bogus address, typically
>   causing a kernel page fault or loading garbage data.
> 
> This went unnoticed because CONFIG_PPC_KERNEL_PCREL defaults to n and
> requires CONFIG_POWER10_CPU=y, whereas distro kernels typically target
> POWER8 or POWER9.
> 
> Replace the TOC-relative loads with PC-relative loads using 'bcl 20, 31,
> $+4'.  LR has already been saved by SAVE_REGS at both call sites.  Also
> drop the SYM_DATA_START_LOCAL(PERMX) / SYM_DATA_END(PERMX) wrappers and
> rename permx to the local label .Lpermx.
> 
> Tested in QEMU with CONFIG_POWER10_CPU=y and CONFIG_PPC_KERNEL_PCREL=y.
> 
> Fixes: 62d9e4750655 ("crypto: chacha20-p10 - An optimized Chacha20 implementation with 8-way unrolling for ppc64le")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
> ---
> 
> This patch is targeting libcrypto-fixes.

Applied to libcrypto-fixes.

Reviews/acks appreciated!

- Eric
