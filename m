Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485854;
	b=jaN/v2MpUPaj7B9FpCrMlSrO4U7oRA9x1UeTjvmpTKgZij6IB4h8lwjiKw8a0ZpCIaPZ
	 1imFXY9u0iAzon5seAHpihpN5Q1pDDUsWtX8v8huGkaInfevJCYkH/G9YLdEJyhgYiwGV
	 fCB6IScD5zN1XZnE4QzgRCFpwe2DXCIQ6oOxWUSxXhPAezD4P6iQshYt23I+5XrEnQ+bJ
	 xVTJw8d2StcJuZyV1hKAzVS9rPJtjqIimQywbobTZdUQmthDdMGSOBByCYhbWv0xgFpjB
	 1YAM6QGc4lRjdb+dlg8A8LlET5aYMrqfzkJrx8WfpRy+uHnGrzA9CMBOz3ZKBol6MDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485854;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ys5YNOkEXn5XPm/gA8bgTrAUH4yhe8Wk1tAZqB9iYx8=;
	b=gWQPrs1JnE04Wf3fw8BFPs9cyKsNVrSbegZrq8xoT1sJmz+Sm4gk5wQ7jYMk3KyLQzzY
	 o6Rh+zEoNUg59fC75ITIZtrFQ69Aqlp+Bw7CsMwFSeacRB3p/y7UHzGyrxcZ/4egdEK5C
	 4O1I94K+4SuYMMhHOYTR3uJ04e7T97sZeN+9mJNXc+kC0hVacw8CIeRhj2vt9nOVVkcMe
	 SCO+DQtBiKY3IO6hIJUliGIuE7SluZ9bX3+6x/OLkyYXc5LtHQGtBUWe0W889+gF+WzDm
	 PcwJ8qjUU6TBjs/zCpv/66B5yOOCL7OhaC8MQt8NOKAnYDByprxsINAix/qB+YKDkJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsfYvoOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B657606A683;
	Mon, 28 Dec 2026 19:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsfYvoOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC151F000DA;
	Mon, 28 Dec 2026 19:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485854;
	bh=ys5YNOkEXn5XPm/gA8bgTrAUH4yhe8Wk1tAZqB9iYx8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CsfYvoOeZGM0lbIdJz8uFbkhHt4VarnmS7WQfYgbmubuunV44UYjgJB5ewoyvV+oG
	 h62cxaUuGXf2Np9K0a1GikIjRWa6dJSAiPTtaxo2asD6Heap4/NzNEhbB2aExHGd2e
	 8ENv6NbEqHlbhaaGfkZ7nK1Xlsl06kVkpM1FtUTgef2VTO5iwdqnK083QGpSXbv6jZ
	 YBHFX1GKqdE28AgMzACF1G32kHxqWOoSMBL7e//zP63k41MNXd8nBXiYcpfhmfS0YI
	 Prx5ASYH4LfzCq8J0a3IX//Rm+URpnso6hHomBl3X9ay52CQ1ico39PmTeZ5D4pG4H
	 OaFegk8HKa2+A==
Date: Mon, 28 Dec 2026 11:24:12 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-crypto@vger.kernel.org, Jason@zx2c4.com, ardb@kernel.org,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, tytso@mit.edu, herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com, cuiyunhui@bytedance.com, davem@davemloft.net
Subject: Re: [RFC PATCH 2/5] lib/crypto: riscv/chacha: Use Zbb for
 single-block ChaCha20
Message-ID: <20261228192412.GJ2550@sol>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
 <20261228085016.2822-9-zhangzhanpeng.jasper@bytedance.com>
 <20261228184053.GG2550@sol>
 <20261228185941.GH2550@sol>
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
In-Reply-To: <20261228185941.GH2550@sol>

On Mon, Dec 28, 2026 at 10:59:41AM -0800, Eric Biggers wrote:
> On Mon, Dec 28, 2026 at 10:40:53AM -0800, Eric Biggers wrote:
> > On Mon, Dec 28, 2026 at 04:50:19PM +0800, Zhanpeng Zhang wrote:
> > > The kernel RNG calls chacha20_block() directly.  It bypasses the
> > > stream cipher implementation and needs the block function built in
> > > even when CRYPTO_LIB_CHACHA is disabled or built as a module.
> > > 
> > > Add CRYPTO_LIB_RISCV_ZBB as a hidden build condition independent of
> > > the stream cipher.  Enable it on RV64 when RISCV_ISA_ZBB and
> > > TOOLCHAIN_HAS_ZBB are set and KMSAN is disabled.
> > > 
> > > Compile the existing block code a second time with Zbb and a fixed
> > > count of 20 rounds so the compiler can use roriw.  Exclude this
> > > object from LTO and keep the dispatcher in the generic object.
> > > Use the generic path until alternatives enable both Zbb and Zkt.
> > > 
> > > Add a KUnit test that compares the output and final state with
> > > chacha_block_generic(), including counter wrap.  Offset the output
> > > by one byte from a four-byte boundary to exercise unaligned stores.
> > > 
> > > Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
> > 
> > None of the other architecture-optimized ChaCha20 code is wired up to
> > this function, so this feels out of place.
> > 
> 
> Also, this patch (and patches 4 and 5) are entirely because the kernel
> is being compiled for a target that does not have a rotate instruction.
> 
> This makes it broken compared to all the other common architectures.
> 
> I'm tired of this.  This has been going on for years and still isn't
> fixed.  Same with byte-reverals.
> 
> There's no excuse anymore.  It isn't a workable approach for the
> kernel's target instruction set to not include Zbb and then expect
> runtime code patching to paper over it.  It provides core functionality
> such as rotations and byte-reversals that are used nearly everywhere.
> 
> Provide a kconfig option that makes the kernel run only on processors
> with Zbb, and make that option enable Zbb in the compiler -march flag.
> Then all rotations and byte-reversals in the kernel will use the proper
> instructions, generated automatically by the compiler.  There is no need
> to change all kernel code to work around broken targets.

Looks like this is already being worked on at
https://lore.kernel.org/linux-riscv/20251210-profiles-v1-0-315a6ff2ca5a@gmail.com/
See patches 6 and 10 in particular.

Please help with that.  It is not worth considering temporary
workarounds.

- Eric
