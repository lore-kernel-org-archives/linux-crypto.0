Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484383;
	b=Z8Ij+WzMRkkKsd2kTJa/rI3s4Y0jfq0cY6WVHe3xKLvK76ul1lw8FZm+kwtblA/GkT1m
	 hdJy0xdneVoFNbVAq54+vVV658F7XRz8pw9ZVcymhr2nFRr0AlfmI2mgG1xE7HnDppxnj
	 hVOVYxHwMjGrDx4qZN4ZiSmk3oY+09bQWy8LCb6fXpCI2Oe6JQ6aVknIJVGV7IZ1P275r
	 9lqsD4/6vUWcgJHGQ0GL7H9K/hcGmNUvAlNQDsyETTqTpF6WZJjEID5/QZaCasmNBmF/8
	 97rVRtDIe2ReRNlHcy6CUGg0sNGNOjK8ybzQssYmi9EadlGNThW3oo6qccZjAmuTLgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484383;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1b3eDS7Lga5MzlhoXqUoCgkMKGPUHS0E2WMOrZvgV2k=;
	b=QRsiUF2KA/JYBZ00tADpPxhWylIj7xIrwHdf0c4Yr21G/m12jOtdUvgUFBMuDFHjuFFE
	 zMJ9yXDsfPbnfOwlk7KyCczJJs6BDTK9H5JGcdFPxWUfqItlDVRgC9R9cf4uoQ/gRR6pM
	 RPALAsMR7thMWLDd1xyhzJlatQn3wU47VAqUbfCqS4sTnOfO/KfGb0XY9ByxQW0wCKNX8
	 9CdwSQCWjfc9P4ohuL24Mds0NzY2NU7NbAu8r8AervnrS/mswzuQ+39LJVNeYvftB25G/
	 3tzSft2k6bIla4tAZ+HjoUl66EmppAcjztanO2Q3j7RZ9RXUajxfbj09dN/DZpXbV0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbjgaERQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D04606A31F;
	Mon, 28 Dec 2026 18:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbjgaERQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D13C1F000D9;
	Mon, 28 Dec 2026 18:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798484383;
	bh=1b3eDS7Lga5MzlhoXqUoCgkMKGPUHS0E2WMOrZvgV2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AbjgaERQHZWbjzgksbCR3AcRlbG+xxnU3Da3J8moKlUMfDNlpZsF8mHFT4u0ZxaM5
	 tfcFOiSqqR3p+GskgojIGKCiO3QIuzD0cuqEuABZMV7VXKb4XDOfH2X+YHB/YgVp1E
	 A0dMR9jRVHTFwX9sFIrnVrlD5PnP+YkBpMA1EtanJ+GkeE5xlb6cRPly9YpkRfup6G
	 sjzk0Ta3ItGMVYQ6fdZdhVcmukTJpJRrF0CtdggkGCHSLYyBsY6iTG4QMsABA+rR08
	 E7+zOaLm4P1+k7NPujTSWIZ/aC75l87kqsh4EeAdHuAbVKOk9IX1emLgJd5FKbBfnU
	 IhYCZQtQaEhOQ==
Date: Mon, 28 Dec 2026 10:59:41 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-crypto@vger.kernel.org, Jason@zx2c4.com, ardb@kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
Message-ID: <20261228185941.GH2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
 <20261228184053.GG2550@sol>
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
In-Reply-To: <20261228184053.GG2550@sol>

On Mon, Dec 28, 2026 at 10:40:53AM -0800, Eric Biggers wrote:
> On Mon, Dec 28, 2026 at 04:50:19PM +0800, Zhanpeng Zhang wrote:
> > The kernel RNG calls chacha20_block() directly.  It bypasses the
> > stream cipher implementation and needs the block function built in
> > even when CRYPTO_LIB_CHACHA is disabled or built as a module.
> > 
> > Add CRYPTO_LIB_RISCV_ZBB as a hidden build condition independent of
> > the stream cipher.  Enable it on RV64 when RISCV_ISA_ZBB and
> > TOOLCHAIN_HAS_ZBB are set and KMSAN is disabled.
> > 
> > Compile the existing block code a second time with Zbb and a fixed
> > count of 20 rounds so the compiler can use roriw.  Exclude this
> > object from LTO and keep the dispatcher in the generic object.
> > Use the generic path until alternatives enable both Zbb and Zkt.
> > 
> > Add a KUnit test that compares the output and final state with
> > chacha_block_generic(), including counter wrap.  Offset the output
> > by one byte from a four-byte boundary to exercise unaligned stores.
> > 
> > Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
> 
> None of the other architecture-optimized ChaCha20 code is wired up to
> this function, so this feels out of place.
> 

Also, this patch (and patches 4 and 5) are entirely because the kernel
is being compiled for a target that does not have a rotate instruction.

This makes it broken compared to all the other common architectures.

I'm tired of this.  This has been going on for years and still isn't
fixed.  Same with byte-reverals.

There's no excuse anymore.  It isn't a workable approach for the
kernel's target instruction set to not include Zbb and then expect
runtime code patching to paper over it.  It provides core functionality
such as rotations and byte-reversals that are used nearly everywhere.

Provide a kconfig option that makes the kernel run only on processors
with Zbb, and make that option enable Zbb in the compiler -march flag.
Then all rotations and byte-reversals in the kernel will use the proper
instructions, generated automatically by the compiler.  There is no need
to change all kernel code to work around broken targets.

- Eric
