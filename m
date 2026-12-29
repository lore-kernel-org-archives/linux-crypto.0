Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503160;
	b=CIPWBAmi9W0Im4Q9YpPNrpTC9QU6uNVBR4OnU39F2GK/s/4TdnhTQe5qhRH1nnUsbllt
	 kP1Rw51ePHv5Ow5CdpKVsKPocqoLqzJAaL7mjS6PZpN5Yz0qHKQXV7jWrZi2JGONGXa8E
	 SZV9SNHs2TP6yxtl/qpIiaAnelDM1ZYGmVzyC9M73ecPNglgy3C06NWXC7ayyeselPiYW
	 VO1CDnOzXSSjXyiXI0mduhNlZtCerTNRm3toFAIYQC/v2QVQ1eyLrlXk6dy0tRagIgp6C
	 6KBZm4ekKE/yQsUOF82nb0CNuLRz1xYEztbKfCntkrriH0xCpkZTu2uyjTtdvnn8c1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503160;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qZTAFh3fPNlN+Lj/Pka2kFjeWdsturaaj7YEzCvHuY0=;
	b=pNcKNPchuYkiPDRupLj9t+EYubBZ2q3+DDpnp4ncWOtz8gpWr4qHDprZQIIfPh+iRTIP
	 pyef6iMmDx/FEtBSEpB/sII+nLqMFJjO4yAJ+tBwAYm8nTmF5GrZZNSh9XAKKXuCxBhnG
	 bu/x6B4tEqzBDmnhuU3wznv5MmFzjzbshXW8/82bUnRnJHJ+URCi5de3W8IeWmkvW+EMJ
	 JfQmg+fZfdQQDLYZrwgbG0lRioU6mbhZdev3ImdefLY14jKVv3Q+S/ZFyFCPNByv+FTTO
	 OLH1D68Sg7IwxMwHiXhJzZNrbl3E/ISTQ65WC2bUZ8MllNXjZQAH12J1VwzeFMIf4hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sqi318f6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C017606A31F
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 00:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sqi318f6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565141F000D9;
	Tue, 29 Dec 2026 00:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798503159;
	bh=qZTAFh3fPNlN+Lj/Pka2kFjeWdsturaaj7YEzCvHuY0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sqi318f6ljq480I039mQHsdc4JsnPRvKVGFAZ+/peIVscfEArFoeS9XapnApbXsia
	 qt7r6vGorgjVCDj1rxIbFGphjKyJZIaTaYEV1Mm7SasqLMwF7c+oZDfVRjFo7JeU70
	 q5yZzIB0iPqg0Vm8dEQJs7XnjS2D/vPl5K9R9KqSDnwqZh1ip49Km5BfaT/q6fEl1y
	 MhXaNma6sqYV4qIwclJ0/ca2l3Z4Oq7sDBGUC4kiFODj0b2q5DGpSzGswJue8IWwUP
	 rTA8cBrctCkUeN0UUABf0UWby5egsnm55AaUzFdXLCz15fRv2nYx44bNs2fYexMii5
	 xoSiSE2MQoV+A==
Date: Mon, 28 Dec 2026 16:12:37 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Arash Razban <arash.razban68@gmail.com>
Cc: Jason@zx2c4.com, ardb@kernel.org, linux-crypto@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: Re: [PATCH v2] lib/crypto: curve25519: Hide remaining secret masks
 from compilers
Message-ID: <20261229001237.GN2550@sol>
References: <6b32cb8d.877f6ce7.27b06c.6c17@mx.google.com>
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
In-Reply-To: <6b32cb8d.877f6ce7.27b06c.6c17@mx.google.com>

On Mon, Dec 28, 2026 at 12:50:21PM -0800, Arash Razban wrote:
> Two more places in the generic X25519 code can get conditional branches
> that depend on the result of the scalar multiplication.  This happens
> when the compiler sees that a mask is either 0 or all ones, and has no
> conditional move instruction to use.
> 
> cmovznz32() in curve25519-fiat32.c turns the borrow of the last
> subtraction in fe_freeze() into a mask.  GCC 16.2.0 compiles it to
> branches on riscv32, 32-bit powerpc, big-endian ppc64 and s390x with
> -march=z10.  On riscv32 there are 2 branches at -O2 and 3 at -Os.  This
> is one of them at -O2, with one unrelated instruction left out:
> 
> 	srli	t2,a6,0x1f
> 	li	t4,0
> 	beqz	t2,1f
> 	lui	t4,0x2000
> 	addi	t4,t4,-1
> 1:
> 
> format_fcontract_trim() in curve25519-hacl64.c combines five masks from
> u64_gte_mask() and u64_eq_mask().  Clang 21.1.8 and 23.1.8 compile them
> to 3 branches on s390x with -march=z10.
> 
> Both places belong to the last reduction modulo p = 2^255 - 19.  For a
> random result, the chance that one of these branches changes direction
> is below 2^-46, so they go the same way for practically every key.
> 
> Use OPTIMIZER_HIDE_VAR() on the masks in cmovznz32(), u64_eq_mask() and
> u64_gte_mask().  Hiding only the combined mask in
> format_fcontract_trim() is not enough.  The compiler then still knows
> that each of the five masks is either 0 or all ones, and compiles the
> ANDs between them to the same 3 branches.
> 
> lib/crypto/x86/curve25519.h has copies of the two functions, eq_mask()
> and gte_mask(), which store_felem() uses in the same way.  None of the
> compilers tested creates branches there, but nothing prevents it.  Hide
> their return values as well.
> 
> With this change, no conditional branch in the three files depends on
> the scalar or the point in any build tested: riscv32, riscv64, arm64,
> x86_64 and s390x (z10), with GCC 13.4.0, 14.2.0, 15.2.0 and 16.2.0 and
> Clang 21.1.8 and 23.1.8.  An emulator tracked all values derived from
> them.  On powerpc only the machine code was inspected, and the branches
> are gone there too.  The curve25519 KUnit tests pass in QEMU on riscv32,
> riscv64, x86_64 (generic and BMI2/ADX code) and s390x.
> 
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Arash Razban <arash.razban68@gmail.com>

Applied to libcrypto-fixes

- Eric
